/// occurrences.dart
/// ---------------------------------------------------------------------------
/// “발생 인스턴스(Occurrence)” 테이블입니다.
///
/// 개념:
/// - RecurringItems(정기 정의)를 기반으로, 실제 달력에 찍히는 “각 날짜의 일정”을 저장합니다.
/// - 알림 스케줄링도 결국은 이 Occurrence 단위로 잡게 됩니다.
/// - 상태(예정/완료/연기/스킵)를 기록하면 히스토리/완료율 계산이 쉬워집니다.
/// ---------------------------------------------------------------------------

import 'package:drift/drift.dart';

/// 일정 상태
enum OccurrenceStatus { planned, completed, deferred, skipped }

class OccurrenceStatusConverter extends TypeConverter<OccurrenceStatus, String> {
  const OccurrenceStatusConverter();

  @override
  OccurrenceStatus fromSql(String fromDb) => OccurrenceStatus.values.byName(fromDb);

  @override
  String toSql(OccurrenceStatus value) => value.name;
}

class Occurrences extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// 어떤 정기항목에서 생성된 인스턴스인지 (FK)
  IntColumn get recurringItemId => integer()();

  /// 실제 예정일(보정 적용 후 최종 날짜)
  DateTimeColumn get scheduledAt => dateTime()();

  /// 해당 시점에 스냅샷으로 확정된 금액(선택)
  /// - 정기항목 금액이 바뀌어도, 과거 기록은 유지하고 싶으면 스냅샷이 유용합니다.
  IntColumn get amountSnapshotKrw => integer().nullable()();

  /// 상태
  TextColumn get status =>
      text().map(const OccurrenceStatusConverter()).withDefault(const Constant('planned'))();

  /// 완료 처리 시각
  DateTimeColumn get completedAt => dateTime().nullable()();

  /// 생성/수정 시각
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

/// (MVP) FK/인덱스는 다음 커밋에서 drift의 constraints로 확장 예정
}
