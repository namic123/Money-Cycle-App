/// converters.dart
/// ------------------------------------------------------------
/// Drift에서 "DB에는 단순 타입(TEXT/INT)으로 저장"하고,
/// 앱 코드에서는 "의미 있는 타입(Enum, List<int>)"으로 다루기 위한 변환기 모음.
///
/// 포인트:
/// - Enum은 EnumNameConverter(드리프트 제공)를 쓰면 안정적으로 TEXT에 저장 가능
/// - List<int> 같은 구조는 JSON(TEXT)로 저장하면 MVP에서 유연하게 확장 가능

import 'dart:convert';
import 'package:drift/drift.dart';

/// List<int> <-> JSON String 변환기
/// 예: [7, 1, 0] <-> "[7,1,0]"
class IntListJsonConverter extends TypeConverter<List<int>, String> {
  const IntListJsonConverter();

  @override
  List<int> fromSql(String fromDb) {
    final decoded = jsonDecode(fromDb);
    if (decoded is List) {
      return decoded.map((e) => (e as num).toInt()).toList(growable: false);
    }
    return const <int>[];
  }

  @override
  String toSql(List<int> value) => jsonEncode(value);
}
