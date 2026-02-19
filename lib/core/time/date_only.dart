/// date_only.dart
/// ------------------------------------------------------------
/// "날짜(연/월/일)만" 안전하게 다루기 위한 유틸.
///
/// 왜 필요한가?
/// - DateTime은 시/분/초 + 타임존이 포함됩니다.
/// - 우리 앱의 도메인 규칙(주기/주말/공휴일 보정)은 "날짜 단위"가 핵심입니다.
/// - 따라서 항상 DateTime을 '자정(00:00) 로컬'로 정규화(dateOnly)해서 비교/키 생성합니다.
///
/// 주의:
/// - 한국(KST)은 DST가 없어 날짜 차이(inDays)가 비교적 안정적이지만,
///   나중에 알림(timezone)과 결합할 때는 timezone 패키지로 보완할 예정입니다.
library;

import 'package:flutter/foundation.dart';

/// DateTime을 "연/월/일"만 남긴 로컬 자정 DateTime으로 정규화합니다.
DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

/// yyyyMMdd 형태의 정수 키로 변환합니다.
/// - Set/Map 키로 쓰기 쉽고, 날짜 비교에도 유용합니다.
int dateKey(DateTime dt) => dt.year * 10000 + dt.month * 100 + dt.day;

/// yyyyMMdd 정수 키를 다시 DateTime(로컬 자정)으로 변환합니다.
DateTime dateFromKey(int key) {
  final year = key ~/ 10000;
  final month = (key % 10000) ~/ 100;
  final day = key % 100;
  return DateTime(year, month, day);
}

/// 날짜(연/월/일) 동등 비교
bool isSameDate(DateTime a, DateTime b) => dateKey(a) == dateKey(b);

/// 날짜(연/월/일) 비교: a < b면 true
bool isBeforeDate(DateTime a, DateTime b) => dateKey(a) < dateKey(b);

/// 날짜(연/월/일) 비교: a > b면 true
bool isAfterDate(DateTime a, DateTime b) => dateKey(a) > dateKey(b);

/// 말일(해당 연/월의 마지막 일)을 구합니다.
/// 예) lastDayOfMonth(2026, 2) == 28
int lastDayOfMonth(int year, int month) {
  // DateTime(year, month + 1, 0) 는 month의 마지막 날을 의미합니다.
  return DateTime(year, month + 1, 0).day;
}

/// 윤년 여부
bool isLeapYear(int year) {
  // Gregorian leap year rules
  if (year % 400 == 0) return true;
  if (year % 100 == 0) return false;
  return year % 4 == 0;
}

/// 원하는 일(dayOfMonth)이 해당 월에 존재하지 않으면 말일로 "클램프"합니다.
/// 예) 2월 30일 -> 2월 28일(또는 29일)
int clampDayOfMonth({required int year, required int month, required int desiredDay}) {
  assert(desiredDay >= 1 && desiredDay <= 31);
  final last = lastDayOfMonth(year, month);
  return desiredDay <= last ? desiredDay : last;
}

/// YearMonth: (연, 월) 단위 반복을 안전하게 다루기 위한 값 객체
@immutable
class YearMonth implements Comparable<YearMonth> {
  const YearMonth(this.year, this.month) : assert(month >= 1 && month <= 12);

  final int year;
  final int month;

  factory YearMonth.fromDate(DateTime dt) => YearMonth(dt.year, dt.month);

  /// 월 인덱스(비교/차이 계산용)
  int get index => year * 12 + (month - 1);

  /// deltaMonths 만큼 월을 더한 YearMonth 반환
  YearMonth addMonths(int deltaMonths) {
    final newIndex = index + deltaMonths;
    final newYear = newIndex ~/ 12;
    final newMonth = (newIndex % 12) + 1;
    return YearMonth(newYear, newMonth);
  }

  /// this -> other까지 몇 개월 차이인지(양수/음수 가능)
  int monthsUntil(YearMonth other) => other.index - index;

  @override
  int compareTo(YearMonth other) => index.compareTo(other.index);

  @override
  String toString() => '$year-${month.toString().padLeft(2, '0')}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is YearMonth && other.year == year && other.month == month);

  @override
  int get hashCode => Object.hash(year, month);
}
