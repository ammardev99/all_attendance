// lib/features/workspace/presentation/workspace_setup_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../data/workspace_repository.dart';

/// First-run setup: creates the workspace (organization) and owner admin.
/// Idempotent — if a workspace already exists, it is reused instead of
/// creating a duplicate. Saves `workspace_id` to prefs and routes to dashboard.
class WorkspaceSetupScreen extends StatefulWidget {
  const WorkspaceSetupScreen({super.key});

  @override
  State<WorkspaceSetupScreen> createState() => _WorkspaceSetupScreenState();
}

class _WorkspaceSetupScreenState extends State<WorkspaceSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _adminCtrl = TextEditingController(text: 'Admin');

  String _category = 'other';
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _adminCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final repo = context.read<WorkspaceRepository>();
    final prefs = context.read<PrefsService>();

    try {
      // Reuse existing workspace if present (idempotent).
      var workspace = await repo.getCurrent();
      workspace ??= await repo.createWorkspace(
        name: _nameCtrl.text.trim(),
        category: _category,
        adminName: _adminCtrl.text.trim().isEmpty
            ? 'Admin'
            : _adminCtrl.text.trim(),
      );

      await prefs.setWorkspaceId(workspace.id);

      if (!mounted) return;
      context.go(AppRoutes.dashboard);
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to create workspace: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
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
                'Set up your workspace',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Tell us a bit about your organization. You can change this '
                'later in Settings.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
              ),
              const SizedBox(height: 32),

              // Workspace name
              Text(
                'Workspace name',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                autofocus: true,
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

              // Category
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
              const SizedBox(height: 24),

              // Admin name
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
              const SizedBox(height: 40),

              AppButton(
                label: 'Create workspace',
                icon: Icons.check_rounded,
                isLoading: _loading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
