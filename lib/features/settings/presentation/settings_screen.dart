// lib/features/settings/presentation/settings_screen.dart
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/router.dart';
import '../../../app/theme/theme_controller.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../shared/settings_widgets.dart';
import '../../backup/data/backup_service.dart';
import '../../workspace/data/workspace_repository.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Workspace? _workspace;
  bool _busy = false;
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

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<bool> _confirmAction({
    required String title,
    required String body,
    required String confirmLabel,
    bool destructive = false,
  }) async {
    final scheme = Theme.of(context).colorScheme;
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: destructive
                ? FilledButton.styleFrom(
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                  )
                : null,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return res == true;
  }

  Future<void> _exportBackup() async {
    final backup = context.read<BackupService>();
    setState(() => _busy = true);
    try {
      final json = await backup.exportToJson();
      final dir = await getTemporaryDirectory();
      final ts = DateTime.now().millisecondsSinceEpoch;
      final file = File('${dir.path}/all_attendance_backup_$ts.json');
      await file.writeAsString(json);

      await Share.shareXFiles([
        XFile(file.path, mimeType: 'application/json'),
      ], subject: 'All Attendance Backup');
    } catch (e) {
      _showSnack('Export failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importBackup() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    final path = result?.files.first.path;
    if (path == null || !mounted) return;

    final confirmed = await _confirmAction(
      title: 'Replace all data?',
      body:
          'Importing will delete ALL current data and replace it with the '
          'backup file. This cannot be undone.',
      confirmLabel: 'Import',
    );
    if (!confirmed || !mounted) return;

    final backup = context.read<BackupService>();
    setState(() => _busy = true);
    try {
      final content = await File(path).readAsString();
      await backup.importFromJson(content);
      _showSnack('Backup imported successfully.');
      await _loadWorkspace();
    } catch (e) {
      _showSnack('Import failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resetApp() async {
    final confirmed = await _confirmAction(
      title: 'Reset app?',
      body:
          'This will permanently delete your workspace, groups, members, '
          'and attendance records. This cannot be undone.',
      confirmLabel: 'Reset',
      destructive: true,
    );
    if (!confirmed || !mounted) return;

    final backup = context.read<BackupService>();
    final prefs = context.read<PrefsService>();
    final themeCtrl = context.read<ThemeController>();
    final router = GoRouter.of(context);

    setState(() => _busy = true);
    try {
      await backup.wipeAll();
      await prefs.clearAll();
      await themeCtrl.resetTheme();
      router.go(AppRoutes.splash);
    } catch (e) {
      if (mounted) setState(() => _busy = false);
      _showSnack('Reset failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final category = WorkspaceCategories.byKey(_workspace?.category ?? 'other');

    return Scaffold(
      body: _busy
          ? const Center(child: CircularProgressIndicator())
          : CustomScrollView(
              slivers: [
                const SliverAppBar.large(title: Text('Settings')),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
                  sliver: SliverList.list(
                    children: [
                      SettingsSection(
                        title: 'Workspace',
                        children: [
                          SettingsTile(
                            icon: category.icon,
                            title: _workspace?.name ?? '—',
                            subtitle: category.label,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      SettingsSection(
                        title: 'Data',
                        children: [
                          SettingsTile(
                            icon: Icons.upload_file_rounded,
                            title: 'Export backup',
                            subtitle: 'Share as JSON file',
                            showDivider: true,
                            onTap: _busy ? null : _exportBackup,
                          ),
                          SettingsTile(
                            icon: Icons.download_rounded,
                            title: 'Import backup',
                            subtitle: 'Restore from a JSON backup',
                            showDivider: true,
                            onTap: _busy ? null : _importBackup,
                          ),
                          SettingsTile(
                            icon: Icons.delete_forever_rounded,
                            title: 'Reset app',
                            subtitle: 'Delete all data and start over',
                            destructive: true,
                            onTap: _busy ? null : _resetApp,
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
                            subtitle: 'v1.0.0 · Offline-first',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
