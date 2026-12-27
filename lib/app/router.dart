// ignore_for_file: unnecessary_underscores

// lib/app/router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/db/app_database.dart';
import '../features/groups/presentation/group_detail_screen.dart';
import '../features/groups/presentation/group_form_screen.dart';
import '../features/groups/presentation/groups_list_screen.dart';
import '../features/members/presentation/member_form_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/onboarding/presentation/splash_screen.dart';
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
  static const members = '/members'; // reserved for V2
  static const memberNew = '/members/new';
  static const memberEdit = '/members/edit';
  static const attendance = '/attendance';
  static const calendar = '/calendar';
  static const reportMember = '/report/member';
  static const settings = '/settings';

  // V2 reserved:
  // static const reports = '/reports';
  // static const timeTracking = '/time-tracking';
  // static const reminders = '/reminders';
  // static const localAdmins = '/local-admins';
}

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      // ── Live ───────────────────────────────────────────────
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
          if (group == null) return const _Placeholder(title: 'Edit Group');
          return GroupFormScreen(existing: group);
        },
      ),
      GoRoute(
        path: AppRoutes.groupDetail,
        builder: (_, state) {
          final group = state.extra as Group?;
          if (group == null) return const _Placeholder(title: 'Group');
          return GroupDetailScreen(group: group);
        },
      ),
      GoRoute(
        path: AppRoutes.memberNew,
        builder: (_, state) {
          final group = state.extra as Group?;
          if (group == null) return const _Placeholder(title: 'Add Member');
          return MemberFormScreen(group: group);
        },
      ),
      GoRoute(
        path: AppRoutes.memberEdit,
        builder: (_, state) {
          final member = state.extra as Member?;
          if (member == null) return const _Placeholder(title: 'Edit Member');
          return MemberFormScreen(existing: member);
        },
      ),

      // ── Placeholders (next batch) ─────────────────────────
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, __) => const _Placeholder(title: 'Dashboard'),
      ),
      GoRoute(
        path: AppRoutes.attendance,
        builder: (_, state) {
          final group = state.extra as Group?;
          return _Placeholder(title: 'Mark Attendance', subtitle: group?.name);
        },
      ),
      GoRoute(
        path: AppRoutes.calendar,
        builder: (_, __) => const _Placeholder(title: 'Calendar'),
      ),
      GoRoute(
        path: AppRoutes.reportMember,
        builder: (_, __) => const _Placeholder(title: 'Member Report'),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, __) => const _Placeholder(title: 'Settings'),
      ),
    ],
  );
}

class _Placeholder extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _Placeholder({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium),
            ],
            const SizedBox(height: 8),
            Text(
              'V1 placeholder — to be replaced',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
