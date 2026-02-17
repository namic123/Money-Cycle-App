/// recurrence_rule.dart
/// ------------------------------------------------------------
/// 정기 항목의 "반복 규칙"을 표현합니다.
///
/// MVP 지원 주기:
/// - 매주(weekly)
/// - 격주(biweekly)
/// - 매월(monthly)
/// - 격월(bimonthly)
/// - 매년(yearly)
///
/// 설계 포인트:
/// - anchorDate(기준일)를 명시하면 "항목이 언제 시작되는지"가 고정되어
///   격주/격월 같은 규칙이 흔들리지 않습니다.
/// - weekday는 DateTime.monday(1) ~ DateTime.sunday(7) 범위를 사용합니다.
library;

import 'package:flutter/foundation.dart';
import '../../core/time/date_only.dart';

enum RecurrenceFrequency {
  weekly,
  biweekly,
  monthly,
  bimonthly,
  yearly,
}

@immutable
class RecurrenceRule {
  const RecurrenceRule._({
    required this.frequency,
    required this.anchorDate,
    this.weekday,
    this.dayOfMonth,
    this.monthOfYear,
  });

  final RecurrenceFrequency frequency;

  /// 반복 규칙의 기준일(시작점).
  /// - dateOnly로 정규화하여 저장합니다.
  final DateTime anchorDate;

  /// weekly/biweekly에서 사용 (1~7)
  final int? weekday;

  /// monthly/bimonthly에서 사용 (1~31)
  final int? dayOfMonth;

  /// yearly에서 사용 (1~12)
  final int? monthOfYear;

  /// 매주: weekday 기준
  factory RecurrenceRule.weekly({
    required DateTime anchorDate,
    required int weekday,
  }) {
    assert(weekday >= DateTime.monday && weekday <= DateTime.sunday);
    return RecurrenceRule._(
      frequency: RecurrenceFrequency.weekly,
      anchorDate: dateOnly(anchorDate),
      weekday: weekday,
    );
  }

  /// 격주: anchorDate를 기준으로 2주 간격
  factory RecurrenceRule.biweekly({
    required DateTime anchorDate,
    required int weekday,
  }) {
    assert(weekday >= DateTime.monday && weekday <= DateTime.sunday);
    return RecurrenceRule._(
      frequency: RecurrenceFrequency.biweekly,
      anchorDate: dateOnly(anchorDate),
      weekday: weekday,
    );
  }

  /// 매월: dayOfMonth 기준(월말 보정은 generator에서 처리)
  factory RecurrenceRule.monthly({
    required DateTime anchorDate,
    required int dayOfMonth,
  }) {
    assert(dayOfMonth >= 1 && dayOfMonth <= 31);
    return RecurrenceRule._(
      frequency: RecurrenceFrequency.monthly,
      anchorDate: dateOnly(anchorDate),
      dayOfMonth: dayOfMonth,
    );
  }

  /// 격월: anchorDate의 월을 기준으로 2개월 간격
  factory RecurrenceRule.bimonthly({
    required DateTime anchorDate,
    required int dayOfMonth,
  }) {
    assert(dayOfMonth >= 1 && dayOfMonth <= 31);
    return RecurrenceRule._(
      frequency: RecurrenceFrequency.bimonthly,
      anchorDate: dateOnly(anchorDate),
      dayOfMonth: dayOfMonth,
    );
  }

  /// 매년: month/day 기준(2/29 같은 경우 월말 보정 처리)
  factory RecurrenceRule.yearly({
    required DateTime anchorDate,
    required int month,
    required int day,
  }) {
    assert(month >= 1 && month <= 12);
    assert(day >= 1 && day <= 31);
    return RecurrenceRule._(
      frequency: RecurrenceFrequency.yearly,
      anchorDate: dateOnly(anchorDate),
      monthOfYear: month,
      dayOfMonth: day,
    );
  }
}
