/// dashboard_page.dart
/// ------------------------------------------------------------
/// 대시보드 화면(B 방향 핵심).
/// MVP 목표:
/// - 다음 7일 예정 지출/입금 합계
/// - 이번 달 합계 + Top N
/// - 미완료 경고 카드
///
/// 현재 단계에서는 "동작 확인"을 위해 placeholder UI만 둡니다.
/// 다음 단계에서 Riverpod + DB 쿼리 결과로 채워넣습니다.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_router.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              title: Text('다음 7일 요약'),
              subtitle: Text('예정 지출/입금 합계를 표시할 영역'),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              title: Text('이번 달 요약 + Top N'),
              subtitle: Text('미완료 경고 카드도 함께 표시할 영역'),
            ),
          ),
          const SizedBox(height: 24),

          /// FAB가 있지만, 동작 확인용으로 버튼도 하나 제공합니다.
          FilledButton(
            onPressed: () => context.push(AppRouter.itemNew),
            child: const Text('정기 항목 추가(테스트)'),
          ),
        ],
      ),
    );
  }
}
