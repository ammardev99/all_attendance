// lib/core/db/converters/meta_json_converter.dart
import 'dart:convert';

import 'package:drift/drift.dart';

/// Converts between SQL TEXT (JSON string) and Dart Map String, dynamic.
/// Falls back to {} on any parse error so the app never crashes on bad data.
class MetaJsonConverter extends TypeConverter<Map<String, dynamic>, String> {
  const MetaJsonConverter();

  @override
  Map<String, dynamic> fromSql(String fromDb) {
    if (fromDb.isEmpty) return {};
    try {
      final decoded = jsonDecode(fromDb);
      if (decoded is Map<String, dynamic>) return decoded;
      return {};
    } catch (_) {
      return {};
    }
  }

  @override
  String toSql(Map<String, dynamic> value) {
    try {
      return jsonEncode(value);
    } catch (_) {
      return '{}';
    }
  }
}
