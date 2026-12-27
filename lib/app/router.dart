// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/onboarding/presentation/splash_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const workspaceSetup = '/workspace-setup';
  static const dashboard = '/dashboard';
  static const groups = '/groups';
  static const groupNew = '/groups/new';
  static const members = '/members';
  static const memberNew = '/members/new';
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
      // ── Live in this batch ────────────────────────────────
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),

      // ── Placeholders (replaced in later batches) ─────────
      GoRoute(
        path: AppRoutes.workspaceSetup,
        builder: (_, __) => const _Placeholder(title: 'Workspace Setup'),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, __) => const _Placeholder(title: 'Dashboard'),
      ),
      GoRoute(
        path: AppRoutes.groups,
        builder: (_, __) => const _Placeholder(title: 'Groups'),
      ),
      GoRoute(
        path: AppRoutes.groupNew,
        builder: (_, __) => const _Placeholder(title: 'New Group'),
      ),
      GoRoute(
        path: AppRoutes.members,
        builder: (_, __) => const _Placeholder(title: 'Members'),
      ),
      GoRoute(
        path: AppRoutes.memberNew,
        builder: (_, __) => const _Placeholder(title: 'New Member'),
      ),
      GoRoute(
        path: AppRoutes.attendance,
        builder: (_, __) => const _Placeholder(title: 'Mark Attendance'),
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
  const _Placeholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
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