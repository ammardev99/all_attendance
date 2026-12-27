// lib/core/db/tables/groups_table.dart
import 'package:drift/drift.dart';

import 'syncable_columns.dart';
import 'workspace_table.dart';

/// A Group = cohort / class / shift / team / room.
/// Row data class: `Group`.
class Groups extends Table with SyncableColumns {
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get labelPreset =>
      text().withDefault(const Constant('group'))(); // class|shift|team|group
  TextColumn get memberIdPrefix => text()(); // e.g. GRP1
  TextColumn get status =>
      text().withDefault(const Constant('active'))(); // active|archived
  IntColumn get archivedAt => integer().nullable()();
}