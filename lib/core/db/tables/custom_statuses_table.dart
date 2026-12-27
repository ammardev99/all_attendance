// lib/core/db/tables/custom_statuses_table.dart
// V2 table — defined in V1 schema so V2 needs no migration. No UI until V2.
import 'package:drift/drift.dart';

import 'syncable_columns.dart';
import 'workspace_table.dart';

/// Custom statuses (LATE, WFH, OT, etc.). Default P/A/L/H stay built-in.
/// Row data class: `CustomStatus`.
class CustomStatuses extends Table with SyncableColumns {
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get code => text().withLength(min: 1, max: 6)(); // e.g. LATE
  TextColumn get label => text().withLength(min: 1, max: 40)();
  IntColumn get color => integer().withDefault(const Constant(0xFF6464FF))();
  BoolColumn get countsAsPresent => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {workspaceId, code},
      ];
}