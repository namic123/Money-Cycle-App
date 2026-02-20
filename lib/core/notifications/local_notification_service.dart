/// local_notification_service.dart
/// ------------------------------------------------------------
/// 로컬 알림 초기화/권한요청/스케줄링을 담당합니다.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../features/schedule/application/schedule_repository.dart';

class LocalNotificationService {
  LocalNotificationService(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();
    try {
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('UTC'));
    }

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iOSSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );
    await _plugin.initialize(settings);
    _initialized = true;
  }

  Future<void> requestPermissions() async {
    final androidImpl = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.requestNotificationsPermission();

    final iosImpl = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    await iosImpl?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> syncScheduledNotifications({
    required List<OccurrenceView> openOccurrences,
    required DateTime now,
    required int horizonDays,
  }) async {
    await initialize();
    await _plugin.cancelAll();

    final end = DateTime(now.year, now.month, now.day).add(Duration(days: horizonDays - 1));
    for (final row in openOccurrences) {
      for (final offset in row.options.notifyOffsets) {
        final scheduledDate = row.effectiveDate.subtract(Duration(days: offset));
        if (scheduledDate.isBefore(DateTime(now.year, now.month, now.day))) continue;
        if (scheduledDate.isAfter(end)) continue;

        final notifyAt = _toNotifyDateTime(
          date: scheduledDate,
          minutes: row.item.notifyTimeMinutes,
        );
        if (notifyAt.isBefore(now)) continue;

        final id = _notificationId(row.occurrence.id, offset);
        await _plugin.zonedSchedule(
          id,
          row.item.name,
          offset == 0 ? '오늘 일정입니다. 완료 여부를 확인하세요.' : '$offset일 후 예정된 일정입니다.',
          tz.TZDateTime.from(notifyAt, tz.local),
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'moneycycle_reminders',
              'MoneyCycle Reminders',
              channelDescription: 'Recurring cashflow reminders',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: 'occurrence:${row.occurrence.id}',
        );
      }
    }
  }

  int _notificationId(int occurrenceId, int offsetDays) => occurrenceId * 100 + offsetDays;

  DateTime _toNotifyDateTime({
    required DateTime date,
    required int minutes,
  }) {
    final hour = minutes ~/ 60;
    final minute = minutes % 60;
    return DateTime(date.year, date.month, date.day, hour, minute);
  }
}

final localNotificationPluginProvider = FlutterLocalNotificationsPlugin();
