/// app_router.dart
/// ------------------------------------------------------------
/// go_router 라우팅 설계의 핵심 파일입니다.
///
/// 요구사항(현재 단계):
/// - 하단 탭 4개(대시보드/캘린더/리스트/설정)
/// - FAB로 "정기 항목 추가" 화면을 '탭 위'에 전체 화면으로 띄우기
///
/// 설계 포인트:
/// 1) StatefulShellRoute.indexedStack
///    - 탭 전환 시 각 탭의 상태(스크롤 위치 등)를 유지하기 위해 사용합니다.
/// 2) root navigator 분리
///    - 탭(쉘) 네비게이터 위로 "에디터" 같은 전체 화면 페이지를 띄우기 위해 사용합니다.
///    - parentNavigatorKey를 rootKey로 지정하면, 탭 구조 위로 안정적으로 push 됩니다.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/calendar/presentation/calendar_page.dart';
import '../../features/dashboard/presentation/dashboard_page.dart';
import '../../features/item_editor/presentation/item_editor_page.dart';
import '../../features/schedule_list/presentation/schedule_list_page.dart';
import '../../features/settings/presentation/settings_page.dart';
import '../shell/bottom_nav_scaffold.dart';

class AppRouter {
  /// root navigator:
  /// - 탭(쉘)과 분리된 최상단 네비게이터입니다.
  /// - 에디터 화면을 "탭 위로" 띄우기 위해 필요합니다.
  static final GlobalKey<NavigatorState> _rootKey = GlobalKey<NavigatorState>();

  // ----- 탭 라우트 경로 -----
  static const String dashboard = '/';
  static const String calendar = '/calendar';
  static const String list = '/list';
  static const String settings = '/settings';

  // ----- 에디터(탭 위 전체화면) 경로 -----
  static const String itemNew = '/item/new';
  static const String itemEdit = '/item/:id/edit';

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: dashboard,

    routes: [
      /// [1] 탭 영역(쉘)
      /// - 4개의 branch(탭)를 indexedStack으로 보관합니다.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          // 이 위젯이 BottomNavigationBar + body(navigationShell)을 관리합니다.
          return BottomNavScaffold(navigationShell: navigationShell);
        },
        branches: [
          /// 대시보드 탭
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: dashboard,
                builder: (_, __) => const DashboardPage(),
              ),
            ],
          ),
          /// 캘린더 탭
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: calendar,
                builder: (_, __) => const CalendarPage(),
              ),
            ],
          ),
          /// 리스트 탭
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: list,
                builder: (_, __) => const ScheduleListPage(),
              ),
            ],
          ),
          /// 설정 탭
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: settings,
                builder: (_, __) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),

      /// [2] 탭 위로 띄우는 전체화면 페이지들
      /// - parentNavigatorKey를 _rootKey로 지정해서
      ///   "탭 네비게이터"가 아니라 "루트 네비게이터"에 push 됩니다.
      GoRoute(
        path: itemNew,
        parentNavigatorKey: _rootKey,
        builder: (_, __) => const ItemEditorPage(mode: ItemEditorMode.create),
      ),
      GoRoute(
        path: itemEdit,
        parentNavigatorKey: _rootKey,
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          return ItemEditorPage(mode: ItemEditorMode.edit, editItemId: id);
        },
      ),
    ],

    /// 라우팅 에러(잘못된 path 등) 시 보여줄 화면
    errorBuilder: (_, state) => Scaffold(
      body: Center(
        child: Text('Route error: ${state.error}'),
      ),
    ),
  );
}
