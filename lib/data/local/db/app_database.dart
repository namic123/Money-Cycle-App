/// app_database.dart
/// ------------------------------------------------------------
/// MoneyCycle v1 로컬 DB 스키마(Drift)
///
/// 설계 원칙:
/// - "로컬 퍼스트"이므로 앱이 서버 없이 완전 동작해야 함
/// - 반복 규칙(recurring_items)과 실제 인스턴스(occurrences)를 분리
/// - 알림은 다음 단계에서 occurrences 기반으로 "앞으로 N일치" 스케줄링
///
/// 날짜 저장 전략:
/// - DateTime(타임존/시간) 대신 dateKey(yyyyMMdd int)를 기본 사용
/// - 이유: 일정/달력/조회는 '날짜 단위'가 핵심이며, 범위 조회가 쉬움
///
/// 참고: Drift setup & deps는 공식 문서 흐름을 따름.
/// https://drift.simonbinder.eu/setup/ :contentReference[oaicite:4]{index=4}

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../../domain/schedule/business_day_adjuster.dart';
import '../../../domain/schedule/recurrence_rule.dart';
import 'converters.dart';

part 'app_database.g.dart';

/// 지출/입금 구분(현금흐름 대시보드 계산의 기준)
enum CashflowDirection { expense, income }

/// 항목 템플릿(UX에서 빠른 등록용)
enum ItemTemplateType {
  utility,      // 공과금(전기/가스/수도/관리비/통신 등)
  autoTransfer, // 자동이체(보험/적금/렌탈 등)
  cardPayment,  // 카드 결제일
  salary,       // 월급/정기입금
  subscription, // 구독
  loanInterest, // 대출이자
  insurance,    // 보험료
  other,
}

/// occurrence 상태(MVP)
enum OccurrenceStatus { planned, done, postponed, skipped }

/// 정기 항목 테이블
class RecurringItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 사용자에게 보여질 이름
  TextColumn get name => text().withLength(min: 1, max: 60)();

  /// 옵션 설명(메모)
  TextColumn get memo => text().nullable().withLength(min: 0, max: 200)();

  /// 템플릿 타입(TEXT)
  TextColumn get template =>
      text().map(const EnumNameConverter(ItemTemplateType.values))();

  /// 지출/입금(TEXT)
  TextColumn get direction =>
      text().map(const EnumNameConverter(CashflowDirection.values))();

  /// 금액(KRW, 정수) - 선택
  IntColumn get amount => integer().nullable()();

  // ---------------------------
  // Recurrence (반복 규칙)
  // ---------------------------

  /// weekly/biweekly/monthly/bimonthly/yearly
  TextColumn get frequency =>
      text().map(const EnumNameConverter(RecurrenceFrequency.values))();

  /// weekly/biweekly에서 사용(1~7)
  IntColumn get weekday => integer().nullable()();

  /// monthly/bimonthly/yearly에서 사용(1~31)
  IntColumn get dayOfMonth => integer().nullable()();

  /// yearly에서 사용(1~12)
  IntColumn get monthOfYear => integer().nullable()();

  /// 격주/격월 정렬을 위한 기준일(yyyyMMdd)
  IntColumn get anchorDateKey => integer()();

  // ---------------------------
  // Business day adjustment
  // ---------------------------

  /// 주말/공휴일 보정 정책
  TextColumn get adjustmentPolicy =>
      text().map(const EnumNameConverter(BusinessDayAdjustment.values))()
          .withDefault(const Constant('none'));

  // ---------------------------
  // Notifications (다음 단계에서 실제 스케줄링)
  // ---------------------------

  /// 예: [7,1,0] (7일전/1일전/당일)
  /// - JSON(TEXT)로 저장해 UX에서 유연하게 편집 가능
  TextColumn get notifyOffsetsJson =>
      text().map(const IntListJsonConverter())
          .withDefault(const Constant('[7,1,0]'));

  /// 기본 알림 시각(분 단위)
  /// - 09:00 => 540
  IntColumn get notifyTimeMinutes =>
      integer().withDefault(const Constant(540))();

  /// 활성/비활성
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  /// 생성/수정 타임스탬프
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

/// 앞으로 N일치로 미리 생성되는 occurrence
class Occurrences extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 어떤 정기 항목에서 생성됐는지
  IntColumn get itemId =>
      integer().references(RecurringItems, #id, onDelete: KeyAction.cascade)();

  /// 반복 규칙(월말 보정 포함)으로 계산된 날짜 yyyyMMdd
  IntColumn get scheduledDateKey => integer()();

  /// 주말/공휴일 보정까지 적용된 날짜 yyyyMMdd
  IntColumn get effectiveDateKey => integer()();

  /// 생성 시점의 금액 스냅샷(나중에 항목 금액이 바뀌어도 히스토리 보존용)
  IntColumn get amountSnapshot => integer().nullable()();

  /// planned/done/postponed/skipped
  TextColumn get status =>
      text().map(const EnumNameConverter(OccurrenceStatus.values))()
          .withDefault(const Constant('planned'));

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  /// 동일 itemId + scheduledDateKey는 중복 생성되면 안 됨(유니크)
  @override
  List<String> get customConstraints =>
      ['UNIQUE(item_id, scheduled_date_key)'];
}

/// 완료 기록(히스토리)
class CompletionRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get occurrenceId =>
      integer().references(Occurrences, #id, onDelete: KeyAction.cascade)();

  DateTimeColumn get completedAt => dateTime()();

  TextColumn get note => text().nullable().withLength(min: 0, max: 200)();

  /// occurrence 1개당 completion은 1개(유니크)
  @override
  List<String> get customConstraints => ['UNIQUE(occurrence_id)'];
}

/// 공휴일(휴무일)
class Holidays extends Table {
  /// yyyyMMdd를 PK로
  IntColumn get dateKey => integer()();

  TextColumn get name => text().withLength(min: 1, max: 40)();

  BoolColumn get isObserved => boolean().withDefault(const Constant(false))();

  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {dateKey};
}

/// 앱 전역 설정(단일 Row)
class AppSettings extends Table {
  /// 항상 1행만 쓰는 용도(싱글톤)
  IntColumn get id => integer().withDefault(const Constant(1))();

  /// 앞으로 몇 일치 occurrence를 미리 생성할지(기본 90일)
  IntColumn get horizonDays => integer().withDefault(const Constant(90))();

  /// 기본 알림 시각(분 단위)
  IntColumn get defaultNotifyTimeMinutes =>
      integer().withDefault(const Constant(540))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [RecurringItems, Occurrences, CompletionRecords, Holidays, AppSettings],
  daos: [RecurringItemsDao, OccurrencesDao, SettingsDao],
)
class AppDatabase extends _$AppDatabase {
  /// drift_flutter 권장: defaults()로 플랫폼별 DB 오픈 단순화 :contentReference[oaicite:5]{index=5}
  AppDatabase.defaults() : super(driftDatabase(name: 'moneycycle_db'));

  /// 테스트/특수 상황에서 executor 주입 가능하게 열어둠
  AppDatabase(QueryExecutor executor) : super(executor);

  @override
  int get schemaVersion => 1;

  /// v1은 createAll로 시작
  /// - 향후 drift_dev make-migrations로 안전한 업그레이드로 전환 가능 :contentReference[oaicite:6]{index=6}
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      // FK 강제 (SQLite는 기본 OFF일 수 있음)
      await customStatement('PRAGMA foreign_keys = ON');

      // DB가 처음 생성됐을 때 settings 1행을 보장
      if (details.wasCreated) {
        await into(appSettings).insert(
          const AppSettingsCompanion.insert(),
          mode: InsertMode.insertOrIgnore,
        );
      }
    },
  );
}

/// 정기 항목 DAO
@DriftAccessor(tables: [RecurringItems])
class RecurringItemsDao extends DatabaseAccessor<AppDatabase>
    with _$RecurringItemsDaoMixin {
  RecurringItemsDao(super.db);

  Stream<List<RecurringItem>> watchActiveItems() {
    return (select(recurringItems)
      ..where((t) => t.isActive.equals(true))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<int> createItem(RecurringItemsCompanion data) {
    return into(recurringItems).insert(data);
  }

  Future<void> updateItemById(int id, RecurringItemsCompanion patch) async {
    await (update(recurringItems)..where((t) => t.id.equals(id))).write(patch);
  }

  Future<void> deleteItem(int id) async {
    await (delete(recurringItems)..where((t) => t.id.equals(id))).go();
  }
}

/// occurrence DAO
@DriftAccessor(tables: [Occurrences])
class OccurrencesDao extends DatabaseAccessor<AppDatabase>
    with _$OccurrencesDaoMixin {
  OccurrencesDao(super.db);

  /// 특정 item의 미래 occurrence를 재생성할 때 유용:
  /// fromDateKey 이상을 삭제하고 새로 넣는 패턴(성능/단순성 균형)
  Future<void> deleteOccurrencesFrom(int itemId, int fromDateKey) async {
    await (delete(occurrences)
      ..where((t) => t.itemId.equals(itemId) & t.scheduledDateKey.isBiggerOrEqualValue(fromDateKey)))
        .go();
  }

  Future<void> insertOccurrencesBatch(List<OccurrencesCompanion> rows) async {
    if (rows.isEmpty) return;
    await batch((b) => b.insertAll(occurrences, rows, mode: InsertMode.insertOrIgnore));
  }
}

/// settings DAO
@DriftAccessor(tables: [AppSettings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Future<AppSetting> getOrCreate() async {
    // 항상 id=1을 사용
    final existing = await (select(appSettings)..where((t) => t.id.equals(1))).getSingleOrNull();
    if (existing != null) return existing;

    await into(appSettings).insert(
      const AppSettingsCompanion.insert(),
      mode: InsertMode.insertOrIgnore,
    );
    return (select(appSettings)..where((t) => t.id.equals(1))).getSingle();
  }

  Future<void> updateSettings(AppSettingsCompanion patch) async {
    await (update(appSettings)..where((t) => t.id.equals(1))).write(patch);
  }
}
