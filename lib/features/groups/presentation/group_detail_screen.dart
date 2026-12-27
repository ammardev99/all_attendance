// lib/features/groups/presentation/group_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../members/data/member_repository.dart';
import '../data/group_repository.dart';

/// Group summary + member list + quick actions.
/// Mark Attendance → /attendance (with group in extra)
/// Add Member → /members/new (with group in extra)
/// Edit → /groups/edit (with group in extra)
class GroupDetailScreen extends StatefulWidget {
  final Group group;

  const GroupDetailScreen({super.key, required this.group});

  @override
  State<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

class _GroupDetailScreenState extends State<GroupDetailScreen> {
  late Group _group;
  List<Member> _members = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _group = widget.group;
    _load();
  }

  Future<void> _load() async {
    final memberRepo = context.read<MemberRepository>();
    final groupRepo = context.read<GroupRepository>();

    final members = await memberRepo.listByGroup(_group.id);
    final refreshed = await groupRepo.getById(_group.id);

    if (!mounted) return;
    setState(() {
      _members = members;
      if (refreshed != null) _group = refreshed;
      _loading = false;
    });
  }

  int get _activeCount => _members.where((m) => m.isActive).length;

  Future<void> _goToAttendance() async {
    await context.push(AppRoutes.attendance, extra: _group);
  }

  Future<void> _addMember() async {
    await context.push(AppRoutes.memberNew, extra: _group);
    _load();
  }

  Future<void> _editMember(Member member) async {
    await context.push(AppRoutes.memberEdit, extra: member);
    _load();
  }

  Future<void> _editGroup() async {
    await context.push(AppRoutes.groupEdit, extra: _group);
    _load();
  }

  Future<void> _archive() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Archive group?'),
        content: const Text(
          'Archived groups are hidden from daily marking but stay visible '
          'in reports.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Archive'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    // ignore: use_build_context_synchronously
    await context.read<GroupRepository>().archive(_group.id);
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  Future<void> _unarchive() async {
    await context.read<GroupRepository>().unarchive(_group.id);
    _load();
  }

  Future<void> _call(String digits) async {
    final uri = Uri.parse('tel:$digits');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _whatsApp(String digits) async {
    final uri = Uri.parse('https://wa.me/$digits');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  String? _cleanPhone(String? phone) {
    if (phone == null) return null;
    final digits = phone.replaceAll(RegExp(r'[^\d]'), '');
    return digits.isEmpty ? null : digits;
  }

  @override
  Widget build(BuildContext context) {
    final isArchived = _group.status == 'archived';

    return Scaffold(
      appBar: AppBar(
        title: Text(_group.name),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) async {
              switch (v) {
                case 'edit':
                  await _editGroup();
                  break;
                case 'archive':
                  await _archive();
                  break;
                case 'unarchive':
                  await _unarchive();
                  break;
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  leading: Icon(Icons.edit_rounded),
                  title: Text('Edit'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              if (!isArchived)
                const PopupMenuItem(
                  value: 'archive',
                  child: ListTile(
                    leading: Icon(Icons.archive_rounded),
                    title: Text('Archive'),
                    contentPadding: EdgeInsets.zero,
                  ),
                )
              else
                const PopupMenuItem(
                  value: 'unarchive',
                  child: ListTile(
                    leading: Icon(Icons.unarchive_rounded),
                    title: Text('Unarchive'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                children: [
                  _header(context),
                  const SizedBox(height: 16),
                  _actions(context, isArchived),
                  const SizedBox(height: 24),
                  _membersSection(context),
                ],
              ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final preset = GroupLabelPresets.byKey(_group.labelPreset);
    final isArchived = _group.status == 'archived';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _group.name,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isArchived
                        ? scheme.surfaceContainerHighest
                        : scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    isArchived ? 'Archived' : 'Active',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isArchived
                          ? scheme.onSurfaceVariant
                          : scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${preset.label} • Prefix ${_group.memberIdPrefix}',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _statChip(
                  context,
                  Icons.people_alt_rounded,
                  '$_activeCount active',
                ),
                const SizedBox(width: 8),
                _statChip(
                  context,
                  Icons.list_alt_rounded,
                  '${_members.length} total',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statChip(BuildContext context, IconData icon, String label) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: scheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actions(BuildContext context, bool isArchived) {
    if (isArchived) {
      return const SizedBox.shrink();
    }
    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: 'Attendance',
            icon: Icons.fact_check_rounded,
            onPressed: _goToAttendance,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppButton.outlined(
            label: 'Add Member',
            icon: Icons.person_add_rounded,
            onPressed: _addMember,
          ),
        ),
      ],
    );
  }

  Widget _membersSection(BuildContext context) {
    if (_members.isEmpty) {
      return EmptyState(
        icon: Icons.person_off_rounded,
        title: 'No members yet',
        subtitle: 'Add members to this group to start marking attendance.',
        actionLabel: _group.status == 'archived' ? null : 'Add member',
        onAction: _group.status == 'archived' ? null : _addMember,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Members',
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        ..._members.map(_buildMemberTile),
      ],
    );
  }

  Widget _buildMemberTile(Member m) {
    final scheme = Theme.of(context).colorScheme;
    final phone = _cleanPhone(m.phone);
    final initial = m.fullName.isNotEmpty ? m.fullName[0].toUpperCase() : '?';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _editMember(m),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: m.isActive
                      ? scheme.primaryContainer
                      : scheme.surfaceContainerHighest,
                  child: Text(
                    initial,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: m.isActive
                          ? scheme.onPrimaryContainer
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              m.fullName,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: m.isActive
                                        ? scheme.onSurface
                                        : scheme.onSurfaceVariant,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (m.tagsJson.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 4,
                              runSpacing: 4,
                              children: m.tagsJson
                                  .map((t) => _tagPill(context, t))
                                  .toList(),
                            ),
                          ],
                          if (!m.isActive)
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(
                                'Inactive',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                        ],
                      ),
                      if (m.phone != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          m.phone.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      Text(
                        m.memberCode,
                        style: TextStyle(
                          fontSize: 12,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  tooltip: 'Monthly report',
                  icon: const Icon(Icons.bar_chart_rounded, size: 20),
                  onPressed: () async {
                    await context.push(AppRoutes.reportMember, extra: m);
                  },
                  visualDensity: VisualDensity.compact,
                ),
                if (phone != null) ...[
                  IconButton(
                    tooltip: 'Call',
                    icon: const Icon(Icons.call_rounded, size: 20),
                    onPressed: () => _call(phone),
                    visualDensity: VisualDensity.compact,
                  ),
                  IconButton(
                    tooltip: 'WhatsApp',
                    icon: const Icon(Icons.chat_rounded, size: 20),
                    onPressed: () => _whatsApp(phone),
                    visualDensity: VisualDensity.compact,
                  ),
                ],

                // if (phone != null) ...[
                //   IconButton(
                //     tooltip: 'Call',
                //     icon: const Icon(Icons.call_rounded, size: 20),
                //     onPressed: () => _call(phone),
                //     visualDensity: VisualDensity.compact,
                //   ),
                //   IconButton(
                //     tooltip: 'WhatsApp',
                //     icon: const Icon(Icons.chat_rounded, size: 20),
                //     onPressed: () => _whatsApp(phone),
                //     visualDensity: VisualDensity.compact,
                //   ),
                // ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tagPill(BuildContext context, String tag) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: scheme.onSecondaryContainer,
        ),
      ),
    );
  }
}
