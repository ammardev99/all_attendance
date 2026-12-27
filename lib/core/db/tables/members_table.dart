// lib/core/db/tables/members_table.dart
import 'package:drift/drift.dart';

import '../converters/tags_json_converter.dart';
import 'groups_table.dart';
import 'syncable_columns.dart';
import 'workspace_table.dart';

/// A Member belongs to exactly one Group.
/// Row data class: `Member`.
/// V2 columns (gender → workPattern) are already present so V2 needs no migration.
class Members extends Table with SyncableColumns {
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get groupId => text().references(Groups, #id)();
  TextColumn get memberCode => text()(); // e.g. GRP1-001
  TextColumn get fullName => text().withLength(min: 1, max: 120)();
  TextColumn get phone => text().nullable()();
  TextColumn get tagsJson =>
      text().map(const TagsJsonConverter()).withDefault(const Constant('[]'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  // ── V2-ready (all nullable, unused in V1) ──────────────────
  TextColumn get gender => text().nullable()(); // male|female|other
  TextColumn get dob => text().nullable()(); // yyyy-mm-dd
  TextColumn get address => text().nullable()();
  TextColumn get emergencyContact => text().nullable()();
  TextColumn get bloodGroup => text().nullable()();
  IntColumn get payRate => integer().nullable()(); // minor units (cents/paise)
  TextColumn get workPattern =>
      text().nullable()(); // morning|evening|flexible|custom
}