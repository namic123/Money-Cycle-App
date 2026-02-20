import 'package:flutter_test/flutter_test.dart';

import '../../../lib/domain/schedule/business_day_adjuster.dart';
import '../../../lib/features/schedule/domain/item_schedule_options.dart';

void main() {
  group('Item schedule options codec', () {
    test('parse empty memo -> defaults', () {
      final parsed = parseMemoWithOptions('');
      expect(parsed.userMemo, '');
      expect(parsed.options.weekendPolicy, BusinessDayAdjustment.none);
      expect(parsed.options.notifyOffsets, [7, 1, 0]);
    });

    test('compose + parse roundtrip keeps memo and options', () {
      final memo = composeMemoWithOptions(
        userMemo: '전기요금 자동이체',
        options: const ItemScheduleOptions(
          weekendPolicy: BusinessDayAdjustment.nextBusinessDay,
          notifyOffsets: [7, 3, 1, 0],
        ),
      );
      final parsed = parseMemoWithOptions(memo);
      expect(parsed.userMemo, '전기요금 자동이체');
      expect(parsed.options.weekendPolicy, BusinessDayAdjustment.nextBusinessDay);
      expect(parsed.options.notifyOffsets, [7, 3, 1, 0]);
    });

    test('invalid meta json falls back to defaults and keeps user memo', () {
      final parsed = parseMemoWithOptions('memo text\n@@mc:{not-json');
      expect(parsed.userMemo, 'memo text\n@@mc:{not-json');
      expect(parsed.options.weekendPolicy, BusinessDayAdjustment.none);
      expect(parsed.options.notifyOffsets, [7, 1, 0]);
    });

    test('memo without meta keeps original memo', () {
      final parsed = parseMemoWithOptions('일반 메모');
      expect(parsed.userMemo, '일반 메모');
      expect(parsed.options.weekendPolicy, BusinessDayAdjustment.none);
    });

    test('offsets are de-duplicated and sorted descending', () {
      final memo = '@@mc:{"weekend":"none","offsets":[1,7,1,0]}';
      final parsed = parseMemoWithOptions(memo);
      expect(parsed.options.notifyOffsets, [7, 1, 0]);
    });
  });
}
