/// schedule_providers.dart
/// ------------------------------------------------------------
/// ScheduleRepository와 화면용 상태를 Riverpod으로 연결합니다.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/local_notification_service.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/time/date_only.dart';
import '../../../data/local/db/app_database.dart';
import 'schedule_repository.dart';

final scheduleRepositoryProvider = Provider<ScheduleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ScheduleRepository(db);
});

final localNotificationServiceProvider = Provider<LocalNotificationService>((ref) {
  return LocalNotificationService(localNotificationPluginProvider);
});

/// 앱 시작 후 한 번 호출해 occurrence 범위를 동기화합니다.
final scheduleBootstrapProvider = FutureProvider<void>((ref) async {
  final repo = ref.read(scheduleRepositoryProvider);
  final notifications = ref.read(localNotificationServiceProvider);
  await repo.syncAllActiveItems();
  final settings = await ref.read(appSettingsProvider.future);
  final today = dateOnly(DateTime.now());
  final open = await repo.loadOpenOccurrencesForNotification(
    start: today,
    endInclusive: today.add(Duration(days: settings.horizonDays - 1)),
  );
  await notifications.requestPermissions();
  await notifications.syncScheduledNotifications(
    openOccurrences: open,
    now: DateTime.now(),
    horizonDays: settings.horizonDays,
  );
});

final activeItemsProvider = StreamProvider<List<RecurringItem>>((ref) {
  final repo = ref.watch(scheduleRepositoryProvider);
  return repo.watchActiveItems();
});

/// 리스트 화면: 오늘~90일
final upcomingOccurrencesProvider = StreamProvider<List<OccurrenceView>>((ref) {
  final repo = ref.watch(scheduleRepositoryProvider);
  final today = dateOnly(DateTime.now());
  return repo.watchOccurrencesInRange(
    start: today,
    endInclusive: today.add(const Duration(days: 89)),
  );
});

/// 캘린더 선택 월 상태
final calendarMonthProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, 1);
});

/// 캘린더 선택 일자 상태
final calendarSelectedDateProvider = StateProvider<DateTime>((ref) {
  return dateOnly(DateTime.now());
});

final calendarMonthOccurrencesProvider = StreamProvider<List<OccurrenceView>>((ref) {
  final repo = ref.watch(scheduleRepositoryProvider);
  final month = ref.watch(calendarMonthProvider);
  final start = DateTime(month.year, month.month, 1);
  final end = DateTime(month.year, month.month + 1, 0);
  return repo.watchOccurrencesInRange(start: start, endInclusive: end);
});

final dashboardSummaryProvider = FutureProvider<DashboardSummary>((ref) async {
  final repo = ref.watch(scheduleRepositoryProvider);
  return repo.loadDashboardSummary(DateTime.now());
});

final appSettingsProvider = FutureProvider<AppSetting>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return db.settingsDao.getOrCreate();
});
