/// bottom_nav_scaffold.dart
/// ------------------------------------------------------------
/// 하단 탭 UI + 탭 콘텐츠(body)를 담당합니다.
///
/// 핵심:
/// - StatefulNavigationShell(go_router)가 탭별 네비게이션 상태를 관리합니다.
/// - FAB는 "정기 항목 추가" 진입점을 항상 고정합니다(입력 UX 단순화).
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_router.dart';

class BottomNavScaffold extends StatelessWidget {
  const BottomNavScaffold({
    super.key,
    required this.navigationShell,
  });

  /// go_router가 제공하는 탭 네비게이션 컨트롤러
  final StatefulNavigationShell navigationShell;

  /// 탭 클릭 처리
  /// - 동일 탭을 다시 클릭하면 그 탭의 "초기 라우트"로 돌아가도록 설정(UX 관례)
  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// navigationShell이 현재 선택된 탭의 라우트를 body에 표시합니다.
      body: navigationShell,

      /// 가장 중요한 CTA: 항목 추가(등록 화면)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // push: 현재 화면 위로 "에디터"를 쌓는 동작
          context.push(AppRouter.itemNew);
        },
        child: const Icon(Icons.add),
      ),

      /// Material 3의 NavigationBar 사용
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => _onTap(context, index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: '대시보드',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: '캘린더',
          ),
          NavigationDestination(
            icon: Icon(Icons.view_list_outlined),
            selectedIcon: Icon(Icons.view_list),
            label: '리스트',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: '설정',
          ),
        ],
      ),
    );
  }
}
