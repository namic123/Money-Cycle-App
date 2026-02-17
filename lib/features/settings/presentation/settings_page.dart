/// settings_page.dart
/// ------------------------------------------------------------
/// 설정 화면(MVP)
///
/// 이번 단계 추가:
/// - DB Self-check 버튼: DB 열기 + app_settings 기본 row 확인 + 스낵바 출력
///
/// 주의:
/// - 지금은 "검증용" UI입니다. 이후에 알림 시간/공휴일 업데이트/백업 메뉴로 확장합니다.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _runDbSelfCheck(BuildContext context, WidgetRef ref) async {
    // 1) DB 인스턴스 획득(이 순간 실제 DB가 열립니다)
    final db = ref.read(appDatabaseProvider);

    // 2) settings row(id=1)이 존재하는지 확인(없으면 생성)
    final settings = await db.settingsDao.getOrCreate();

    // 3) 결과 표시
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'DB OK ✅  horizonDays=${settings.horizonDays}, defaultNotify=${settings.defaultNotifyTimeMinutes}min',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('DB Self-check'),
            subtitle: const Text('Open DB and verify default settings row'),
            trailing: const Icon(Icons.database),
            onTap: () => _runDbSelfCheck(context, ref),
          ),
        ],
      ),
    );
  }
}
