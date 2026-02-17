/// business_day_adjuster.dart
/// ------------------------------------------------------------
/// 주말/공휴일 보정 정책을 적용하여 "실제 처리일(effectiveDate)"을 구합니다.
///
/// MVP 요구사항:
/// - 주말이면 전날/다음날로 이동(옵션)
/// - 공휴일도 같이 적용(사용자 요청)
///
/// 설계:
/// - scheduledDate: 반복 규칙에 의해 나온 "원래 날짜"
/// - effectiveDate: 정책(전/후)으로 이동한 "실제 날짜"
library;

import 'package:flutter/foundation.dart';
import '../../core/time/date_only.dart';
import 'holiday_provider.dart';

enum BusinessDayAdjustment {
  none,
  previousBusinessDay,
  nextBusinessDay,
}

@immutable
class AdjustedDate {
  const AdjustedDate({
    required this.scheduledDate,
    required this.effectiveDate,
    required this.shiftDays,
    required this.adjusted,
  });

  /// 보정 전 날짜(월말 보정까지는 반영된 상태)
  final DateTime scheduledDate;

  /// 보정 후 날짜(주말/공휴일 이동 적용)
  final DateTime effectiveDate;

  /// scheduled -> effective로 이동한 일수(음수: 이전, 양수: 이후)
  final int shiftDays;

  /// 보정 여부
  final bool adjusted;
}

class BusinessDayAdjuster {
  const BusinessDayAdjuster(this.holidays);

  final HolidayProvider holidays;

  bool isWeekend(DateTime date) {
    final wd = date.weekday;
    return wd == DateTime.saturday || wd == DateTime.sunday;
  }

  bool isNonBusinessDay(DateTime date) {
    // "주말 OR 공휴일"이면 휴무일로 간주
    return isWeekend(date) || holidays.isHoliday(date);
  }

  /// 정책에 따라 날짜를 보정합니다.
  ///
  /// - none: 보정하지 않음
  /// - previousBusinessDay: 휴무일이면 하루씩 과거로 이동
  /// - nextBusinessDay: 휴무일이면 하루씩 미래로 이동
  ///
  /// 안전장치:
  /// - 무한 루프를 방지하기 위해 최대 31회 이동 제한(현실적으로 충분)
  AdjustedDate adjust(DateTime scheduledDate, BusinessDayAdjustment policy) {
    final start = dateOnly(scheduledDate);

    if (policy == BusinessDayAdjustment.none) {
      return AdjustedDate(
        scheduledDate: start,
        effectiveDate: start,
        shiftDays: 0,
        adjusted: false,
      );
    }

    var cursor = start;
    var shift = 0;

    // 휴무일이 아니면 그대로
    if (!isNonBusinessDay(cursor)) {
      return AdjustedDate(
        scheduledDate: start,
        effectiveDate: cursor,
        shiftDays: 0,
        adjusted: false,
      );
    }

    // 휴무일이면 정책 방향으로 하루씩 이동
    final step = policy == BusinessDayAdjustment.previousBusinessDay ? -1 : 1;

    for (var i = 0; i < 31; i++) {
      cursor = cursor.add(Duration(days: step));
      shift += step;

      if (!isNonBusinessDay(cursor)) {
        return AdjustedDate(
          scheduledDate: start,
          effectiveDate: cursor,
          shiftDays: shift,
          adjusted: true,
        );
      }
    }

    // 여기까지 오면 비정상(연속 휴무일 31일) → 그대로 반환(방어적)
    return AdjustedDate(
      scheduledDate: start,
      effectiveDate: start,
      shiftDays: 0,
      adjusted: false,
    );
  }
}
