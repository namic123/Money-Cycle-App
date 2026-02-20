/// schedule_repository.dart
/// ------------------------------------------------------------
/// MoneyCycle의 핵심 유스케이스를 묶은 저장소 계층입니다.
///
/// 역할:
/// - 정기 항목 CRUD
/// - 항목 기준 occurrence(앞으로 N일치) 재생성
/// - occurrence 상태 변경(완료/연기/스킵/예정)
/// - 대시보드/리스트/캘린더에서 사용할 조인 조회
/// - JSON 백업/복원
///
/// 주의:
/// - MVP에서는 "알림 스케줄러 플러그인 호출" 대신,
///   인스턴스 데이터(occurrences)를 신뢰 가능한 기준 데이터로 유지하는 데 집중합니다.
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../core/time/date_only.dart';
import '../../../data/local/db/app_database.dart';
import '../../../domain/schedule/business_day_adjuster.dart';
import '../../../domain/schedule/holiday_provider.dart';
import '../../../domain/schedule/occurrence_generator.dart' as domain;
import '../../../domain/schedule/recurrence_rule.dart';
import '../domain/item_schedule_options.dart';

/// 화면에서 쓰기 쉬운 occurrence + item 조합 모델입니다.
@immutable
class OccurrenceView {
  const OccurrenceView({
    required this.occurrence,
    required this.item,
    required this.completion,
  });

  final Occurrence occurrence;
  final RecurringItem item;
  final CompletionRecord? completion;

  DateTime get scheduledDate => dateFromKey(occurrence.scheduledDateKey);
  DateTime get effectiveDate => dateFromKey(occurrence.effectiveDateKey);
  int get amount => occurrence.amountSnapshot ?? item.amount ?? 0;

  bool get isCompleted => completion != null;
  bool get isSkipped => completion?.note == 'skipped';
  ItemScheduleOptions get options => parseMemoWithOptions(item.memo).options;
}

/// 항목 등록/편집 폼에서 전달하는 입력 모델입니다.
@immutable
class ItemDraft {
  const ItemDraft({
    required this.name,
    required this.memo,
    required this.template,
    required this.direction,
    required this.amount,
    required this.frequency,
    required this.weekday,
    required this.dayOfMonth,
    required this.monthOfYear,
    required this.anchorDate,
    required this.weekendPolicy,
    required this.notifyOffsets,
    required this.notifyTimeMinutes,
    required this.isActive,
  });

  final String name;
  final String? memo;
  final ItemTemplateType template;
  final CashflowDirection direction;
  final int? amount;
  final RecurrenceFrequency frequency;
  final int? weekday;
  final int? dayOfMonth;
  final int? monthOfYear;
  final DateTime anchorDate;
  final BusinessDayAdjustment weekendPolicy;
  final List<int> notifyOffsets;
  final int notifyTimeMinutes;
  final bool isActive;
}

/// 대시보드 집계 모델입니다.
@immutable
class DashboardSummary {
  const DashboardSummary({
    required this.upcomingExpense7d,
    required this.upcomingIncome7d,
    required this.monthExpense,
    required this.monthIncome,
    required this.overdueCount,
    required this.topItems,
  });

  final int upcomingExpense7d;
  final int upcomingIncome7d;
  final int monthExpense;
  final int monthIncome;
  final int overdueCount;
  final List<TopItemAmount> topItems;
}

@immutable
class TopItemAmount {
  const TopItemAmount(this.name, this.amount);

  final String name;
  final int amount;
}

class ScheduleRepository {
  ScheduleRepository(this.db);

  final AppDatabase db;

  Stream<List<RecurringItem>> watchActiveItems() => db.recurringItemsDao.watchActiveItems();

  Future<RecurringItem?> getItemById(int id) {
    return (db.select(db.recurringItems)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<List<OccurrenceView>> watchOccurrencesInRange({
    required DateTime start,
    required DateTime endInclusive,
  }) {
    final startKey = dateKey(start);
    final endKey = dateKey(endInclusive);

    final query = db.select(db.occurrences).join(
      [
        innerJoin(db.recurringItems, db.recurringItems.id.equalsExp(db.occurrences.itemId)),
        leftOuterJoin(
          db.completionRecords,
          db.completionRecords.occurrenceId.equalsExp(db.occurrences.id),
        ),
      ],
    )
      ..where(
        db.occurrences.effectiveDateKey.isBetweenValues(startKey, endKey),
      )
      ..orderBy([
        OrderingTerm.asc(db.occurrences.effectiveDateKey),
        OrderingTerm.asc(db.occurrences.id),
      ]);

    return query.watch().map(
          (rows) => rows
              .map(
                (row) => OccurrenceView(
                  occurrence: row.readTable(db.occurrences),
                  item: row.readTable(db.recurringItems),
                  completion: row.readTableOrNull(db.completionRecords),
                ),
              )
              .toList(growable: false),
        );
  }

  /// 오늘 이전인데 미완료인 건수를 반환합니다.
  Stream<int> watchOverdueCount(DateTime today) {
    final todayKey = dateKey(today);
    final query = db.select(db.occurrences).join(
      [
        leftOuterJoin(
          db.completionRecords,
          db.completionRecords.occurrenceId.equalsExp(db.occurrences.id),
        ),
      ],
    )..where(db.occurrences.effectiveDateKey.isSmallerThanValue(todayKey));

    return query.watch().map(
          (rows) => rows
              .where((row) => row.readTableOrNull(db.completionRecords) == null)
              .length,
        );
  }

  /// 항목 생성/수정 후 occurrence를 즉시 재생성해 화면/알림 기준 데이터를 맞춥니다.
  Future<int> saveItem({
    required ItemDraft draft,
    int? editItemId,
  }) async {
    final now = DateTime.now();
    final composedMemo = composeMemoWithOptions(
      userMemo: draft.memo ?? '',
      options: ItemScheduleOptions(
        weekendPolicy: draft.weekendPolicy,
        notifyOffsets: draft.notifyOffsets,
      ),
    );
    final companion = RecurringItemsCompanion(
      name: Value(draft.name.trim()),
      memo: Value(composedMemo),
      template: Value(draft.template),
      direction: Value(draft.direction),
      amount: Value(draft.amount),
      frequency: Value(draft.frequency),
      weekday: Value(draft.weekday),
      dayOfMonth: Value(draft.dayOfMonth),
      monthOfYear: Value(draft.monthOfYear),
      anchorDateKey: Value(dateKey(draft.anchorDate)),
      notifyTimeMinutes: Value(draft.notifyTimeMinutes),
      isActive: Value(draft.isActive),
      updatedAt: Value(now),
    );

    final itemId = await db.transaction<int>(() async {
      if (editItemId == null) {
        return db.recurringItemsDao.createItem(
          companion.copyWith(createdAt: Value(now)),
        );
      }

      await db.recurringItemsDao.updateItemById(editItemId, companion);
      return editItemId;
    });

    final saved = await getItemById(itemId);
    if (saved != null && saved.isActive) {
      await regenerateOccurrencesForItem(saved);
    }

    return itemId;
  }

  Future<void> deleteItem(int id) async {
    await db.recurringItemsDao.deleteItem(id);
  }

  /// 앱 시작/설정 변경 시 호출:
  /// 활성 항목 모두에 대해 "과거 31일 ~ 미래 horizon" 범위 occurrence를 갱신합니다.
  Future<void> syncAllActiveItems() async {
    final today = dateOnly(DateTime.now());
    final settings = await db.settingsDao.getOrCreate();
    final items = await (db.select(db.recurringItems)..where((t) => t.isActive.equals(true))).get();
    for (final item in items) {
      await regenerateOccurrencesForItem(
        item,
        today: today,
        horizonDays: settings.horizonDays,
      );
    }
  }

  /// 단일 항목 occurrence 재생성:
  /// 1) 기준 범위의 기존 occurrence 삭제
  /// 2) recurrence rule로 새 occurrence 생성
  /// 3) status는 planned로 시작
  Future<void> regenerateOccurrencesForItem(
    RecurringItem item, {
    DateTime? today,
    int? horizonDays,
  }) async {
    final baseToday = dateOnly(today ?? DateTime.now());
    final settings = await db.settingsDao.getOrCreate();
    final horizon = horizonDays ?? settings.horizonDays;

    final rangeStart = baseToday.subtract(const Duration(days: 31));
    final rangeEnd = baseToday.add(Duration(days: horizon - 1));

    final holidays = await _loadHolidayProvider();
    final generator = domain.OccurrenceGenerator(
      adjuster: BusinessDayAdjuster(holidays),
    );

    final rule = _toRule(item);
    final options = parseMemoWithOptions(item.memo).options;
    final generated = generator.generate(
      rule: rule,
      rangeStart: rangeStart,
      rangeEndInclusive: rangeEnd,
      adjustmentPolicy: options.weekendPolicy,
    );

    final rows = generated
        .map(
          (o) => OccurrencesCompanion.insert(
            itemId: item.id,
            scheduledDateKey: dateKey(o.scheduledDate),
            effectiveDateKey: dateKey(o.effectiveDate),
            amountSnapshot: Value(item.amount),
          ),
        )
        .toList(growable: false);

    await db.transaction(() async {
      await db.occurrencesDao.deleteOccurrencesFrom(item.id, dateKey(rangeStart));
      await db.occurrencesDao.insertOccurrencesBatch(rows);
    });
  }

  Future<void> markDone(int occurrenceId) async {
    await _upsertCompletion(occurrenceId: occurrenceId, note: null);
  }

  Future<void> markSkipped(int occurrenceId) async {
    await _upsertCompletion(occurrenceId: occurrenceId, note: 'skipped');
  }

  Future<void> markPlanned(int occurrenceId) async {
    await (db.delete(db.completionRecords)..where((t) => t.occurrenceId.equals(occurrenceId))).go();
  }

  Future<void> postponeByDays(int occurrenceId, int days) async {
    final row = await (db.select(db.occurrences)..where((t) => t.id.equals(occurrenceId))).getSingleOrNull();
    if (row == null) return;

    final current = dateFromKey(row.effectiveDateKey);
    final moved = current.add(Duration(days: days));

    await (db.update(db.occurrences)..where((t) => t.id.equals(occurrenceId))).write(
      OccurrencesCompanion(
        effectiveDateKey: Value(dateKey(moved)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<DashboardSummary> loadDashboardSummary(DateTime now) async {
    final today = dateOnly(now);
    final sevenEnd = today.add(const Duration(days: 6));
    final monthStart = DateTime(today.year, today.month, 1);
    final monthEnd = DateTime(today.year, today.month + 1, 0);

    final rows = await _loadJoinedOccurrences(
      start: monthStart.subtract(const Duration(days: 90)),
      endInclusive: monthEnd,
    );

    var upcomingExpense7d = 0;
    var upcomingIncome7d = 0;
    var monthExpense = 0;
    var monthIncome = 0;
    var overdueCount = 0;
    final topMap = <String, int>{};

    for (final row in rows) {
      final effective = row.effectiveDate;
      final amount = row.amount;

      final isOpen = !row.isCompleted;
      if (effective.isBefore(today) && isOpen) {
        overdueCount += 1;
      }

      if (isOpen && !effective.isBefore(today) && !effective.isAfter(sevenEnd)) {
        if (row.item.direction == CashflowDirection.expense) {
          upcomingExpense7d += amount;
        } else {
          upcomingIncome7d += amount;
        }
      }

      if (isOpen &&
          !effective.isBefore(monthStart) &&
          !effective.isAfter(monthEnd)) {
        if (row.item.direction == CashflowDirection.expense) {
          monthExpense += amount;
        } else {
          monthIncome += amount;
        }
        topMap[row.item.name] = (topMap[row.item.name] ?? 0) + amount;
      }
    }

    final topItems = topMap.entries
        .map((e) => TopItemAmount(e.key, e.value))
        .toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));

    return DashboardSummary(
      upcomingExpense7d: upcomingExpense7d,
      upcomingIncome7d: upcomingIncome7d,
      monthExpense: monthExpense,
      monthIncome: monthIncome,
      overdueCount: overdueCount,
      topItems: topItems.take(5).toList(growable: false),
    );
  }

  Future<Map<String, Object?>> exportJson() async {
    final items = await db.select(db.recurringItems).get();
    final occurrences = await db.select(db.occurrences).get();
    final settings = await db.settingsDao.getOrCreate();

    return <String, Object?>{
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'settings': {
        'id': settings.id,
        'horizonDays': settings.horizonDays,
        'defaultNotifyTimeMinutes': settings.defaultNotifyTimeMinutes,
      },
      'items': items
          .map(
            (i) => <String, Object?>{
              'id': i.id,
              'name': i.name,
              'memo': i.memo,
              'template': i.template.name,
              'direction': i.direction.name,
              'amount': i.amount,
              'frequency': i.frequency.name,
              'weekday': i.weekday,
              'dayOfMonth': i.dayOfMonth,
              'monthOfYear': i.monthOfYear,
              'anchorDateKey': i.anchorDateKey,
              'notifyTimeMinutes': i.notifyTimeMinutes,
              'isActive': i.isActive,
              'createdAt': i.createdAt.toIso8601String(),
              'updatedAt': i.updatedAt.toIso8601String(),
            },
          )
          .toList(growable: false),
      'occurrences': occurrences
          .map(
            (o) => <String, Object?>{
              'id': o.id,
              'itemId': o.itemId,
              'scheduledDateKey': o.scheduledDateKey,
              'effectiveDateKey': o.effectiveDateKey,
              'amountSnapshot': o.amountSnapshot,
              'createdAt': o.createdAt.toIso8601String(),
              'updatedAt': o.updatedAt.toIso8601String(),
            },
          )
          .toList(growable: false),
      'completionRecords': (await db.select(db.completionRecords).get())
          .map(
            (c) => <String, Object?>{
              'id': c.id,
              'occurrenceId': c.occurrenceId,
              'completedAt': c.completedAt.toIso8601String(),
              'note': c.note,
            },
          )
          .toList(growable: false),
    };
  }

  Future<void> importJsonString(String source) async {
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('JSON root must be object');
    }
    await importJson(decoded);
  }

  Future<void> importJson(Map<String, dynamic> json) async {
    final itemsRaw = (json['items'] as List?) ?? const [];
    final occurrencesRaw = (json['occurrences'] as List?) ?? const [];
    final completionRaw = (json['completionRecords'] as List?) ?? const [];
    final settingsRaw = json['settings'] as Map<String, dynamic>?;

    await db.transaction(() async {
      await db.delete(db.completionRecords).go();
      await db.delete(db.occurrences).go();
      await db.delete(db.recurringItems).go();
      await db.delete(db.holidays).go();
      await db.delete(db.appSettings).go();

      if (settingsRaw != null) {
        await db.into(db.appSettings).insert(
          AppSettingsCompanion.insert(
            id: Value((settingsRaw['id'] as num?)?.toInt() ?? 1),
            horizonDays: Value((settingsRaw['horizonDays'] as num?)?.toInt() ?? 90),
            defaultNotifyTimeMinutes: Value(
              (settingsRaw['defaultNotifyTimeMinutes'] as num?)?.toInt() ?? 540,
            ),
          ),
          mode: InsertMode.insertOrReplace,
        );
      } else {
        await db.into(db.appSettings).insert(const AppSettingsCompanion.insert());
      }

      for (final raw in itemsRaw) {
        final map = raw as Map<String, dynamic>;
        await db.into(db.recurringItems).insert(
          RecurringItemsCompanion.insert(
            id: Value((map['id'] as num).toInt()),
            name: map['name'] as String,
            memo: Value(map['memo'] as String?),
            template: ItemTemplateType.values.byName(map['template'] as String),
            direction: CashflowDirection.values.byName(map['direction'] as String),
            amount: Value((map['amount'] as num?)?.toInt()),
            frequency: RecurrenceFrequency.values.byName(map['frequency'] as String),
            weekday: Value((map['weekday'] as num?)?.toInt()),
            dayOfMonth: Value((map['dayOfMonth'] as num?)?.toInt()),
            monthOfYear: Value((map['monthOfYear'] as num?)?.toInt()),
            anchorDateKey: (map['anchorDateKey'] as num).toInt(),
            notifyTimeMinutes: Value((map['notifyTimeMinutes'] as num?)?.toInt() ?? 540),
            isActive: Value(map['isActive'] as bool? ?? true),
            createdAt: Value(DateTime.parse(map['createdAt'] as String)),
            updatedAt: Value(DateTime.parse(map['updatedAt'] as String)),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }

      for (final raw in occurrencesRaw) {
        final map = raw as Map<String, dynamic>;
        await db.into(db.occurrences).insert(
          OccurrencesCompanion.insert(
            id: Value((map['id'] as num).toInt()),
            itemId: (map['itemId'] as num).toInt(),
            scheduledDateKey: (map['scheduledDateKey'] as num).toInt(),
            effectiveDateKey: (map['effectiveDateKey'] as num).toInt(),
            amountSnapshot: Value((map['amountSnapshot'] as num?)?.toInt()),
            createdAt: Value(DateTime.parse(map['createdAt'] as String)),
            updatedAt: Value(DateTime.parse(map['updatedAt'] as String)),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }

      for (final raw in completionRaw) {
        final map = raw as Map<String, dynamic>;
        await db.into(db.completionRecords).insert(
          CompletionRecordsCompanion.insert(
            id: Value((map['id'] as num).toInt()),
            occurrenceId: (map['occurrenceId'] as num).toInt(),
            completedAt: DateTime.parse(map['completedAt'] as String),
            note: Value(map['note'] as String?),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<String> exportPrettyJsonString() async {
    final payload = await exportJson();
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<List<OccurrenceView>> loadOpenOccurrencesForNotification({
    required DateTime start,
    required DateTime endInclusive,
  }) async {
    final rows = await _loadJoinedOccurrences(start: start, endInclusive: endInclusive);
    return rows.where((e) => !e.isCompleted).toList(growable: false);
  }

  Future<List<OccurrenceView>> _loadJoinedOccurrences({
    required DateTime start,
    required DateTime endInclusive,
  }) async {
    final startKey = dateKey(start);
    final endKey = dateKey(endInclusive);
    final query = db.select(db.occurrences).join(
      [
        innerJoin(db.recurringItems, db.recurringItems.id.equalsExp(db.occurrences.itemId)),
        leftOuterJoin(
          db.completionRecords,
          db.completionRecords.occurrenceId.equalsExp(db.occurrences.id),
        ),
      ],
    )
      ..where(db.occurrences.effectiveDateKey.isBetweenValues(startKey, endKey));

    final rows = await query.get();
    return rows
        .map(
          (row) => OccurrenceView(
            occurrence: row.readTable(db.occurrences),
            item: row.readTable(db.recurringItems),
            completion: row.readTableOrNull(db.completionRecords),
          ),
        )
        .toList(growable: false);
  }

  Future<HolidayProvider> _loadHolidayProvider() async {
    final holidayRows = await db.select(db.holidays).get();
    final keys = holidayRows.map((e) => e.dateKey).toSet();
    return SetHolidayProvider(keys);
  }

  RecurrenceRule _toRule(RecurringItem item) {
    final anchor = dateFromKey(item.anchorDateKey);

    switch (item.frequency) {
      case RecurrenceFrequency.weekly:
        return RecurrenceRule.weekly(
          anchorDate: anchor,
          weekday: item.weekday ?? anchor.weekday,
        );
      case RecurrenceFrequency.biweekly:
        return RecurrenceRule.biweekly(
          anchorDate: anchor,
          weekday: item.weekday ?? anchor.weekday,
        );
      case RecurrenceFrequency.monthly:
        return RecurrenceRule.monthly(
          anchorDate: anchor,
          dayOfMonth: item.dayOfMonth ?? anchor.day,
        );
      case RecurrenceFrequency.bimonthly:
        return RecurrenceRule.bimonthly(
          anchorDate: anchor,
          dayOfMonth: item.dayOfMonth ?? anchor.day,
        );
      case RecurrenceFrequency.yearly:
        return RecurrenceRule.yearly(
          anchorDate: anchor,
          month: item.monthOfYear ?? anchor.month,
          day: item.dayOfMonth ?? anchor.day,
        );
    }
  }

  Future<void> _upsertCompletion({
    required int occurrenceId,
    String? note,
  }) async {
    final existing = await (db.select(db.completionRecords)
          ..where((t) => t.occurrenceId.equals(occurrenceId)))
        .getSingleOrNull();
    if (existing == null) {
      await db.into(db.completionRecords).insert(
            CompletionRecordsCompanion.insert(
              occurrenceId: occurrenceId,
              completedAt: DateTime.now(),
              note: Value(note),
            ),
            mode: InsertMode.insertOrReplace,
          );
      return;
    }
    await (db.update(db.completionRecords)..where((t) => t.id.equals(existing.id))).write(
      CompletionRecordsCompanion(
        note: Value(note),
        completedAt: Value(DateTime.now()),
      ),
    );
  }
}
