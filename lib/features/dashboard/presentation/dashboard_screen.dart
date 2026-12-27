// lib/features/dashboard/presentation/dashboard_screen.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../core/utils/date_utils.dart';
import '../../attendance/data/attendance_repository.dart';
import '../../groups/data/group_repository.dart';
import '../../members/data/member_repository.dart';

class _GroupStat {
  final Group group;
  final int activeMembers;
  final Map<String, int> counts;

  _GroupStat({
    required this.group,
    required this.activeMembers,
    required this.counts,
  });

  int get marked => counts.values.fold(0, (a, b) => a + b);
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.refreshTrigger});

  final ValueListenable<int>? refreshTrigger;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _initialLoad = true;
  bool _isFetching = false;

  @override
  void initState() {
    super.initState();
    widget.refreshTrigger?.addListener(_onExternalRefresh);
  }

  @override
  void didUpdateWidget(covariant DashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTrigger != widget.refreshTrigger) {
      oldWidget.refreshTrigger?.removeListener(_onExternalRefresh);
      widget.refreshTrigger?.addListener(_onExternalRefresh);
    }
  }

  @override
  void dispose() {
    widget.refreshTrigger?.removeListener(_onExternalRefresh);
    super.dispose();
  }

  void _onExternalRefresh() {
    if (mounted) _load(silent: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final wsId = context.read<PrefsService>().workspaceId;
    if (_workspaceId == null && wsId != null) {
      _workspaceId = wsId;
      _load();
    }
  }

  Future<void> _load({bool silent = false}) async {
    final workspaceId = _workspaceId;
    if (workspaceId == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    if (_isFetching) return;
    _isFetching = true;

    if (!silent && _initialLoad && mounted) {
      setState(() => _loading = true);
    }

    final groupRepo = context.read<GroupRepository>();
    final memberRepo = context.read<MemberRepository>();
    final attendanceRepo = context.read<AttendanceRepository>();
    final dateStr = AppDateUtils.ymd(DateTime.now());

    try {
      final groups = await groupRepo.listActive(workspaceId);
      final totalMembers = await memberRepo.countActiveInWorkspace(workspaceId);
      final totalCounts = await attendanceRepo.getDateCounts(
        workspaceId: workspaceId,
        date: dateStr,
      );

      final stats = <_GroupStat>[];
      for (final g in groups) {
        final activeCount = await groupRepo.countActiveMembers(g.id);
        final counts = await attendanceRepo.getDateCounts(
          workspaceId: workspaceId,
          date: dateStr,
          groupId: g.id,
        );
        stats.add(
          _GroupStat(group: g, activeMembers: activeCount, counts: counts),
        );
      }

      if (!mounted) return;
      setState(() {
        _todayCounts = totalCounts;
        _totalActiveMembers = totalMembers;
        _groupStats = stats;
        _loading = false;
        _initialLoad = false;
      });
    } finally {
      _isFetching = false;
    }
  }

  String? _workspaceId;
  bool _loading = true;

  Map<String, int> _todayCounts = {'P': 0, 'A': 0, 'L': 0, 'H': 0};
  int _totalActiveMembers = 0;
  List<_GroupStat> _groupStats = [];

  int get _markedToday => _todayCounts.values.fold(0, (a, b) => a + b);

  Future<void> _pickGroupThenGo(String route) async {
    final workspaceId = _workspaceId;
    if (workspaceId == null) return;
    final groups = await context.read<GroupRepository>().listActive(
      workspaceId,
    );
    if (!mounted) return;
    if (groups.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Create a group first.')));
      return;
    }
    final picked = await showModalBottomSheet<Group>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                'Pick a group',
                style: Theme.of(ctx).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: groups
                    .map(
                      (g) => ListTile(
                        leading: const Icon(Icons.folder_rounded),
                        title: Text(g.name),
                        subtitle: Text(g.memberIdPrefix),
                        onTap: () => Navigator.pop(ctx, g),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (picked == null) return;
    if (!mounted) return;
    await context.push(route, extra: picked);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_rounded),
            onPressed: () async {
              await context.push(AppRoutes.settings);
              if (mounted) _load();
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                children: [
                  _todayHeader(scheme),
                  const SizedBox(height: 16),
                  _quickActions(),
                  const SizedBox(height: 24),
                  _groupsSection(scheme),
                ],
              ),
            ),
    );
  }

  Widget _todayHeader(ColorScheme scheme) {
    final date = DateTime.now();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: scheme.onSurfaceVariant,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppDateUtils.humanDate(date),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '$_markedToday / $_totalActiveMembers',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _bigStat(
                    scheme,
                    'P',
                    _todayCounts['P'] ?? 0,
                    AttendanceStatus.present.color,
                  ),
                ),
                Expanded(
                  child: _bigStat(
                    scheme,
                    'A',
                    _todayCounts['A'] ?? 0,
                    AttendanceStatus.absent.color,
                  ),
                ),
                Expanded(
                  child: _bigStat(
                    scheme,
                    'L',
                    _todayCounts['L'] ?? 0,
                    AttendanceStatus.leave.color,
                  ),
                ),
                Expanded(
                  child: _bigStat(
                    scheme,
                    'H',
                    _todayCounts['H'] ?? 0,
                    AttendanceStatus.halfDay.color,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigStat(ColorScheme scheme, String code, int count, Color color) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          code,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _quickActions() {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _pickGroupThenGo(AppRoutes.attendance),
            icon: const Icon(Icons.fact_check_rounded, size: 18),
            label: const Text('Mark Attendance'),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed: () => context.go(AppRoutes.calendar),
          icon: const Icon(Icons.calendar_month_rounded, size: 18),
          label: const Text('Calendar'),
        ),
        // OutlinedButton.icon(
        //   onPressed: () async {
        //     await context.push(AppRoutes.calendar);
        //     if (mounted) _load();
        //   },
        //   icon: const Icon(Icons.calendar_month_rounded, size: 18),
        //   label: const Text('Calendar'),
        // ),
      ],
    );
  }

  Widget _groupsSection(ColorScheme scheme) {
    if (_groupStats.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                Icons.groups_rounded,
                size: 40,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text(
                'No active groups',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Create a group to start marking attendance.',
                textAlign: TextAlign.center,
                style: TextStyle(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => context.go(AppRoutes.groups),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Manage Groups'),
              ),
              // FilledButton.icon(
              //   onPressed: () async {
              //     await context.push(AppRoutes.groups);
              //     if (mounted) _load();
              //   },
              //   icon: const Icon(Icons.add_rounded),
              //   label: const Text('Manage Groups'),
              // ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Groups',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            TextButton(
              onPressed: () => context.go(AppRoutes.groups),
              child: const Text('Manage'),
            ),
            // TextButton(
            //   onPressed: () async {
            //     await context.push(AppRoutes.groups);
            //     if (mounted) _load();
            //   },
            //   child: const Text('Manage'),
            // ),
          ],
        ),
        const SizedBox(height: 8),
        ..._groupStats.map((s) => _groupCard(s, scheme)),
      ],
    );
  }

  Widget _groupCard(_GroupStat stat, ColorScheme scheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            await context.push(AppRoutes.attendance, extra: stat.group);
            if (mounted) _load();
          },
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
                    Icons.folder_rounded,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stat.group.name,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${stat.marked} / ${stat.activeMembers} marked',
                        style: TextStyle(
                          fontSize: 11,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _miniDot(
                            'P ${stat.counts['P'] ?? 0}',
                            AttendanceStatus.present.color,
                          ),
                          const SizedBox(width: 8),
                          _miniDot(
                            'A ${stat.counts['A'] ?? 0}',
                            AttendanceStatus.absent.color,
                          ),
                          const SizedBox(width: 8),
                          _miniDot(
                            'L ${stat.counts['L'] ?? 0}',
                            AttendanceStatus.leave.color,
                          ),
                          const SizedBox(width: 8),
                          _miniDot(
                            'H ${stat.counts['H'] ?? 0}',
                            AttendanceStatus.halfDay.color,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _miniDot(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
