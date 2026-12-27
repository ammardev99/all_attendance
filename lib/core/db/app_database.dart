// lib/core/db/app_database.dart
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'converters/meta_json_converter.dart';
import 'converters/tags_json_converter.dart';
import 'tables/admin_profile_table.dart';
import 'tables/attendance_table.dart';
import 'tables/audit_logs_table.dart';
import 'tables/custom_statuses_table.dart';
import 'tables/groups_table.dart';
import 'tables/holidays_table.dart';
import 'tables/members_table.dart';
import 'tables/sync_queue_table.dart';
import 'tables/time_logs_table.dart';
import 'tables/workspace_table.dart';

part 'app_database.g.dart';

/// Single Drift database for the whole app.
/// V1, V2, and V3 tables are all registered so future versions only
/// add UI/repository code — no schema migration required for V2.
@DriftDatabase(
  tables: [
    Workspaces,
    AdminProfiles,
    Groups,
    Members,
    Attendances,
    TimeLogs,
    Holidays,
    CustomStatuses,
    AuditLogs,
    SyncQueues,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  @override
  int get schemaVersion => 1;

  /// Uses drift_flutter's default path handling (Android/iOS).
  /// File: all_attendance_db (SQLite).
  static QueryExecutor _open() {
    return driftDatabase(name: 'all_attendance_db');
  }
}
