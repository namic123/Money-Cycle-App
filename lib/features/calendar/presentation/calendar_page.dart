/// calendar_page.dart
/// ------------------------------------------------------------
/// 월간 캘린더 + 선택일 일정 리스트 화면입니다.
///
/// 구현 포인트:
/// - 외부 캘린더 패키지 없이 기본 Grid로 월 뷰를 구성
/// - 선택 월 occurrence를 미리 읽고 날짜별 카운트를 맵으로 계산
/// - 선택 날짜의 일정만 하단 리스트에 표시
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/time/date_only.dart';
import '../../schedule/application/schedule_providers.dart';

class CalendarPage extends ConsumerWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(scheduleBootstrapProvider);
    final month = ref.watch(calendarMonthProvider);
    final selectedDate = ref.watch(calendarSelectedDateProvider);
    final monthAsync = ref.watch(calendarMonthOccurrencesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
      ),
      body: monthAsync.when(
        data: (rows) {
          final countByDateKey = <int, int>{};
          for (final row in rows) {
            final key = dateKey(row.effectiveDate);
            countByDateKey[key] = (countByDateKey[key] ?? 0) + 1;
          }

          final selectedRows = rows
              .where((e) => isSameDate(e.effectiveDate, selectedDate))
              .toList(growable: false);

          return Column(
            children: [
              _MonthHeader(
                month: month,
                onPrev: () {
                  ref.read(calendarMonthProvider.notifier).state =
                      DateTime(month.year, month.month - 1, 1);
                },
                onNext: () {
                  ref.read(calendarMonthProvider.notifier).state =
                      DateTime(month.year, month.month + 1, 1);
                },
              ),
              _WeekdayHeader(),
              Expanded(
                child: _MonthGrid(
                  month: month,
                  selectedDate: selectedDate,
                  countByDateKey: countByDateKey,
                  onSelectDate: (date) {
                    ref.read(calendarSelectedDateProvider.notifier).state = date;
                  },
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: selectedRows.isEmpty
                    ? const Center(child: Text('선택한 날짜의 일정이 없습니다.'))
                    : ListView.builder(
                        itemCount: selectedRows.length,
                        itemBuilder: (context, index) {
                          final row = selectedRows[index];
                          return ListTile(
                            title: Text(row.item.name),
                            subtitle: Text('${row.amount}원'),
                          );
                        },
                      ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('캘린더 로드 실패: $error')),
      ),
    );
  }
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({
    required this.month,
    required this.onPrev,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final label = '${month.year}.${month.month.toString().padLeft(2, '0')}';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          IconButton(onPressed: onPrev, icon: const Icon(Icons.chevron_left)),
          Expanded(
            child: Center(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_right)),
        ],
      ),
    );
  }
}

class _WeekdayHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: weekdays
            .map(
              (e) => Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(e),
                  ),
                ),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.month,
    required this.selectedDate,
    required this.countByDateKey,
    required this.onSelectDate,
  });

  final DateTime month;
  final DateTime selectedDate;
  final Map<int, int> countByDateKey;
  final ValueChanged<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final startOffset = firstDay.weekday - DateTime.monday;
    final dayCount = lastDay.day;
    final totalCells = ((startOffset + dayCount + 6) ~/ 7) * 7;

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.0,
      ),
      itemCount: totalCells,
      itemBuilder: (context, index) {
        final day = index - startOffset + 1;
        if (day <= 0 || day > dayCount) {
          return const SizedBox.shrink();
        }

        final date = DateTime(month.year, month.month, day);
        final key = dateKey(date);
        final selected = isSameDate(date, selectedDate);
        final count = countByDateKey[key] ?? 0;

        return InkWell(
          onTap: () => onSelectDate(date),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(day.toString()),
                if (count > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: CircleAvatar(
                      radius: 9,
                      child: Text(
                        count.toString(),
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
