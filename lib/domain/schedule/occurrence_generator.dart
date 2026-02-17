/// occurrence_generator.dart
/// ------------------------------------------------------------
/// 반복 규칙 + 보정 정책을 적용하여 "발생 인스턴스(Occurrence)" 목록을 생성합니다.
///
/// MVP 전략:
/// - "앞으로 N일치(예: 90일)" occurrence를 미리 생성하고
/// - 그 범위 내 알림도 함께 스케줄링(다음 단계)합니다.
///
/// 여기서는 날짜 생성과 보정만 담당합니다.
/// (알림 시간 09:00 및 n일 전 알림은 이후 Notification 모듈에서 결합)
library;

import 'package:flutter/foundation.dart';
import '../../core/time/date_only.dart';
import '../../core/time/date_only.dart' show YearMonth, clampDayOfMonth;
import 'business_day_adjuster.dart';
import 'recurrence_rule.dart';

@immutable
class Occurrence {
  const Occurrence({
    required this.scheduledDate,
    required this.effectiveDate,
    required this.shiftDays,
  });

  /// 반복 규칙(월말 보정 포함)에 의해 결정된 날짜
  final DateTime scheduledDate;

  /// 주말/공휴일 보정까지 적용된 날짜
  final DateTime effectiveDate;

  /// 보정 이동 일수(0이면 보정 없음)
  final int shiftDays;

  bool get isAdjusted => shiftDays != 0;
}

class OccurrenceGenerator {
  const OccurrenceGenerator({
    required this.adjuster,
  });

  final BusinessDayAdjuster adjuster;

  /// [rangeStart] ~ [rangeEndInclusive] 범위에서 occurrence 생성
  ///
  /// 주의:
  /// - DateTime은 내부적으로 dateOnly로 정규화하여 비교합니다.
  /// - rangeEndInclusive는 "포함"입니다. (UI에서 '다음 90일' 같은 요구에 직관적)
  List<Occurrence> generate({
    required RecurrenceRule rule,
    required DateTime rangeStart,
    required DateTime rangeEndInclusive,
    required BusinessDayAdjustment adjustmentPolicy,
  }) {
    final start = dateOnly(rangeStart);
    final end = dateOnly(rangeEndInclusive);

    assert(!isAfterDate(start, end), 'rangeStart must be <= rangeEndInclusive');

    switch (rule.frequency) {
      case RecurrenceFrequency.weekly:
        return _generateWeekly(
          rule: rule,
          start: start,
          end: end,
          stepDays: 7,
          adjustmentPolicy: adjustmentPolicy,
        );
      case RecurrenceFrequency.biweekly:
      // 격주는 14일 step이지만, 첫 날짜를 anchor 기준으로 정렬해야 합니다.
        return _generateBiWeekly(
          rule: rule,
          start: start,
          end: end,
          adjustmentPolicy: adjustmentPolicy,
        );
      case RecurrenceFrequency.monthly:
        return _generateMonthlyLike(
          rule: rule,
          start: start,
          end: end,
          monthInterval: 1,
          adjustmentPolicy: adjustmentPolicy,
        );
      case RecurrenceFrequency.bimonthly:
        return _generateMonthlyLike(
          rule: rule,
          start: start,
          end: end,
          monthInterval: 2,
          adjustmentPolicy: adjustmentPolicy,
        );
      case RecurrenceFrequency.yearly:
        return _generateYearly(
          rule: rule,
          start: start,
          end: end,
          adjustmentPolicy: adjustmentPolicy,
        );
    }
  }

  // -----------------------------
  // Weekly / Biweekly helpers
  // -----------------------------

  /// start 이후(포함) 가장 가까운 weekday(1~7) 날짜를 구합니다.
  DateTime _nextOrSameWeekday(DateTime start, int weekday) {
    final s = dateOnly(start);
    final delta = (weekday - s.weekday) % 7; // 0~6
    return s.add(Duration(days: delta));
  }

  List<Occurrence> _generateWeekly({
    required RecurrenceRule rule,
    required DateTime start,
    required DateTime end,
    required int stepDays,
    required BusinessDayAdjustment adjustmentPolicy,
  }) {
    final wd = rule.weekday!;
    var cursor = _nextOrSameWeekday(start, wd);

    final result = <Occurrence>[];

    while (!isAfterDate(cursor, end)) {
      final adjusted = adjuster.adjust(cursor, adjustmentPolicy);
      result.add(
        Occurrence(
          scheduledDate: adjusted.scheduledDate,
          effectiveDate: adjusted.effectiveDate,
          shiftDays: adjusted.shiftDays,
        ),
      );
      cursor = cursor.add(Duration(days: stepDays));
    }

    return result;
  }

  List<Occurrence> _generateBiWeekly({
    required RecurrenceRule rule,
    required DateTime start,
    required DateTime end,
    required BusinessDayAdjustment adjustmentPolicy,
  }) {
    final wd = rule.weekday!;
    final anchor = dateOnly(rule.anchorDate);

    // 1) start 이후(포함) 첫 weekday 후보
    var first = _nextOrSameWeekday(start, wd);

    // 2) anchor와의 주차 차이를 계산해서 "짝수 주차(0,2,4..)"에 맞춰 정렬
    //    - daysBetween가 14의 배수면 격주 정렬이 맞다고 볼 수 있습니다.
    final daysDiff = first.difference(anchor).inDays;
    final weeksDiff = daysDiff ~/ 7; // 정수 주차 차이(음수일 수 있으나 start>=today면 보통 양수)
    if (weeksDiff.isOdd) {
      first = first.add(const Duration(days: 7));
    }

    // 3) 이후는 14일 단위로 생성
    var cursor = first;
    final result = <Occurrence>[];

    while (!isAfterDate(cursor, end)) {
      final adjusted = adjuster.adjust(cursor, adjustmentPolicy);
      result.add(
        Occurrence(
          scheduledDate: adjusted.scheduledDate,
          effectiveDate: adjusted.effectiveDate,
          shiftDays: adjusted.shiftDays,
        ),
      );
      cursor = cursor.add(const Duration(days: 14));
    }

    return result;
  }

  // -----------------------------
  // Monthly / Bimonthly helpers
  // -----------------------------

  List<Occurrence> _generateMonthlyLike({
    required RecurrenceRule rule,
    required DateTime start,
    required DateTime end,
    required int monthInterval,
    required BusinessDayAdjustment adjustmentPolicy,
  }) {
    final desiredDay = rule.dayOfMonth!;
    final anchorYm = YearMonth.fromDate(rule.anchorDate);

    // 시작 월은 rangeStart 월과 anchor 월 중 더 늦은 쪽(과거 월은 생성 불필요)
    var ym = YearMonth.fromDate(start);
    if (ym.index < anchorYm.index) {
      ym = anchorYm;
    }

    // anchor 기준으로 monthInterval(1 or 2)에 정렬된 첫 월을 찾습니다.
    final offset = anchorYm.monthsUntil(ym); // >= 0
    final remainder = offset % monthInterval;
    if (remainder != 0) {
      ym = ym.addMonths(monthInterval - remainder);
    }

    final endYm = YearMonth.fromDate(end);

    final result = <Occurrence>[];

    // 월 단위로 반복하되, interval만큼 점프합니다.
    while (ym.index <= endYm.index) {
      final day = clampDayOfMonth(year: ym.year, month: ym.month, desiredDay: desiredDay);
      final scheduled = DateTime(ym.year, ym.month, day);

      // 같은 월이라도 scheduled가 start보다 앞이면 다음 interval로 넘깁니다.
      if (isBeforeDate(scheduled, start)) {
        ym = ym.addMonths(monthInterval);
        continue;
      }

      if (!isAfterDate(scheduled, end)) {
        final adjusted = adjuster.adjust(scheduled, adjustmentPolicy);
        result.add(
          Occurrence(
            scheduledDate: adjusted.scheduledDate,
            effectiveDate: adjusted.effectiveDate,
            shiftDays: adjusted.shiftDays,
          ),
        );
      }

      ym = ym.addMonths(monthInterval);
    }

    return result;
  }

  // -----------------------------
  // Yearly helper
  // -----------------------------

  List<Occurrence> _generateYearly({
    required RecurrenceRule rule,
    required DateTime start,
    required DateTime end,
    required BusinessDayAdjustment adjustmentPolicy,
  }) {
    final month = rule.monthOfYear!;
    final desiredDay = rule.dayOfMonth!;

    // yearly는 연 단위로 반복
    var year = start.year;
    if (year < rule.anchorDate.year) {
      year = rule.anchorDate.year;
    }

    final result = <Occurrence>[];

    while (year <= end.year) {
      final day = clampDayOfMonth(year: year, month: month, desiredDay: desiredDay);
      final scheduled = DateTime(year, month, day);

      if (!isBeforeDate(scheduled, start) && !isAfterDate(scheduled, end)) {
        final adjusted = adjuster.adjust(scheduled, adjustmentPolicy);
        result.add(
          Occurrence(
            scheduledDate: adjusted.scheduledDate,
            effectiveDate: adjusted.effectiveDate,
            shiftDays: adjusted.shiftDays,
          ),
        );
      }

      year += 1;
    }

    return result;
  }
}
