// lib/core/db/tables/time_logs_table.dart
// V2 table — defined in V1 schema so V2 needs no migration. No UI until V2.
import 'package:drift/drift.dart';

import 'attendance_table.dart';
import 'groups_table.dart';
import 'members_table.dart';
import 'syncable_columns.dart';

/// Check-In / Check-Out log. One per attendance record in practice.
/// Row data class: `TimeLog`.
class TimeLogs extends Table with SyncableColumns {
  TextColumn get attendanceId => text().references(Attendances, #id)();
  TextColumn get memberId => text().references(Members, #id)();
  TextColumn get groupId => text().references(Groups, #id)();
  TextColumn get workDate => text()(); // yyyy-mm-dd
  IntColumn get checkIn => integer().nullable()(); // epoch ms
  IntColumn get checkOut => integer().nullable()(); // epoch ms
  IntColumn get totalMinutes => integer().withDefault(const Constant(0))();
}