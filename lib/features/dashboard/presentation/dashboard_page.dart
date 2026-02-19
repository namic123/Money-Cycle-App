/// dashboard_page.dart
/// ------------------------------------------------------------
/// B 방향 MVP 대시보드 화면입니다.
///
/// 섹션:
/// - 다음 7일 지출/입금 합계
/// - 이번 달 지출/입금 합계
/// - 미완료 경고
/// - 주요 항목 Top N
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_router.dart';
import '../../schedule/application/schedule_providers.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 앱 진입 시 한 번 동기화해서 occurrence 누락 가능성을 줄입니다.
    ref.watch(scheduleBootstrapProvider);
    final summaryAsync = ref.watch(dashboardSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.refresh(scheduleBootstrapProvider.future);
          ref.invalidate(dashboardSummaryProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            summaryAsync.when(
              data: (summary) => Column(
                children: [
                  _SummaryCard(
                    title: '다음 7일',
                    rows: [
                      _AmountRow('예정 지출', summary.upcomingExpense7d),
                      _AmountRow('예정 입금', summary.upcomingIncome7d),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _SummaryCard(
                    title: '이번 달',
                    rows: [
                      _AmountRow('예정 지출', summary.monthExpense),
                      _AmountRow('예정 입금', summary.monthIncome),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: Icon(
                        summary.overdueCount > 0 ? Icons.warning_amber : Icons.check_circle,
                        color: summary.overdueCount > 0 ? Colors.orange : Colors.green,
                      ),
                      title: const Text('미완료 경고'),
                      subtitle: Text('오늘 이전 미완료 항목 ${summary.overdueCount}건'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('주요 항목 Top ${summary.topItems.length}'),
                          const SizedBox(height: 8),
                          if (summary.topItems.isEmpty)
                            const Text('데이터가 없습니다.')
                          else
                            ...summary.topItems.map(
                              (item) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text(item.name)),
                                    Text('${item.amount}원'),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              loading: () => const Card(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
              error: (error, _) => Card(
                child: ListTile(
                  title: const Text('대시보드 로드 실패'),
                  subtitle: Text(error.toString()),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => context.push(AppRouter.itemNew),
              icon: const Icon(Icons.add),
              label: const Text('정기 항목 추가'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.rows,
  });

  final String title;
  final List<_AmountRow> rows;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            ...rows.map(
              (row) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(row.label),
                    Text('${row.amount}원'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountRow {
  const _AmountRow(this.label, this.amount);

  final String label;
  final int amount;
}
