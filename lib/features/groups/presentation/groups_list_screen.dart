// lib/features/groups/presentation/groups_list_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../shared/widgets/empty_state.dart';
import '../data/group_repository.dart';

/// Two-tab list: Active + Archived groups. FAB -> new group.
class GroupsListScreen extends StatefulWidget {
  const GroupsListScreen({super.key});

  @override
  State<GroupsListScreen> createState() => _GroupsListScreenState();
}

class _GroupsListScreenState extends State<GroupsListScreen> {
  final _activeKey = GlobalKey<_GroupListViewState>();
  final _archivedKey = GlobalKey<_GroupListViewState>();
  String? _workspaceId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _workspaceId ??= context.read<PrefsService>().workspaceId;
  }

  Future<void> _openNewGroup(BuildContext tabContext) async {
    final created = await context.push<bool>(AppRoutes.groupNew);
    if (created != true || !mounted) return;

    // ignore: use_build_context_synchronously
    final tabIndex = DefaultTabController.of(tabContext).index;
    if (tabIndex == 0) {
      await _activeKey.currentState?._load();
    } else {
      await _archivedKey.currentState?._load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final workspaceId = _workspaceId;
    if (workspaceId == null || workspaceId.isEmpty) {
      return const Scaffold(body: Center(child: Text('No workspace found.')));
    }

    return DefaultTabController(
      length: 2,
      child: Builder(
        builder: (tabContext) => Scaffold(
          appBar: AppBar(
            title: const Text('Groups'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Active'),
                Tab(text: 'Archived'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _GroupListView(
                key: _activeKey,
                workspaceId: workspaceId,
                archived: false,
                onCreateGroup: () => _openNewGroup(tabContext),
              ),
              _GroupListView(
                key: _archivedKey,
                workspaceId: workspaceId,
                archived: true,
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openNewGroup(tabContext),
            icon: const Icon(Icons.add_rounded),
            label: const Text('New group'),
          ),
        ),
      ),
    );
  }
}

class _GroupListView extends StatefulWidget {
  final String workspaceId;
  final bool archived;
  final VoidCallback? onCreateGroup;

  const _GroupListView({
    super.key,
    required this.workspaceId,
    required this.archived,
    this.onCreateGroup,
  });

  @override
  State<_GroupListView> createState() => _GroupListViewState();
}

class _GroupListViewState extends State<_GroupListView> {
  List<Group> _groups = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (mounted) setState(() => _loading = true);
    final repo = context.read<GroupRepository>();
    final groups = widget.archived
        ? await repo.listArchived(widget.workspaceId)
        : await repo.listActive(widget.workspaceId);
    if (!mounted) return;
    setState(() {
      _groups = groups;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_groups.isEmpty) {
      return RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 96),
          children: [
            EmptyState(
              icon: widget.archived
                  ? Icons.archive_outlined
                  : Icons.groups_rounded,
              title: widget.archived ? 'No archived groups' : 'No groups yet',
              subtitle: widget.archived
                  ? 'Groups you archive will appear here.'
                  : 'Create your first group to start tracking attendance.',
              actionLabel: widget.archived ? null : 'Create group',
              onAction: widget.archived ? null : widget.onCreateGroup,
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        itemCount: _groups.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) => _GroupTile(group: _groups[i], onReturned: _load),
      ),
    );
  }
}

class _GroupTile extends StatelessWidget {
  final Group group;
  final VoidCallback? onReturned;

  const _GroupTile({required this.group, this.onReturned});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final preset = GroupLabelPresets.byKey(group.labelPreset);
    final isArchived = group.status == 'archived';

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await context.push(AppRoutes.groupDetail, extra: group);
          if (context.mounted) {
            onReturned?.call();
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isArchived
                      ? scheme.surfaceContainerHighest
                      : scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _iconForPreset(preset.key),
                  color: isArchived
                      ? scheme.onSurfaceVariant
                      : scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.name,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${preset.label} • Prefix ${group.memberIdPrefix}',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForPreset(String key) {
    switch (key) {
      case 'class':
        return Icons.class_rounded;
      case 'shift':
        return Icons.schedule_rounded;
      case 'team':
        return Icons.groups_rounded;
      case 'batch':
        return Icons.layers_rounded;
      default:
        return Icons.folder_rounded;
    }
  }
}
