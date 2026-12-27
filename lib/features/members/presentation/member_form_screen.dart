// lib/features/members/presentation/member_form_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/db/app_database.dart';
import '../../../shared/widgets/app_button.dart';
import '../data/member_repository.dart';
import '../../groups/data/group_repository.dart';

/// Create or edit a member.
/// - Create mode: pass [group]. Member code is auto-generated from the group's prefix.
/// - Edit mode: pass [existing]. Member code is shown read-only.
class MemberFormScreen extends StatefulWidget {
  final Group? group;
  final Member? existing;

  const MemberFormScreen({super.key, this.group, this.existing});

  @override
  State<MemberFormScreen> createState() => _MemberFormScreenState();
}

class _MemberFormScreenState extends State<MemberFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _tagsCtrl;

  String? _nextCode;
  bool _loading = false;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.fullName ?? '');
    _phoneCtrl = TextEditingController(text: widget.existing?.phone ?? '');
    _tagsCtrl = TextEditingController(
      text: (widget.existing?.tagsJson ?? const []).join(', '),
    );

    if (_isEdit) {
      _nextCode = widget.existing!.memberCode;
    } else if (widget.group != null) {
      _loadNextCode();
    }
  }

  Future<void> _loadNextCode() async {
    setState(() => _loading = true);
    try {
      final repo = context.read<GroupRepository>();
      final code = await repo.getNextMemberCode(widget.group!.id);
      if (!mounted) return;
      setState(() {
        _nextCode = code;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not generate member code: $e')),
      );
    }
  }

  List<String> _parseTags(String raw) {
    return raw
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet()
        .toList();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_isEdit && (_nextCode == null || _nextCode!.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Member code not ready yet.')),
      );
      return;
    }

    setState(() => _saving = true);

    final repo = context.read<MemberRepository>();
    final tags = _parseTags(_tagsCtrl.text);
    final phone = _phoneCtrl.text.trim().isEmpty
        ? null
        : _phoneCtrl.text.trim();

    try {
      if (_isEdit) {
        await repo.update(
          id: widget.existing!.id,
          fullName: _nameCtrl.text.trim(),
          phone: phone,
          tags: tags,
        );
      } else {
        await repo.create(
          workspaceId: widget.group!.workspaceId,
          groupId: widget.group!.id,
          memberCode: _nextCode!,
          fullName: _nameCtrl.text.trim(),
          phone: phone,
          tags: tags,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to save member: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit member' : 'Add member')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Member code (read-only display)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.badge_rounded, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Member ID',
                            style: TextStyle(
                              fontSize: 12,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _loading ? 'Generating…' : (_nextCode ?? '—'),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text('Full name', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.words,
              autofocus: true,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(hintText: 'e.g. Ahmed Khan'),
              validator: (v) {
                final t = (v ?? '').trim();
                if (t.isEmpty) return 'Please enter a name';
                if (t.length > 120) return 'Name too long';
                return null;
              },
            ),
            const SizedBox(height: 20),

            Text('Phone number', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            TextFormField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                hintText: '+92 300 1234567',
                helperText: 'Used for one-tap Call and WhatsApp',
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Tags (optional)',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _tagsCtrl,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                hintText: 'Waiter, Full-Time, VIP',
                helperText: 'Comma separated. Any label you want.',
              ),
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 40),

            AppButton(
              label: _isEdit ? 'Save changes' : 'Add member',
              icon: Icons.check_rounded,
              isLoading: _saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
