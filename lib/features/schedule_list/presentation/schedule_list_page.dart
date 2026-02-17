/// schedule_list_page.dart
/// ------------------------------------------------------------
/// 다가오는 일정 리스트 화면.
/// MVP 목표:
/// - 다가오는 순으로 occurrence를 정렬하여 표시
/// - 필터(지출/입금/미완료)와 빠른 완료 처리
///
/// 현재는 placeholder만 둡니다.
import 'package:flutter/material.dart';

class ScheduleListPage extends StatelessWidget {
  const ScheduleListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('List')),
      body: Center(
        child: Text('다가오는 일정 리스트는 다음 단계에서 구현'),
      ),
    );
  }
}
