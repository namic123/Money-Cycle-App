/// settings_page.dart
/// ------------------------------------------------------------
/// 설정 화면.
/// MVP 목표:
/// - 알림 권한 상태/요청
/// - 기본 알림 시간(기본 09:00 + 사용자 선택)
/// - horizonDays(앞으로 N일치 생성 범위)
/// - 공휴일 업데이트(로컬 캐시 갱신)
/// - 백업/복원(JSON)
///
/// 현재는 라우팅/빌드 검증 placeholder 입니다.
///
/// 주의:
/// - AppBar가 const 생성자가 아니므로 `const Scaffold(...)` 사용 시 컴파일 에러가 납니다.
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: const Center(
        child: Text('설정 UI는 다음 단계에서 구현'),
      ),
    );
  }
}
