/// widget_test.dart
/// ------------------------------------------------------------
/// 앱이 "최소한 부팅되는지" 확인하는 스모크(Smoke) 테스트입니다.
///
/// 왜 필요한가?
/// - 도메인 테스트만 있다고 해도, 라우팅/위젯 트리 쪽이 깨지면 앱이 실행되지 않습니다.
/// - 이 테스트는 "앱 루트가 정상 빌드되고 초기 화면이 뜨는지"를 빠르게 검증합니다.
///
/// 주의:
/// - main.dart에서는 ProviderScope로 감싸지만,
///   테스트에서도 동일하게 감싸는 습관을 들이면(특히 추후 Provider가 추가될 때) 안정적입니다.
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/native.dart';

import '../lib/app/moneycycle_app.dart';
import '../lib/core/providers/database_provider.dart';
import '../lib/data/local/db/app_database.dart';

void main() {
  testWidgets('MoneyCycleApp boots and shows Dashboard', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());

    // 1) 앱 루트를 테스트 환경에서 렌더링
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
        ],
        child: MoneyCycleApp(),
      ),
    );

    // 2) 라우팅/프레임 렌더링이 끝날 때까지 대기
    await tester.pumpAndSettle();

    // 3) 초기 화면(Dashboard)의 AppBar 타이틀이 보이는지 확인
    expect(find.text('Dashboard'), findsOneWidget);

    await db.close();
  });
}
