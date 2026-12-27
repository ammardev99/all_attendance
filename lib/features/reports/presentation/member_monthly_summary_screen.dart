// lib/features/reports/presentation/member_monthly_summary_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../core/utils/date_utils.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../attendance/data/attendance_repository.dart';
import '../../groups/data/group_repository.dart';
import '../../members/data/member_repository.dart';

class MemberMonthlySummaryScreen extends StatefulWidget {
  /// If null, user picks a group + member via dropdowns.
  final Member? member;

  const MemberMonthlySummaryScreen({super.key, this.member});

  @override
  State<MemberMonthlySummaryScreen> createState() =>
      _MemberMonthlySummaryScreenState();
}

class _MemberMonthlySummaryScreenState
    extends State<MemberMonthlySummaryScreen> {
  String? _workspaceId;
  List<Group> _groups = [];
  Group? _selectedGroup;
  List<Member> _members = [];
  Member? _selectedMember;
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  MonthlySummary? _summary;
  List<Attendance> _daily = [];
  bool _loading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _workspaceId ??= context.read<PrefsService>().workspaceId;
    if (_loading && _workspaceId != null) {
      _init();
    }
  }

  Future<void> _init() async {
    final workspaceId = _workspaceId;
    if (workspaceId == null) return;

    final groups = await context.read<GroupRepository>().listActive(
      workspaceId,
    );
    if (!mounted) return;

    // Prefer the group of the passed member.
    final passed = widget.member;
    Group? initialGroup;
    if (passed != null) {
      for (final g in groups) {
        if (g.id == passed.groupId) {
          initialGroup = g;
          break;
        }
      }
    }
    initialGroup ??= groups.isNotEmpty ? groups.first : null;

    setState(() {
      _groups = groups;
      _selectedGroup = initialGroup;
    });

    if (initialGroup != null) {
      await _loadMembers(initialGroup.id, preselect: passed);
    } else {
      setState(() => _loading = false);
    }
  }

  Future<void> _loadMembers(String groupId, {Member? preselect}) async {
    setState(() => _loading = true);
    final members = await context.read<MemberRepository>().listByGroup(
      groupId,
      activeOnly: false,
    );
    if (!mounted) return;

    Member? picked;
    if (preselect != null && members.any((m) => m.id == preselect.id)) {
      picked = members.firstWhere((m) => m.id == preselect.id);
    } else if (members.isNotEmpty) {
      picked = members.first;
    }

    setState(() {
      _members = members;
      _selectedMember = picked;
    });

    if (picked != null) {
      await _loadReport();
    } else {
      setState(() => _loading = false);
    }
  }

  Future<void> _loadReport() async {
    final m = _selectedMember;
    if (m == null) return;
    setState(() => _loading = true);

    final repo = context.read<AttendanceRepository>();
    final summary = await repo.getMonthlySummary(
      m.id,
      _month.year,
      _month.month,
    );
    final from = AppDateUtils.ymd(DateTime(_month.year, _month.month, 1));
    final to = AppDateUtils.ymd(DateTime(_month.year, _month.month + 1, 0));
    final daily = await repo.getForMemberRange(m.id, from, to);

    if (!mounted) return;
    setState(() {
      _summary = summary;
      _daily = daily;
      _loading = false;
    });
  }

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
    });
    _loadReport();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Report'),
        actions: [
          if (_members.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Member>(
                  value: _selectedMember,
                  items: _members
                      .map(
                        (m) => DropdownMenuItem(
                          value: m,
                          child: Text(
                            m.fullName,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (m) {
                    if (m == null) return;
                    setState(() => _selectedMember = m);
                    _loadReport();
                  },
                ),
              ),
            ),
        ],
      ),
      body: _groups.isEmpty
          ? const EmptyState(
              icon: Icons.groups_rounded,
              title: 'No groups yet',
              subtitle: 'Create a group and add members to see reports.',
            )
          : Column(
              children: [
                _groupSelector(),
                _monthNav(),
                Expanded(child: _body()),
              ],
            ),
    );
  }

  Widget _groupSelector() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: DropdownButtonFormField<Group>(
        // ignore: deprecated_member_use
        value: _selectedGroup,
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Group',
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        ),
        items: _groups
            .map((g) => DropdownMenuItem(value: g, child: Text(g.name)))
            .toList(),
        onChanged: (g) {
          if (g == null) return;
          setState(() {
            _selectedGroup = g;
            _selectedMember = null;
          });
          _loadMembers(g.id);
        },
      ),
    );
  }

  Widget _monthNav() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded),
            onPressed: () => _changeMonth(-1),
          ),
          Expanded(
            child: Text(
              AppDateUtils.monthYear(_month),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right_rounded),
            onPressed: () => _changeMonth(1),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_selectedMember == null) {
      return const EmptyState(
        icon: Icons.person_off_rounded,
        title: 'No members',
        subtitle: 'Add members to this group to see monthly reports.',
      );
    }

    final s = _summary!;
    return RefreshIndicator(
      onRefresh: _loadReport,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          _memberHeader(_selectedMember!),
          const SizedBox(height: 16),
          _summaryCards(s),
          const SizedBox(height: 12),
          _presentDaysBanner(s),
          const SizedBox(height: 24),
          Text(
            'Daily breakdown',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          if (_daily.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'No attendance recorded this month.',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            ..._daily.map(_dailyTile),
        ],
      ),
    );
  }

  Widget _memberHeader(Member m) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: scheme.primaryContainer,
              child: Text(
                m.fullName.isNotEmpty ? m.fullName[0].toUpperCase() : '?',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: scheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.fullName,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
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
          ],
        ),
      ),
    );
  }

  Widget _summaryCards(MonthlySummary s) {
    return Row(
      children: [
        Expanded(
          child: _countCard(
            'Present',
            s.present,
            AttendanceStatus.present.color,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _countCard('Absent', s.absent, AttendanceStatus.absent.color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _countCard('Leave', s.leave, AttendanceStatus.leave.color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _countCard('Half', s.halfDay, AttendanceStatus.halfDay.color),
        ),
      ],
    );
  }

  Widget _countCard(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _presentDaysBanner(MonthlySummary s) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.event_available_rounded, color: scheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Present days (adjusted)',
                  style: TextStyle(
                    fontSize: 12,
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${s.presentDays}',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          Text(
            '${s.total} days marked',
            style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _dailyTile(Attendance a) {
    final date = AppDateUtils.fromYmd(a.attendanceDate);
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppDateUtils.humanDate(date),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (a.note != null && a.note!.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        a.note!,
                        style: TextStyle(
                          fontSize: 11,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              StatusChip(status: AttendanceStatus.fromCode(a.status)),
            ],
          ),
        ),
      ),
    );
  }
}
