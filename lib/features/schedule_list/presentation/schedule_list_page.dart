/// schedule_list_page.dart
/// ------------------------------------------------------------
/// 다가오는 occurrence 리스트 화면입니다.
///
/// 제공 기능:
/// - 오늘~90일 일정 표시
/// - 상태별 배지(예정/완료/연기/스킵)
/// - 항목 단위 빠른 처리(완료/연기/스킵/예정복귀)
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/time/date_only.dart';
import '../../schedule/application/schedule_providers.dart';

class ScheduleListPage extends ConsumerWidget {
  const ScheduleListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(scheduleBootstrapProvider);
    final listAsync = ref.watch(upcomingOccurrencesProvider);
    final repo = ref.read(scheduleRepositoryProvider);
    final today = dateOnly(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text('List'),
      ),
      body: listAsync.when(
        data: (items) {
          if (items.isEmpty) {
            return const Center(
              child: Text('예정된 일정이 없습니다. + 버튼으로 항목을 추가해 주세요.'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final row = items[index];
              final isOverdue = row.effectiveDate.isBefore(today) && !row.isCompleted;
              return Card(
                child: ListTile(
                  title: Text(row.item.name),
                  subtitle: Text(
                    '${_formatDate(row.effectiveDate)} · ${row.amount}원'
                    '${row.occurrence.effectiveDateKey != row.occurrence.scheduledDateKey ? ' (보정됨)' : ''}',
                  ),
                  leading: _StatusChip(
                    completed: row.isCompleted,
                    skipped: row.isSkipped,
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      switch (action) {
                        case 'done':
                          await repo.markDone(row.occurrence.id);
                          break;
                        case 'postpone':
                          await repo.postponeByDays(row.occurrence.id, 1);
                          break;
                        case 'skip':
                          await repo.markSkipped(row.occurrence.id);
                          break;
                        case 'planned':
                          await repo.markPlanned(row.occurrence.id);
                          break;
                      }
                      ref.invalidate(dashboardSummaryProvider);
                      ref.invalidate(calendarMonthOccurrencesProvider);
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'done', child: Text('완료 처리')),
                      PopupMenuItem(value: 'postpone', child: Text('1일 연기')),
                      PopupMenuItem(value: 'skip', child: Text('스킵')),
                      PopupMenuItem(value: 'planned', child: Text('예정으로 복귀')),
                    ],
                  ),
                  textColor: isOverdue ? Colors.red.shade700 : null,
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text('리스트 로드 실패: $error'),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.completed,
    required this.skipped,
  });

  final bool completed;
  final bool skipped;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color color;
    if (skipped) {
      label = '스킵';
      color = Colors.grey;
    } else if (completed) {
      label = '완료';
      color = Colors.green;
    } else {
      label = '예정';
      color = Colors.blue;
    }

    return Chip(
      label: Text(label),
      labelStyle: TextStyle(color: color),
      side: BorderSide(color: color.withOpacity(0.4)),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}

String _formatDate(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}
