// lib/features/groups/presentation/group_form_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../data/group_repository.dart';

/// Create or edit a group. Pass [existing] for edit mode, or leave null
/// for create mode (workspaceId is then read from prefs).
class GroupFormScreen extends StatefulWidget {
  final Group? existing;

  const GroupFormScreen({super.key, this.existing});

  @override
  State<GroupFormScreen> createState() => _GroupFormScreenState();
}

class _GroupFormScreenState extends State<GroupFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;

  String _preset = 'group';
  bool _loading = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.name ?? '');
    _preset = widget.existing?.labelPreset ?? 'group';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final repo = context.read<GroupRepository>();

    try {
      if (_isEdit) {
        await repo.update(
          id: widget.existing!.id,
          name: _nameCtrl.text.trim(),
          labelPreset: _preset,
        );
      } else {
        final workspaceId = context.read<PrefsService>().workspaceId;
        if (workspaceId == null) {
          throw StateError('No workspace. Please restart the app.');
        }
        await repo.create(
          workspaceId: workspaceId,
          name: _nameCtrl.text.trim(),
          labelPreset: _preset,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to save group: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit group' : 'New group')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Name', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.words,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'e.g. Morning Shift, Grade 10, Kitchen Staff',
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
              'Type of group',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: GroupLabelPresets.values.map((preset) {
                final selected = _preset == preset.key;
                return ChoiceChip(
                  label: Text(preset.label),
                  selected: selected,
                  onSelected: (_) => setState(() => _preset = preset.key),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),

            AppButton(
              label: _isEdit ? 'Save changes' : 'Create group',
              icon: Icons.check_rounded,
              isLoading: _loading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
