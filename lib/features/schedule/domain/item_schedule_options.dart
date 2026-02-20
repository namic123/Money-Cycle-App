/// item_schedule_options.dart
/// ------------------------------------------------------------
/// DB 스키마 변경 없이 항목별 일정 옵션을 memo 필드에 직렬화/역직렬화합니다.
///
/// 저장 포맷:
/// - 사용자 메모 본문 + 마지막 줄 메타 태그
/// - 예: "관리비 자동이체\n@@mc:{\"weekend\":\"next\",\"offsets\":[7,1,0]}"
library;

import 'dart:convert';

import '../../../domain/schedule/business_day_adjuster.dart';

const _metaPrefix = '@@mc:';

class ItemScheduleOptions {
  const ItemScheduleOptions({
    required this.weekendPolicy,
    required this.notifyOffsets,
  });

  final BusinessDayAdjustment weekendPolicy;
  final List<int> notifyOffsets;

  static const defaults = ItemScheduleOptions(
    weekendPolicy: BusinessDayAdjustment.none,
    notifyOffsets: [7, 1, 0],
  );
}

class MemoWithOptions {
  const MemoWithOptions({
    required this.userMemo,
    required this.options,
  });

  final String userMemo;
  final ItemScheduleOptions options;
}

MemoWithOptions parseMemoWithOptions(String? raw) {
  final text = (raw ?? '').trimRight();
  if (text.isEmpty) {
    return const MemoWithOptions(userMemo: '', options: ItemScheduleOptions.defaults);
  }

  final lines = text.split('\n');
  final last = lines.last.trim();
  if (!last.startsWith(_metaPrefix)) {
    return MemoWithOptions(userMemo: text, options: ItemScheduleOptions.defaults);
  }

  try {
    final jsonPart = last.substring(_metaPrefix.length);
    final decoded = jsonDecode(jsonPart);
    if (decoded is! Map<String, dynamic>) {
      return MemoWithOptions(userMemo: text, options: ItemScheduleOptions.defaults);
    }

    final weekend = decoded['weekend'] as String? ?? 'none';
    final offsetsRaw = (decoded['offsets'] as List?) ?? const [7, 1, 0];
    final offsets = offsetsRaw.map((e) => (e as num).toInt()).toSet().toList()..sort((a, b) => b.compareTo(a));

    final policy = switch (weekend) {
      'previousBusinessDay' => BusinessDayAdjustment.previousBusinessDay,
      'nextBusinessDay' => BusinessDayAdjustment.nextBusinessDay,
      _ => BusinessDayAdjustment.none,
    };

    final content = lines.sublist(0, lines.length - 1).join('\n').trimRight();
    return MemoWithOptions(
      userMemo: content,
      options: ItemScheduleOptions(
        weekendPolicy: policy,
        notifyOffsets: offsets.isEmpty ? const [7, 1, 0] : offsets,
      ),
    );
  } catch (_) {
    return MemoWithOptions(userMemo: text, options: ItemScheduleOptions.defaults);
  }
}

String composeMemoWithOptions({
  required String userMemo,
  required ItemScheduleOptions options,
}) {
  final normalizedMemo = userMemo.trimRight();
  final meta = jsonEncode({
    'weekend': options.weekendPolicy.name,
    'offsets': options.notifyOffsets,
  });
  if (normalizedMemo.isEmpty) {
    return '$_metaPrefix$meta';
  }
  return '$normalizedMemo\n$_metaPrefix$meta';
}
