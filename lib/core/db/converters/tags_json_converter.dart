// lib/core/db/converters/tags_json_converter.dart
import 'dart:convert';

import 'package:drift/drift.dart';

/// Converts between SQL TEXT (JSON string) and Dart List String .
/// Used by Members.tagsJson (e.g. ["Waiter", "Full-Time", "VIP"]).
class TagsJsonConverter extends TypeConverter<List<String>, String> {
  const TagsJsonConverter();

  @override
  List<String> fromSql(String fromDb) {
    if (fromDb.isEmpty) return const [];
    try {
      final decoded = jsonDecode(fromDb);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
      return const [];
    } catch (_) {
      return const [];
    }
  }

  @override
  String toSql(List<String> value) {
    try {
      return jsonEncode(value);
    } catch (_) {
      return '[]';
    }
  }
}