// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/router.dart';
import 'app/theme/theme_controller.dart';
import 'core/db/app_database.dart';
import 'core/prefs/prefs_service.dart';
import 'features/attendance/data/attendance_repository.dart';
import 'features/backup/data/backup_service.dart';
import 'features/groups/data/group_repository.dart';
import 'features/members/data/member_repository.dart';
import 'features/workspace/data/workspace_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final themeController = ThemeController(prefs);
  final prefsService = PrefsService(prefs);

  // One DB instance for the whole app.
  final database = AppDatabase();

  // Repositories (stateless, take DB in constructor).
  final workspaceRepo = WorkspaceRepository(database);
  final groupRepo = GroupRepository(database);
  final memberRepo = MemberRepository(database);
  final attendanceRepo = AttendanceRepository(database);
  final backupService = BackupService(database);

  final router = createRouter();

  runApp(
    MultiProvider(
      providers: [
        // ── Infra ─────────────────────────────────────────
        Provider<AppDatabase>.value(value: database),
        Provider<PrefsService>.value(value: prefsService),
        ChangeNotifierProvider<ThemeController>.value(value: themeController),

        // ── Repositories ──────────────────────────────────
        Provider<WorkspaceRepository>.value(value: workspaceRepo),
        Provider<GroupRepository>.value(value: groupRepo),
        Provider<MemberRepository>.value(value: memberRepo),
        Provider<AttendanceRepository>.value(value: attendanceRepo),
        Provider<BackupService>.value(value: backupService),
      ],
      child: AllAttendanceApp(router: router),
    ),
  );
}
