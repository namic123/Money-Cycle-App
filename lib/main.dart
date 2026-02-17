/// main.dart
/// ------------------------------------------------------------
/// MoneyCycle 앱의 시작점(Entry Point)입니다.
/// 1) Flutter 엔진 초기화(WidgetsFlutterBinding)
/// 2) Riverpod의 전역 컨테이너(ProviderScope)로 앱 감싸기
/// 3) 루트 위젯(MoneyCycleApp) 실행
///
/// 학습 포인트:
/// - ProviderScope는 "앱 전체에서 Provider를 읽을 수 있게 해주는 컨테이너"입니다.
/// - 앱 최상단에 1번만 두는 것이 일반적입니다.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/moneycycle_app.dart';

Future<void> main() async {
  // Flutter 프레임워크가 네이티브 플랫폼 채널 등을 사용하기 전에 필수 초기화
  WidgetsFlutterBinding.ensureInitialized();

  // ProviderScope 아래에서 Riverpod provider를 자유롭게 사용 가능
  runApp(
    const ProviderScope(
      child: MoneyCycleApp(),
    ),
  );
}
