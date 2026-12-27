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

  static const List<Color> _presetColors = [
    Color(0xFF6464FF), // Indigo (default)
    Color(0xFF00897B), // Teal
    Color(0xFF2E7D32), // Green
    Color(0xFFEF6C00), // Orange
    Color(0xFF8E24AA), // Purple
    Color(0xFFD32F2F), // Red
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadWorkspace();
  }

  Future<void> _loadWorkspace() async {
    final ws = await context.read<WorkspaceRepository>().getCurrent();
    if (!mounted) return;
    setState(() => _workspace = ws);
  }

  Future<void> _exportBackup() async {
    setState(() => _busy = true);
    try {
      final json = await context.read<BackupService>().exportToJson();
      final dir = await getTemporaryDirectory();
      final ts = DateTime.now().millisecondsSinceEpoch;
      final file = File('${dir.path}/all_attendance_backup_$ts.json');
      await file.writeAsString(json);

      await Share.shareXFiles([
        XFile(file.path, mimeType: 'application/json'),
      ], subject: 'All Attendance Backup');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Export failed: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importBackup() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null) return;
    final path = result.files.first.path;
    if (path == null) return;

    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Replace all data?'),
        content: const Text(
          'Importing will delete ALL current data and replace it with the '
          'backup file. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Import'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busy = true);
    try {
      final content = await File(path).readAsString();
      // ignore: use_build_context_synchronously
      await context.read<BackupService>().importFromJson(content);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Backup imported successfully.')),
      );
      await _loadWorkspace();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Import failed: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resetApp() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset app?'),
        content: const Text(
          'This will permanently delete your workspace, groups, members, '
          'and attendance records. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busy = true);
    try {
      // ignore: use_build_context_synchronously
      await context.read<BackupService>().wipeAll();
      if (!mounted) return;
      await context.read<PrefsService>().clearAll();
      if (!mounted) return;
      await context.read<ThemeController>().resetTheme();
      if (!mounted) return;
      context.go(AppRoutes.splash);
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Reset failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeController>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: _busy
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              children: [
                _sectionLabel('Workspace'),
                _workspaceCard(scheme),
                const SizedBox(height: 24),

                _sectionLabel('Appearance'),
                _themeModeCard(themeCtrl, scheme),
                const SizedBox(height: 12),
                _themeColorCard(themeCtrl, scheme),
                const SizedBox(height: 24),

                _sectionLabel('Language'),
                _languageCard(scheme),
                const SizedBox(height: 24),

                _sectionLabel('Data'),
                _dataCard(scheme),
                const SizedBox(height: 24),

                _sectionLabel('About'),
                _aboutCard(scheme),
              ],
            ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _workspaceCard(ColorScheme scheme) {
    final ws = _workspace;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                WorkspaceCategories.byKey(ws?.category ?? 'other').icon,
                color: scheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ws?.name ?? '—',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    WorkspaceCategories.byKey(ws?.category ?? 'other').label,
                    style: TextStyle(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _themeModeCard(ThemeController ctrl, ColorScheme scheme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Theme mode',
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(
                  value: ThemeMode.system,
                  icon: Icon(Icons.brightness_auto_rounded),
                  label: Text('Auto'),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  icon: Icon(Icons.light_mode_rounded),
                  label: Text('Light'),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  icon: Icon(Icons.dark_mode_rounded),
                  label: Text('Dark'),
                ),
              ],
              selected: {ctrl.themeMode},
              onSelectionChanged: (s) {
                if (s.isNotEmpty) ctrl.setThemeMode(s.first);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _themeColorCard(ThemeController ctrl, ColorScheme scheme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Accent color',
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _presetColors.map((c) {
                final selected = c.toARGB32() == ctrl.seedColor.toARGB32();
                return GestureDetector(
                  onTap: () => ctrl.setSeedColor(c),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: c,
                      shape: BoxShape.circle,
                      border: selected
                          ? Border.all(color: scheme.onSurface, width: 3)
                          : null,
                    ),
                    child: selected
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 22,
                          )
                        : null,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _languageCard(ColorScheme scheme) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.language_rounded),
        title: const Text('Language'),
        subtitle: Text(
          'English · More languages coming in V2',
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Multi-language support arrives in V2.'),
            ),
          );
        },
      ),
    );
  }

  Widget _dataCard(ColorScheme scheme) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.upload_file_rounded),
            title: const Text('Export backup'),
            subtitle: Text(
              'Share as JSON file',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            onTap: _busy ? null : _exportBackup,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.download_rounded),
            title: const Text('Import backup'),
            subtitle: Text(
              'Restore from a JSON backup',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            onTap: _busy ? null : _importBackup,
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(Icons.delete_forever_rounded, color: scheme.error),
            title: Text('Reset app', style: TextStyle(color: scheme.error)),
            subtitle: Text(
              'Delete all data and start over',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            onTap: _busy ? null : _resetApp,
          ),
        ],
      ),
    );
  }

  Widget _aboutCard(ColorScheme scheme) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.info_outline_rounded),
        title: Text(AppInfo.name),
        subtitle: Text(
          'v1.0.0 · Offline-first',
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
      ),
    );
  }
}
