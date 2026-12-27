// lib/features/workspace/presentation/workspace_setup_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../../backup/data/backup_service.dart';
import '../data/workspace_repository.dart';

/// First-run setup and workspace editor.
/// - Existing workspace: updates in place, or deletes/wipes via red button.
/// - No workspace: creates a new workspace and routes to dashboard.
class WorkspaceSetupScreen extends StatefulWidget {
  const WorkspaceSetupScreen({super.key, this.isEditing = false});

  final bool isEditing;

  @override
  State<WorkspaceSetupScreen> createState() => _WorkspaceSetupScreenState();
}

class _WorkspaceSetupScreenState extends State<WorkspaceSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _adminCtrl = TextEditingController(text: 'Admin');

  Workspace? _existing;
  String _category = 'other';
  bool _initialized = false;
  bool _loading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _loadExisting();
  }

  Future<void> _loadExisting() async {
    final repo = context.read<WorkspaceRepository>();
    final existing = await repo.getCurrent();
    if (!mounted || existing == null) return;

    setState(() {
      _existing = existing;
      _nameCtrl.text = existing.name;
      _category = existing.category;
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _adminCtrl.dispose();
    super.dispose();
  }

  Future<void> _deleteAndResetDb() async {
    final current = _existing;
    if (current == null) return;

    final scheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete workspace & clear DB?'),
        content: Text(
          'This will permanently delete "${current.name}" along with all '
          'groups, members, and attendance records so you can create a new one.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final repo = context.read<WorkspaceRepository>();
    final backup = context.read<BackupService>();
    final prefs = context.read<PrefsService>();

    setState(() => _loading = true);
    try {
      await repo.deleteWorkspace(current.id);
      await backup.wipeAll();
      await prefs.clearAll();

      if (!mounted) return;
      setState(() {
        _existing = null;
        _nameCtrl.clear();
        _adminCtrl.text = 'Admin';
        _category = 'other';
        _loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Database cleared. Create a new workspace.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Delete failed: $e')));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final repo = context.read<WorkspaceRepository>();
    final prefs = context.read<PrefsService>();

    final name = _nameCtrl.text.trim();
    final adminName = _adminCtrl.text.trim().isEmpty
        ? 'Admin'
        : _adminCtrl.text.trim();

    try {
      Workspace workspace;
      if (_existing != null) {
        await repo.updateWorkspace(
          id: _existing!.id,
          name: name,
          category: _category,
        );
        workspace = (await repo.getCurrent()) ?? _existing!;
      } else {
        workspace = await repo.createWorkspace(
          name: name,
          category: _category,
          adminName: adminName,
        );
      }

      await prefs.setWorkspaceId(workspace.id);

      if (!mounted) return;
      if (widget.isEditing && Navigator.canPop(context)) {
        Navigator.pop(context, true);
      } else {
        context.go(AppRoutes.dashboard);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to save workspace: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isEditMode = _existing != null;

    return Scaffold(
      appBar: widget.isEditing
          ? AppBar(title: const Text('Company Settings'))
          : null,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.workspaces_rounded,
                  size: 40,
                  color: scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                isEditMode ? 'Update workspace' : 'Set up your workspace',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                isEditMode
                    ? 'Edit your company name or category, or delete to clear '
                          'the database and start fresh.'
                    : 'Tell us a bit about your organization. You can change '
                          'this later in Settings.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
              ),
              const SizedBox(height: 28),

              Text(
                'Workspace name',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                autofocus: !isEditMode,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  hintText: 'e.g. Green Valley Academy, My Kitchen',
                ),
                validator: (v) {
                  final t = (v ?? '').trim();
                  if (t.isEmpty) return 'Please enter a name';
                  if (t.length > 100) return 'Name too long';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              Text(
                'What best describes it?',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: WorkspaceCategories.values.map((cat) {
                  final selected = _category == cat.key;
                  return FilterChip(
                    avatar: Icon(
                      cat.icon,
                      size: 18,
                      color: selected
                          ? scheme.onPrimaryContainer
                          : scheme.onSurfaceVariant,
                    ),
                    label: Text(cat.label),
                    selected: selected,
                    onSelected: (_) => setState(() => _category = cat.key),
                  );
                }).toList(),
              ),

              if (!isEditMode) ...[
                const SizedBox(height: 24),
                Text(
                  'Your name (admin)',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _adminCtrl,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(hintText: 'Admin'),
                  onFieldSubmitted: (_) => _submit(),
                ),
              ],

              const SizedBox(height: 36),

              Row(
                children: [
                  if (isEditMode) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 60,
                      child: IconButton(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                          backgroundColor: scheme.error,
                          foregroundColor: scheme.onError,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        onPressed: _loading ? null : _deleteAndResetDb,
                        icon: const Icon(Icons.delete_forever_rounded),
                      ),
                    ),
                  ],
                  const SizedBox(width: 15),
                  Expanded(
                    child: AppButton(
                      label: isEditMode ? 'Save changes' : 'Create workspace',
                      icon: Icons.check_rounded,
                      isLoading: _loading,
                      onPressed: _submit,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
