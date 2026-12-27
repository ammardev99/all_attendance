// lib/app/router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/db/app_database.dart';
import '../features/attendance/presentation/attendance_marking_screen.dart';
import '../features/attendance/presentation/calendar_view_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/groups/presentation/group_detail_screen.dart';
import '../features/groups/presentation/group_form_screen.dart';
import '../features/groups/presentation/groups_list_screen.dart';
import '../features/members/presentation/member_form_screen.dart';
import '../features/more/presentation/more_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/onboarding/presentation/splash_screen.dart';
import '../features/reports/presentation/member_monthly_summary_screen.dart';
import '../features/settings/presentation/appearance_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/shell/main_shell.dart';
import '../features/workspace/presentation/workspace_setup_screen.dart';

/// Top-level notifier so MainShell can trigger a Dashboard refresh on tab switches.
final ValueNotifier<int> dashboardRefreshNotifier = ValueNotifier<int>(0);

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const workspaceSetup = '/workspace-setup';

  // ── Shell tabs (bottom nav visible) ──────────────────────
  static const dashboard = '/dashboard'; // Home tab
  static const groups = '/groups'; // Groups tab
  static const calendar = '/calendar'; // Calendar tab
  static const more = '/more'; // More tab

  // ── Full-screen routes (no bottom nav) ───────────────────
  static const groupNew = '/groups/new';
  static const groupEdit = '/groups/edit';
  static const groupDetail = '/groups/detail';
  static const memberNew = '/members/new';
  static const memberEdit = '/members/edit';
  static const attendance = '/attendance';
  static const reportMember = '/report/member';
  static const settings = '/settings';
  static const appearance = '/appearance';
}

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      // ── Pre-shell (auth / onboarding / setup) ────────────
      GoRoute(path: AppRoutes.splash, builder: (_, __) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.workspaceSetup,
        builder: (_, __) => const WorkspaceSetupScreen(),
      ),

      GoRoute(
        path: AppRoutes.appearance,
        builder: (_, __) => const AppearanceScreen(),
      ),

      // ── Shell: 4 tabs + center FAB ───────────────────────
      StatefulShellRoute.indexedStack(
        builder: (_, __, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (_, __) =>
                    DashboardScreen(refreshTrigger: dashboardRefreshNotifier),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.groups,
                builder: (_, __) => const GroupsListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.calendar,
                builder: (_, __) => const CalendarViewScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                builder: (_, __) => const MoreScreen(),
              ),
            ],
          ),
        ],
      ),

      // ── Full-screen push routes (no bottom nav) ──────────
      GoRoute(
        path: AppRoutes.groupNew,
        builder: (_, __) => const GroupFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.groupEdit,
        builder: (_, state) {
          final g = state.extra as Group?;
          if (g == null) return const _ErrorScreen(msg: 'Group missing');
          return GroupFormScreen(existing: g);
        },
      ),
      GoRoute(
        path: AppRoutes.groupDetail,
        builder: (_, state) {
          final g = state.extra as Group?;
          if (g == null) return const _ErrorScreen(msg: 'Group missing');
          return GroupDetailScreen(group: g);
        },
      ),
      GoRoute(
        path: AppRoutes.memberNew,
        builder: (_, state) {
          final g = state.extra as Group?;
          if (g == null) return const _ErrorScreen(msg: 'Group missing');
          return MemberFormScreen(group: g);
        },
      ),
      GoRoute(
        path: AppRoutes.memberEdit,
        builder: (_, state) {
          final m = state.extra as Member?;
          if (m == null) return const _ErrorScreen(msg: 'Member missing');
          return MemberFormScreen(existing: m);
        },
      ),
      GoRoute(
        path: AppRoutes.attendance,
        builder: (_, state) {
          final g = state.extra as Group?;
          if (g == null) return const _ErrorScreen(msg: 'Group missing');
          return AttendanceMarkingScreen(group: g);
        },
      ),
      GoRoute(
        path: AppRoutes.reportMember,
        builder: (_, state) {
          final m = state.extra as Member?;
          return MemberMonthlySummaryScreen(member: m);
        },
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, __) => const SettingsScreen(),
      ),
    ],
  );
}

class _ErrorScreen extends StatelessWidget {
  final String msg;
  const _ErrorScreen({required this.msg});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 56,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                msg,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Go back and try again.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
