/// moneycycle_app.dart
/// ------------------------------------------------------------
/// 앱의 최상위 위젯입니다.
/// - MaterialApp.router를 사용하여 go_router 기반 라우팅을 연결합니다.
/// - Material 3 테마(useMaterial3)만 최소 적용한 상태로 시작합니다.
///
/// 학습 포인트:
/// - MaterialApp.router를 쓰면 Navigator를 직접 다루지 않고,
///   라우팅 규칙을 go_router로 일원화할 수 있습니다.
import 'package:flutter/material.dart';

import 'router/app_router.dart';

class MoneyCycleApp extends StatelessWidget {
  const MoneyCycleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MoneyCycle',
      debugShowCheckedModeBanner: false,

      // MVP 단계에서는 과한 테마 커스텀을 하지 않고 Material3 기반만 적용합니다.
      theme: ThemeData(useMaterial3: true),

      // go_router의 라우터 설정을 주입합니다.
      routerConfig: AppRouter.router,
    );
  }
}
