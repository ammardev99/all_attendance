// lib/features/shell/main_shell.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../app/router.dart';
import '../../core/db/app_database.dart';
import '../../core/prefs/prefs_service.dart';
import '../groups/data/group_repository.dart';

/// Root shell for the 4 bottom-nav tabs + center docked Attendance FAB.
/// Uses StatefulNavigationShell so each tab keeps its own navigation stack
/// and scroll state across switches.
class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  void _selectBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
    if (index == 0) {
      dashboardRefreshNotifier.value++;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        height: 68,
        padding: EdgeInsets.zero,
        color: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        child: Row(
          children: [
            _NavItem(
              icon: Icons.home_rounded,
              label: 'Home',
              selected: navigationShell.currentIndex == 0,
              onTap: () => _selectBranch(0),
            ),
            _NavItem(
              icon: Icons.groups_rounded,
              label: 'Groups',
              selected: navigationShell.currentIndex == 1,
              onTap: () => _selectBranch(1),
            ),
            const SizedBox(width: 72), // reserve space for the FAB notch
            _NavItem(
              icon: Icons.calendar_month_rounded,
              label: 'Calendar',
              selected: navigationShell.currentIndex == 2,
              onTap: () => _selectBranch(2),
            ),
            _NavItem(
              icon: Icons.more_horiz_rounded,
              label: 'More',
              selected: navigationShell.currentIndex == 3,
              onTap: () => _selectBranch(3),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: const _AttendanceFab(),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = selected ? scheme.primary : scheme.onSurfaceVariant;

    return Expanded(
      child: InkResponse(
        onTap: onTap,
        radius: 40,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24, color: fg),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AttendanceFab extends StatelessWidget {
  const _AttendanceFab();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FloatingActionButton(
      onPressed: () => _openPicker(context),
      shape: const CircleBorder(),
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 4,
      child: const Icon(Icons.fact_check_rounded, size: 28),
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final workspaceId = context.read<PrefsService>().workspaceId;
    if (workspaceId == null) return;

    final groups = await context.read<GroupRepository>().listActive(
      workspaceId,
    );

    if (!context.mounted) return;

    if (groups.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Create a group first.')));
      context.go(AppRoutes.groups);
      return;
    }

    Group? picked;
    if (groups.length == 1) {
      // Single group: skip the picker, go straight to attendance.
      picked = groups.first;
    } else {
      picked = await showModalBottomSheet<Group>(
        context: context,
        showDragHandle: true,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Row(
                  children: [
                    Text(
                      'Mark attendance for',
                      style: Theme.of(ctx).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 8),
                  itemCount: groups.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, indent: 16, endIndent: 16),
                  itemBuilder: (_, i) {
                    final g = groups[i];
                    final s = Theme.of(ctx).colorScheme;
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: s.primaryContainer,
                        child: Icon(
                          Icons.folder_rounded,
                          color: s.onPrimaryContainer,
                        ),
                      ),
                      title: Text(g.name),
                      subtitle: Text(g.memberIdPrefix),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.pop(ctx, g),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (picked == null) return;
    if (!context.mounted) return;
    await context.push(AppRoutes.attendance, extra: picked);
    // Refresh dashboard counts if the user was on Home before opening the FAB.
    // ignore: use_build_context_synchronously
    if (navigationShellCurrentIsDashboard(context)) {
      dashboardRefreshNotifier.value++;
    }
  }

  bool navigationShellCurrentIsDashboard(BuildContext context) {
    final shell = context.findAncestorWidgetOfExactType<MainShell>();
    return shell?.navigationShell.currentIndex == 0;
  }
}
