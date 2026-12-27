// lib/core/db/tables/attendance_table.dart
import 'package:drift/drift.dart';

import 'groups_table.dart';
import 'members_table.dart';
import 'syncable_columns.dart';
import 'workspace_table.dart';

/// One attendance record per (group, member, date).
/// Row data class: `Attendance`.
class Attendances extends Table with SyncableColumns {
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get groupId => text().references(Groups, #id)();
  TextColumn get memberId => text().references(Members, #id)();
  TextColumn get attendanceDate => text()(); // yyyy-mm-dd
  TextColumn get status => text()(); // P | A | L | H
  TextColumn get note => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {groupId, memberId, attendanceDate},
      ];
}