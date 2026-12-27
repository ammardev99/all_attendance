// lib/core/db/tables/audit_logs_table.dart
// V2 table — defined in V1 schema so V2 needs no migration. No UI until V2.
import 'package:drift/drift.dart';

import 'syncable_columns.dart';

/// Local audit trail of edits (attendance, member, group, etc.).
/// Row data class: `AuditLog`.
class AuditLogs extends Table with SyncableColumns {
  TextColumn get entity => text()(); // 'attendance' | 'member' | ...
  TextColumn get entityId => text()();
  TextColumn get action => text()(); // create | update | delete
  TextColumn get oldJson => text().nullable()();
  TextColumn get newJson => text().nullable()();
  TextColumn get changedBy => text().nullable()(); // AdminProfile.id
  IntColumn get changedAt => integer()();
}