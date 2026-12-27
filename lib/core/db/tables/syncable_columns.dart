// lib/core/db/tables/syncable_columns.dart
import 'package:drift/drift.dart';

import '../converters/meta_json_converter.dart';

/// Common columns on every syncable table:
/// - [id]        UUID v4, primary key
/// - [createdAt] epoch ms
/// - [updatedAt] epoch ms
/// - [deletedAt] epoch ms (null = live; non-null = soft-deleted tombstone)
/// - [syncState] 'local' | 'dirty' | 'synced' | 'deleted'
/// - [metaJson]  Map String, dynamic for runtime key-values (no migrations needed)
///
/// Also declares `id` as primary key for all tables using this mixin.
mixin SyncableColumns on Table {
  TextColumn get id => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  IntColumn get deletedAt => integer().nullable()();
  TextColumn get syncState =>
      text().withDefault(const Constant('local'))();
  TextColumn get metaJson => text()
      .map(const MetaJsonConverter())
      .withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}