/// calendar_page.dart
/// ------------------------------------------------------------
/// 캘린더 화면(월간 캘린더 + 날짜 상세 리스트).
///
/// 현재 단계(스켈레톤):
/// - 실제 캘린더 위젯은 아직 구현하지 않고, 화면 라우팅/빌드만 검증합니다.
///
/// 주의(중요):
/// - AppBar는 const 생성자가 아니기 때문에
///   `const Scaffold(...)` 안에서 AppBar를 넣으면 컴파일 에러가 발생합니다.
/// - 따라서 Scaffold 자체는 const를 제거하고,
///   내부에서 const 가능한 위젯(Text 등)만 const로 유지합니다.
import 'package:flutter/material.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar는 non-const 생성자이므로 Scaffold를 const로 만들 수 없습니다.
      appBar: AppBar(
        title: const Text('Calendar'),
      ),

      // body 내부의 Text는 const 가능 -> const 유지(성능/불변성 측면에서 유리)
      body: const Center(
        child: Text('캘린더 UI는 다음 단계에서 구현'),
      ),
    );
  }
}
