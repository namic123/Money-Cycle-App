/// holiday_provider.dart
/// ------------------------------------------------------------
/// 공휴일(휴무일) 판단 인터페이스.
///
/// 왜 인터페이스로?
/// - MVP에서는 "공휴일 날짜 목록"을 로컬DB에 저장/갱신할 예정입니다.
/// - 테스트에서는 간단한 Set 기반으로 대체가 필요합니다.
/// - 구현을 분리하면 '공휴일 데이터 소스'가 바뀌어도 도메인 로직이 안정적입니다.
library;

import '../../core/time/date_only.dart';

abstract class HolidayProvider {
  /// 해당 날짜가 공휴일이면 true
  bool isHoliday(DateTime date);
}

/// 가장 단순한 구현: yyyyMMdd 키 Set로 공휴일 관리
class SetHolidayProvider implements HolidayProvider {
  SetHolidayProvider(Set<int> holidayKeys) : _holidayKeys = holidayKeys;

  final Set<int> _holidayKeys;

  @override
  bool isHoliday(DateTime date) => _holidayKeys.contains(dateKey(date));
}
