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
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/onboarding/presentation/splash_screen.dart';
import '../features/reports/presentation/member_monthly_summary_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/workspace/presentation/workspace_setup_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const workspaceSetup = '/workspace-setup';
  static const dashboard = '/dashboard';
  static const groups = '/groups';
  static const groupNew = '/groups/new';
  static const groupEdit = '/groups/edit';
  static const groupDetail = '/groups/detail';
  static const memberNew = '/members/new';
  static const memberEdit = '/members/edit';
  static const attendance = '/attendance';
  static const calendar = '/calendar';
  static const reportMember = '/report/member';
  static const settings = '/settings';

  // V2 reserved routes will be added here.
}

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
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
        path: AppRoutes.dashboard,
        builder: (_, __) => const DashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.groups,
        builder: (_, __) => const GroupsListScreen(),
      ),
      GoRoute(
        path: AppRoutes.groupNew,
        builder: (_, __) => const GroupFormScreen(),
      ),
      GoRoute(
        path: AppRoutes.groupEdit,
        builder: (_, state) {
          final group = state.extra as Group?;
          if (group == null) return const _ErrorScreen(msg: 'Group missing');
          return GroupFormScreen(existing: group);
        },
      ),
      GoRoute(
        path: AppRoutes.groupDetail,
        builder: (_, state) {
          final group = state.extra as Group?;
          if (group == null) return const _ErrorScreen(msg: 'Group missing');
          return GroupDetailScreen(group: group);
        },
      ),
      GoRoute(
        path: AppRoutes.memberNew,
        builder: (_, state) {
          final group = state.extra as Group?;
          if (group == null) return const _ErrorScreen(msg: 'Group missing');
          return MemberFormScreen(group: group);
        },
      ),
      GoRoute(
        path: AppRoutes.memberEdit,
        builder: (_, state) {
          final member = state.extra as Member?;
          if (member == null) return const _ErrorScreen(msg: 'Member missing');
          return MemberFormScreen(existing: member);
        },
      ),
      GoRoute(
        path: AppRoutes.attendance,
        builder: (_, state) {
          final group = state.extra as Group?;
          if (group == null) return const _ErrorScreen(msg: 'Group missing');
          return AttendanceMarkingScreen(group: group);
        },
      ),
      GoRoute(
        path: AppRoutes.calendar,
        builder: (_, __) => const CalendarViewScreen(),
      ),
      GoRoute(
        path: AppRoutes.reportMember,
        builder: (_, state) {
          final member = state.extra as Member?;
          return MemberMonthlySummaryScreen(member: member);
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
