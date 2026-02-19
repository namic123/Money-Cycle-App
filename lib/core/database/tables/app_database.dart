/// app_database.dart
/// ---------------------------------------------------------------------------
/// MoneyCycle 앱의 로컬 DB(Drift) 진입점입니다.
///
/// - Drift는 `Table` 정의를 바탕으로 `build_runner`로 코드(`*.g.dart`)를 생성합니다.
/// - `drift_flutter`의 `driftDatabase(name: ...)`를 사용하면
///   플랫폼(Android/iOS/Windows 등)에 맞는 SQLite 저장 위치를 자동으로 잡아줍니다.
///   (기본적으로 documents 디렉토리 아래 `$name.sqlite` 형태) :contentReference[oaicite:8]{index=8}
///
/// 주의:
/// - 이 파일은 `part 'app_database.g.dart';`를 포함하므로,
///   `dart run build_runner build`를 실행해야 정상 컴파일됩니다.
/// ---------------------------------------------------------------------------

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/recurring_items.dart';
import 'tables/occurrences.dart';

part 'app_database.g.dart';

/// 앱 전체에서 사용하는 Drift Database 클래스입니다.
///
/// 설계 포인트(학습):
/// - 생성자를 2개로 나누는 이유:
///   1) `AppDatabase(QueryExecutor e)` : 테스트에서 인메모리 DB 등을 주입하기 좋음
///   2) `AppDatabase.defaults()`       : 실제 앱 기본 DB 오픈
@DriftDatabase(
  tables: [
    RecurringItems,
    Occurrences,
  ],
)
final class AppDatabase extends _$AppDatabase {
  /// 테스트/커스텀 실행기 주입용 생성자
  AppDatabase(super.e);

  /// 앱 기본 생성자: 플랫폼별 적절한 SQLite DB를 오픈합니다. :contentReference[oaicite:9]{index=9}
  AppDatabase.defaults() : super(driftDatabase(name: 'moneycycle'));

  /// 스키마 버전 (마이그레이션 기준)
  /// - 테이블 구조가 바뀌면 이 숫자를 올리고 migration 코드를 작성합니다.
  @override
  int get schemaVersion => 1;
}
