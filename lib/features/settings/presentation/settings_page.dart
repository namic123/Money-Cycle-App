/// settings_page.dart
/// ------------------------------------------------------------
/// 설정 화면(MVP)입니다.
///
/// 제공 기능:
/// - DB self-check
/// - horizonDays 변경
/// - JSON 백업 내보내기(복사용 다이얼로그)
/// - JSON 가져오기(붙여넣기)
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' show Value;

import '../../../core/providers/database_provider.dart';
import '../../../data/local/db/app_database.dart';
import '../../schedule/application/schedule_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _runDbSelfCheck(BuildContext context, WidgetRef ref) async {
    final db = ref.read(appDatabaseProvider);
    final settings = await db.settingsDao.getOrCreate();

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'DB OK · horizonDays=${settings.horizonDays}, defaultNotify=${settings.defaultNotifyTimeMinutes}min',
        ),
      ),
    );
  }

  Future<void> _editHorizon(BuildContext context, WidgetRef ref, AppSetting current) async {
    final controller = TextEditingController(text: current.horizonDays.toString());
    final value = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Occurrence 생성 범위(일)'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: '예: 90'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')),
          FilledButton(
            onPressed: () {
              Navigator.pop(context, int.tryParse(controller.text.trim()));
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );

    if (value == null || value < 7 || value > 365) return;
    final db = ref.read(appDatabaseProvider);
    await db.settingsDao.updateSettings(
      AppSettingsCompanion(
        horizonDays: Value(value),
      ),
    );
    await ref.read(scheduleRepositoryProvider).syncAllActiveItems();
    ref.invalidate(appSettingsProvider);
    ref.invalidate(dashboardSummaryProvider);
    ref.invalidate(upcomingOccurrencesProvider);
    ref.invalidate(calendarMonthOccurrencesProvider);
  }

  Future<void> _exportJson(BuildContext context, WidgetRef ref) async {
    final json = await ref.read(scheduleRepositoryProvider).exportPrettyJsonString();
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('백업 JSON'),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: SelectableText(json),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: json));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('클립보드에 복사했습니다.')),
                );
              }
            },
            child: const Text('복사'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('닫기'),
          ),
        ],
      ),
    );
  }

  Future<void> _importJson(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    final raw = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('백업 JSON 가져오기'),
        content: SizedBox(
          width: 500,
          child: TextField(
            controller: controller,
            minLines: 8,
            maxLines: 16,
            decoration: const InputDecoration(
              hintText: '여기에 JSON을 붙여넣으세요',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('가져오기'),
          ),
        ],
      ),
    );

    if (raw == null || raw.trim().isEmpty) return;

    try {
      await ref.read(scheduleRepositoryProvider).importJsonString(raw);
      await ref.read(scheduleRepositoryProvider).syncAllActiveItems();
      ref.invalidate(activeItemsProvider);
      ref.invalidate(appSettingsProvider);
      ref.invalidate(dashboardSummaryProvider);
      ref.invalidate(upcomingOccurrencesProvider);
      ref.invalidate(calendarMonthOccurrencesProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('복원 완료')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('복원 실패: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(appSettingsProvider);
    final itemsAsync = ref.watch(activeItemsProvider);
    final repo = ref.read(scheduleRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('DB Self-check'),
            subtitle: const Text('DB 연결과 기본 settings row를 확인합니다'),
            trailing: const Icon(Icons.database),
            onTap: () => _runDbSelfCheck(context, ref),
          ),
          settingsAsync.when(
            data: (settings) => ListTile(
              title: const Text('Occurrence 생성 범위'),
              subtitle: Text('현재 ${settings.horizonDays}일'),
              trailing: const Icon(Icons.edit),
              onTap: () => _editHorizon(context, ref, settings),
            ),
            loading: () => const ListTile(
              title: Text('Occurrence 생성 범위'),
              subtitle: Text('로딩 중...'),
            ),
            error: (error, _) => ListTile(
              title: const Text('Occurrence 생성 범위'),
              subtitle: Text('불러오기 실패: $error'),
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text('백업 내보내기 (JSON)'),
            subtitle: const Text('현재 로컬 데이터를 JSON 문자열로 출력합니다'),
            trailing: const Icon(Icons.upload_file),
            onTap: () => _exportJson(context, ref),
          ),
          ListTile(
            title: const Text('백업 가져오기 (JSON)'),
            subtitle: const Text('JSON 문자열을 붙여넣어 데이터 복원'),
            trailing: const Icon(Icons.download),
            onTap: () => _importJson(context, ref),
          ),
          const Divider(),
          const ListTile(
            title: Text('정기 항목 관리'),
            subtitle: Text('편집/삭제'),
          ),
          itemsAsync.when(
            data: (items) {
              if (items.isEmpty) {
                return const ListTile(
                  title: Text('등록된 항목이 없습니다'),
                );
              }
              return Column(
                children: items
                    .map(
                      (item) => ListTile(
                        title: Text(item.name),
                        subtitle: Text(
                          '${item.direction == CashflowDirection.expense ? '지출' : '입금'}'
                          ' · ${item.amount ?? 0}원',
                        ),
                        onTap: () => context.push('/item/${item.id}/edit'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            final ok = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('항목 삭제'),
                                content: Text('${item.name} 항목을 삭제할까요?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, false),
                                    child: const Text('취소'),
                                  ),
                                  FilledButton(
                                    onPressed: () => Navigator.pop(context, true),
                                    child: const Text('삭제'),
                                  ),
                                ],
                              ),
                            );
                            if (ok != true) return;
                            await repo.deleteItem(item.id);
                            ref.invalidate(activeItemsProvider);
                            ref.invalidate(dashboardSummaryProvider);
                            ref.invalidate(upcomingOccurrencesProvider);
                            ref.invalidate(calendarMonthOccurrencesProvider);
                          },
                        ),
                      ),
                    )
                    .toList(growable: false),
              );
            },
            loading: () => const ListTile(title: Text('항목 로딩 중...')),
            error: (error, _) => ListTile(title: Text('항목 로드 실패: $error')),
          ),
        ],
      ),
    );
  }
}
