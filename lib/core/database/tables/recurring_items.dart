/// recurring_items.dart
/// ---------------------------------------------------------------------------
/// “정기 항목(Recurring Item)” 마스터 테이블입니다.
///
/// 핵심 개념:
/// - 사용자가 등록한 “정기 일정(공과금/월급/구독 등)”의 원본 정의를 저장합니다.
/// - 실제 캘린더/알림에 표시되는 “발생 인스턴스(Occurrence)”는 별도 테이블에서 관리합니다.
///
/// MVP에서 단순화를 위해:
/// - 주기/알림 옵션을 모두 정규화하지 않고, 일부는 단일 컬럼/문자열로 보관합니다.
///   (추후 안정화되면 정규화/구조 개선 가능)
/// ---------------------------------------------------------------------------

import 'package:drift/drift.dart';

/// 지출/입금 구분 (KRW 고정이라 통화는 저장하지 않음)
enum MoneyFlowType { expense, income }

/// 주기 타입(단순 버전)
enum RecurrenceType { monthly, weekly, biweekly, bimonthly, yearly }

/// 날짜 보정 정책(주말/공휴일 공통으로 재사용)
enum DayShiftPolicy {
  none,        // 보정 없음
  previousDay, // 전날로 이동
  nextDay,     // 다음날로 이동
}

/// Enum을 DB에 안전하게 저장하기 위한 변환기(Converter)
///
/// - DB에는 문자열로 저장: `expense`, `income`
/// - Dart에서는 enum으로 사용: MoneyFlowType.expense
class MoneyFlowTypeConverter extends TypeConverter<MoneyFlowType, String> {
  const MoneyFlowTypeConverter();

  @override
  MoneyFlowType fromSql(String fromDb) => MoneyFlowType.values.byName(fromDb);

  @override
  String toSql(MoneyFlowType value) => value.name;
}

class RecurrenceTypeConverter extends TypeConverter<RecurrenceType, String> {
  const RecurrenceTypeConverter();

  @override
  RecurrenceType fromSql(String fromDb) => RecurrenceType.values.byName(fromDb);

  @override
  String toSql(RecurrenceType value) => value.name;
}

class DayShiftPolicyConverter extends TypeConverter<DayShiftPolicy, String> {
  const DayShiftPolicyConverter();

  @override
  DayShiftPolicy fromSql(String fromDb) => DayShiftPolicy.values.byName(fromDb);

  @override
  String toSql(DayShiftPolicy value) => value.name;
}

/// 정기 항목 테이블
class RecurringItems extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 사용자 표시 이름 (예: "전기요금", "월급", "넷플릭스")
  TextColumn get name => text()();

  /// 지출/입금
  TextColumn get flowType =>
      text().map(const MoneyFlowTypeConverter())();

  /// 금액(원). 선택값이므로 nullable.
  /// - KRW 고정이므로 소수점 없이 int로 저장합니다.
  IntColumn get amountKrw => integer().nullable()();

  /// 주기 타입 (월간/주간/격주/격월/연간)
  TextColumn get recurrenceType =>
      text().map(const RecurrenceTypeConverter())();

  /// “매월 N일” 같은 규칙용 (monthly/bimonthly/yearly 등에 사용)
  /// - 예: 25일 결제면 dayOfMonth = 25
  IntColumn get dayOfMonth => integer().nullable()();

  /// “매주 요일” 같은 규칙용 (weekly/biweekly 등에 사용)
  /// - Dart DateTime.weekday 기준: 1=Mon ... 7=Sun
  IntColumn get weekday => integer().nullable()();

  /// 시작 기준일 (주기 계산의 앵커)
  /// - 발생 인스턴스 생성 시 기준점이 됩니다.
  DateTimeColumn get startDate => dateTime()();

  /// 기본 알림 시각(분 단위)
  /// - 예: 오전 9시 => 9*60 = 540
  /// - 사용자 설정으로 변경 가능
  IntColumn get reminderTimeMinutes => integer().withDefault(const Constant(540))();

  /// 알림 오프셋 목록(간단 버전)
  /// - 예: "7,1,0" => 7일 전, 1일 전, 당일
  /// - MVP에서는 문자열 저장 후 파싱 방식으로 단순화합니다.
  TextColumn get reminderOffsetsCsv => text().withDefault(const Constant("7,1,0"))();

  /// 주말 보정 정책
  TextColumn get weekendShiftPolicy =>
      text().map(const DayShiftPolicyConverter()).withDefault(const Constant('none'))();

  /// 공휴일 보정 정책 (요구사항 반영)
  TextColumn get holidayShiftPolicy =>
      text().map(const DayShiftPolicyConverter()).withDefault(const Constant('none'))();

  /// 활성 여부
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  /// 생성/수정 시각(간단 추적)
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
