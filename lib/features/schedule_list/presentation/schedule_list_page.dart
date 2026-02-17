/// schedule_list_page.dart
/// ------------------------------------------------------------
/// 다가오는 일정 리스트 화면.
/// - 향후 occurrence(발생 인스턴스)를 날짜순으로 보여주고
/// - 완료/연기/스킵 등의 빠른 액션을 제공할 예정입니다.
///
/// 현재는 라우팅/빌드 검증을 위한 placeholder 상태입니다.
///
/// 주의:
/// - AppBar가 const가 아니므로 `const Scaffold(...)` 사용 시 컴파일 에러가 납니다.
import 'package:flutter/material.dart';

class ScheduleListPage extends StatelessWidget {
  const ScheduleListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List'),
      ),
      body: const Center(
        child: Text('다가오는 일정 리스트는 다음 단계에서 구현'),
      ),
    );
  }
}
