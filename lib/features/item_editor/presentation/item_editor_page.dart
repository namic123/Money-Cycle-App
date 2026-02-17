/// item_editor_page.dart
/// ------------------------------------------------------------
/// 정기 항목 등록/편집 화면.
///
/// 왜 모드를 나누나?
/// - Create(생성)과 Edit(수정)은 UI는 비슷하지만,
///   초기값 로딩/삭제 버튼 노출/저장 로직 등이 달라지기 때문에
///   mode를 명시하면 유지보수가 쉬워집니다.
///
/// 현재 단계에서는 폼 구현 전이므로 placeholder UI만 둡니다.
/// 다음 단계에서 템플릿/주기/알림/주말+공휴일 보정 폼을 붙입니다.
import 'package:flutter/material.dart';

enum ItemEditorMode {
  /// 새 항목 생성
  create,

  /// 기존 항목 편집
  edit,
}

class ItemEditorPage extends StatelessWidget {
  const ItemEditorPage({
    super.key,
    required this.mode,
    this.editItemId,
  });

  final ItemEditorMode mode;

  /// edit 모드에서만 사용되는 식별자(문자열로 받되, 나중에 int로 변경 가능)
  final String? editItemId;

  @override
  Widget build(BuildContext context) {
    final title = mode == ItemEditorMode.create
        ? 'Add Item'
        : 'Edit Item (id=$editItemId)';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '등록/편집 폼은 다음 단계에서 구현합니다.\n'
                  '- 템플릿\n- 금액(선택)\n- 주기(매주/격주/매월/격월/매년)\n'
                  '- 주말+공휴일 보정\n- 알림(7일/1일/당일 + 시간)',
            ),
            const SizedBox(height: 16),

            /// 닫기: root navigator에 push된 화면이므로 pop으로 닫습니다.
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('닫기'),
            ),
          ],
        ),
      ),
    );
  }
}
