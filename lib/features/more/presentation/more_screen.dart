// lib/features/more/presentation/more_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../shared/settings_widgets.dart';
import '../../workspace/data/workspace_repository.dart';

/// Directory hub for Company, Reports, Appearance, Data, and quick tab jumps.
class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  Workspace? _workspace;
  bool _loadedOnce = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loadedOnce) {
      _loadedOnce = true;
      _loadWorkspace();
    }
  }

  Future<void> _loadWorkspace() async {
    final ws = await context.read<WorkspaceRepository>().getCurrent();
    if (!mounted) return;
    setState(() => _workspace = ws);
  }

  @override
  Widget build(BuildContext context) {
    final category = WorkspaceCategories.byKey(_workspace?.category ?? 'other');
    final companyTitle = _workspace?.name.trim().isNotEmpty == true
        ? _workspace!.name
        : 'Company';

    return Scaffold(
      appBar: AppBar(title:  Text(companyTitle )),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
        children: [
          SettingsSection(
            title: 'Company & Insights',
            children: [
              SettingsTile(
                icon: category.icon,
                title: 'Company',
                subtitle: '$companyTitle · ${category.label}',
                showDivider: true,
                onTap: () => context.push(AppRoutes.workspaceSetup),
              ),
              SettingsTile(
                icon: Icons.bar_chart_rounded,
                title: 'Reports',
                subtitle: 'Monthly member attendance summary',
                onTap: () => context.push(AppRoutes.reportMember),
              ),
            ],
          ),
          const SizedBox(height: 20),

          SettingsSection(
            title: 'Personalization & Data',
            children: [
              SettingsTile(
                icon: Icons.palette_outlined,
                title: 'Appearance',
                subtitle: 'Theme mode, accent color, language',
                showDivider: true,
                onTap: () => context.push(AppRoutes.appearance),
              ),
              SettingsTile(
                icon: Icons.tune_rounded,
                title: 'Backup & Restore',
                subtitle: 'JSON export, import, reset',
                onTap: () => context.push(AppRoutes.settings),
              ),
            ],
          ),
          const SizedBox(height: 20),

          SettingsSection(
            title: 'All Tabs',
            children: [
              SettingsTile(
                icon: Icons.home_rounded,
                title: 'Home',
                subtitle: 'Today P/A/L/H overview',
                showDivider: true,
                onTap: () => context.go(AppRoutes.dashboard),
              ),
              SettingsTile(
                icon: Icons.groups_rounded,
                title: 'Groups',
                subtitle: 'Classes, teams, and members',
                showDivider: true,
                onTap: () => context.go(AppRoutes.groups),
              ),
              SettingsTile(
                icon: Icons.calendar_month_rounded,
                title: 'Calendar',
                subtitle: 'Monthly attendance dots',
                onTap: () => context.go(AppRoutes.calendar),
              ),
            ],
          ),
          const SizedBox(height: 20),

          SettingsSection(
            title: 'About',
            children: [
              SettingsTile(
                icon: Icons.info_outline_rounded,
                title: AppInfo.name,
                subtitle: 'v1.0.0 · Offline-first tracker',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
