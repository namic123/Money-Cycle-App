/// settings_page.dart
/// ------------------------------------------------------------
/// 설정 화면.
/// MVP 목표:
/// - 알림 권한 상태, 기본 알림 시간
/// - horizonDays(미리 생성 범위)
/// - 공휴일 업데이트
/// - 백업/복원(JSON)
///
/// 현재는 placeholder만 둡니다.
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: Center(
        child: Text('설정 UI는 다음 단계에서 구현'),
      ),
    );
  }
}
