import 'package:flutter_test/flutter_test.dart';

// ⚠️ 여기의 "moneycycle"을 pubspec.yaml의 name으로 맞추세요.
import 'package:moneycycle/core/time/date_only.dart';
import 'package:moneycycle/domain/schedule/business_day_adjuster.dart';
import 'package:moneycycle/domain/schedule/holiday_provider.dart';
import 'package:moneycycle/domain/schedule/occurrence_generator.dart';
import 'package:moneycycle/domain/schedule/recurrence_rule.dart';

void main() {
  group('Date utilities', () {
    test('lastDayOfMonth: Feb non-leap year -> 28', () {
      expect(lastDayOfMonth(2026, 2), 28);
    });

    test('lastDayOfMonth: Feb leap year -> 29', () {
      expect(lastDayOfMonth(2024, 2), 29);
    });

    test('clampDayOfMonth: April 31 -> April 30', () {
      final d = clampDayOfMonth(year: 2026, month: 4, desiredDay: 31);
      expect(d, 30);
    });

    test('clampDayOfMonth: Feb 30 (non-leap) -> Feb 28', () {
      final d = clampDayOfMonth(year: 2026, month: 2, desiredDay: 30);
      expect(d, 28);
    });
  });

  group('BusinessDayAdjuster', () {
    test('Weekend adjust previous: Saturday -> Friday', () {
      final holidays = SetHolidayProvider({});
      final adjuster = BusinessDayAdjuster(holidays);

      final sat = DateTime(2026, 2, 14); // Saturday
      expect(sat.weekday, DateTime.saturday);

      final adjusted = adjuster.adjust(sat, BusinessDayAdjustment.previousBusinessDay);
      expect(adjusted.effectiveDate, DateTime(2026, 2, 13));
      expect(adjusted.shiftDays, -1);
      expect(adjusted.adjusted, true);
    });

    test('Weekend adjust next: Sunday -> Monday', () {
      final holidays = SetHolidayProvider({});
      final adjuster = BusinessDayAdjuster(holidays);

      final sun = DateTime(2026, 2, 15); // Sunday
      expect(sun.weekday, DateTime.sunday);

      final adjusted = adjuster.adjust(sun, BusinessDayAdjustment.nextBusinessDay);
      expect(adjusted.effectiveDate, DateTime(2026, 2, 16));
      expect(adjusted.shiftDays, 1);
      expect(adjusted.adjusted, true);
    });

    test('Holiday adjust next: holiday Monday -> Tuesday', () {
      // 2026-02-16을 공휴일로 가정
      final holidayKeys = {dateKey(DateTime(2026, 2, 16))};
      final holidays = SetHolidayProvider(holidayKeys);
      final adjuster = BusinessDayAdjuster(holidays);

      final holidayMon = DateTime(2026, 2, 16);
      expect(holidayMon.weekday, DateTime.monday);

      final adjusted = adjuster.adjust(holidayMon, BusinessDayAdjustment.nextBusinessDay);
      expect(adjusted.effectiveDate, DateTime(2026, 2, 17));
      expect(adjusted.shiftDays, 1);
      expect(adjusted.adjusted, true);
    });

    test('Holiday+Weekend previous: holiday Monday -> previous Friday', () {
      // 월요일이 공휴일이면 previous는 일/토도 휴무라서 금요일로 점프해야 함
      final holidayKeys = {dateKey(DateTime(2026, 2, 16))};
      final holidays = SetHolidayProvider(holidayKeys);
      final adjuster = BusinessDayAdjuster(holidays);

      final holidayMon = DateTime(2026, 2, 16);

      final adjusted = adjuster.adjust(holidayMon, BusinessDayAdjustment.previousBusinessDay);
      expect(adjusted.effectiveDate, DateTime(2026, 2, 13)); // Fri
      expect(adjusted.shiftDays, -3);
      expect(adjusted.adjusted, true);
    });
  });

  group('OccurrenceGenerator', () {
    test('Biweekly alignment: anchor Monday produces every 2 weeks', () {
      final holidays = SetHolidayProvider({});
      final adjuster = BusinessDayAdjuster(holidays);
      final generator = OccurrenceGenerator(adjuster: adjuster);

      final rule = RecurrenceRule.biweekly(
        anchorDate: DateTime(2026, 2, 2), // Monday
        weekday: DateTime.monday,
      );

      final list = generator.generate(
        rule: rule,
        rangeStart: DateTime(2026, 2, 1),
        rangeEndInclusive: DateTime(2026, 3, 1),
        adjustmentPolicy: BusinessDayAdjustment.none,
      );

      final dates = list.map((o) => o.scheduledDate).toList();
      expect(dates, [DateTime(2026, 2, 2), DateTime(2026, 2, 16)]);
    });

    test('Monthly: day 31 clamps in Feb (2026) -> Feb 28', () {
      final holidays = SetHolidayProvider({});
      final adjuster = BusinessDayAdjuster(holidays);
      final generator = OccurrenceGenerator(adjuster: adjuster);

      final rule = RecurrenceRule.monthly(
        anchorDate: DateTime(2026, 1, 31),
        dayOfMonth: 31,
      );

      final list = generator.generate(
        rule: rule,
        rangeStart: DateTime(2026, 2, 1),
        rangeEndInclusive: DateTime(2026, 2, 28),
        adjustmentPolicy: BusinessDayAdjustment.none,
      );

      expect(list.length, 1);
      expect(list.first.scheduledDate, DateTime(2026, 2, 28));
    });

    test('Bimonthly interval: Jan -> Mar -> May (3 occurrences)', () {
      final holidays = SetHolidayProvider({});
      final adjuster = BusinessDayAdjuster(holidays);
      final generator = OccurrenceGenerator(adjuster: adjuster);

      final rule = RecurrenceRule.bimonthly(
        anchorDate: DateTime(2026, 1, 10),
        dayOfMonth: 10,
      );

      final list = generator.generate(
        rule: rule,
        rangeStart: DateTime(2026, 1, 1),
        rangeEndInclusive: DateTime(2026, 6, 30),
        adjustmentPolicy: BusinessDayAdjustment.none,
      );

      final dates = list.map((o) => o.scheduledDate).toList();
      expect(dates, [DateTime(2026, 1, 10), DateTime(2026, 3, 10), DateTime(2026, 5, 10)]);
    });

    test('Yearly: Feb 29 clamps to Feb 28 on non-leap year', () {
      final holidays = SetHolidayProvider({});
      final adjuster = BusinessDayAdjuster(holidays);
      final generator = OccurrenceGenerator(adjuster: adjuster);

      final rule = RecurrenceRule.yearly(
        anchorDate: DateTime(2024, 2, 29),
        month: 2,
        day: 29,
      );

      final list = generator.generate(
        rule: rule,
        rangeStart: DateTime(2026, 1, 1),
        rangeEndInclusive: DateTime(2026, 12, 31),
        adjustmentPolicy: BusinessDayAdjustment.none,
      );

      expect(list.length, 1);
      expect(list.first.scheduledDate, DateTime(2026, 2, 28));
    });
  });
}
