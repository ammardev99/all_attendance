// lib/core/db/tables/holidays_table.dart
// V2 table — defined in V1 schema so V2 needs no migration. No UI until V2.
import 'package:drift/drift.dart';

import 'syncable_columns.dart';
import 'workspace_table.dart';

/// Official holidays / weekends. Dates here don't count as absences.
/// Row data class: `Holiday`.
class Holidays extends Table with SyncableColumns {
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get date => text()(); // yyyy-mm-dd
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get type =>
      text().withDefault(const Constant('holiday'))(); // holiday|weekend|custom

  @override
  List<Set<Column>> get uniqueKeys => [
        {workspaceId, date},
      ];
}