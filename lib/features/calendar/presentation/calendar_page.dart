/// calendar_page.dart
/// ------------------------------------------------------------
/// 월간 캘린더 화면.
/// MVP 목표:
/// - 월간 그리드(일자별 지출/입금 배지)
/// - 날짜 선택 시 하단에 해당 날짜의 occurrence 리스트
///
/// 현재는 placeholder만 둡니다.
import 'package:flutter/material.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppBar(title: Text('Calendar')),
      body: Center(
        child: Text('캘린더 UI는 다음 단계에서 구현'),
      ),
    );
  }
}
