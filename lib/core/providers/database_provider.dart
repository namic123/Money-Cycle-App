/// database_provider.dart
/// ------------------------------------------------------------
/// Riverpod로 AppDatabase를 앱 전체에서 재사용하기 위한 Provider.
///
/// 설계 포인트:
/// - Provider는 "watch/read 되는 순간" 생성되므로 필요할 때만 DB가 열립니다.
/// - ref.onDispose(db.close)로 앱 종료 시 정리.
/// - 향후 테스트에서는 Provider override로 in-memory DB 주입 가능.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/local/db/app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.defaults();

  // Provider가 dispose 될 때 DB close
  ref.onDispose(() => db.close());

  return db;
});
