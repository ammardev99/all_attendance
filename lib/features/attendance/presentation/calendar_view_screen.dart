// lib/features/attendance/presentation/calendar_view_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/prefs/prefs_service.dart';
import '../../../core/utils/date_utils.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../groups/data/group_repository.dart';
import '../../members/data/member_repository.dart';
import '../data/attendance_repository.dart';

class CalendarViewScreen extends StatefulWidget {
  const CalendarViewScreen({super.key});

  @override
  State<CalendarViewScreen> createState() => _CalendarViewScreenState();
}

class _CalendarViewScreenState extends State<CalendarViewScreen> {
  String? _workspaceId;
  List<Group> _groups = [];
  Group? _selectedGroup;
  List<Member> _members = [];
  Map<String, List<Attendance>> _recordsByDate = {};
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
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
    setState(() {
      _groups = groups;
      _selectedGroup = groups.isNotEmpty ? groups.first : null;
    });
    if (_selectedGroup != null) {
      await _loadGroupData();
    } else {
      setState(() => _loading = false);
    }
  }

  Future<void> _loadGroupData() async {
    final g = _selectedGroup;
    if (g == null) return;
    setState(() => _loading = true);

    final members = await context.read<MemberRepository>().listByGroup(
      g.id,
      activeOnly: true,
    );
    final from = AppDateUtils.ymd(DateTime(_month.year, _month.month, 1));
    final to = AppDateUtils.ymd(DateTime(_month.year, _month.month + 1, 0));
    // ignore: use_build_context_synchronously
    final records = await context.read<AttendanceRepository>().getForGroupRange(
      g.id,
      from,
      to,
    );

    final byDate = <String, List<Attendance>>{};
    for (final r in records) {
      byDate.putIfAbsent(r.attendanceDate, () => []).add(r);
    }

    if (!mounted) return;
    setState(() {
      _members = members;
      _recordsByDate = byDate;
      _loading = false;
    });
  }

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
    });
    _loadGroupData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        actions: [
          if (_groups.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Group>(
                  value: _selectedGroup,
                  items: _groups
                      .map(
                        (g) => DropdownMenuItem(value: g, child: Text(g.name)),
                      )
                      .toList(),
                  onChanged: (g) {
                    if (g == null) return;
                    setState(() => _selectedGroup = g);
                    _loadGroupData();
                  },
                ),
              ),
            ),
        ],
      ),
      body: _groups.isEmpty
          ? const EmptyState(
              icon: Icons.groups_rounded,
              title: 'No groups',
              subtitle: 'Create a group first to view its calendar.',
            )
          : _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _monthNav(),
                _weekdayHeader(),
                Expanded(child: _calendarGrid()),
                _legend(),
              ],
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

  Widget _weekdayHeader() {
    const days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: days
            .map(
              (d) => Expanded(
                child: Center(
                  child: Text(
                    d,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _calendarGrid() {
    final firstDay = DateTime(_month.year, _month.month, 1);
    final firstWeekday = (firstDay.weekday - 1) % 7;
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final totalCells = firstWeekday + daysInMonth;
    final rows = (totalCells / 7).ceil();
    final cellCount = rows * 7;

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 0.9,
      ),
      itemCount: cellCount,
      itemBuilder: (_, i) {
        final dayIndex = i - firstWeekday;
        if (dayIndex < 0 || dayIndex >= daysInMonth) {
          return const SizedBox.shrink();
        }
        final day = dayIndex + 1;
        final date = DateTime(_month.year, _month.month, day);
        return _dayCell(date);
      },
    );
  }

  Widget _dayCell(DateTime date) {
    final scheme = Theme.of(context).colorScheme;
    final ymd = AppDateUtils.ymd(date);
    final records = _recordsByDate[ymd] ?? const [];
    final dominant = _dominantStatus(records);
    final isToday = AppDateUtils.isSameDay(date, DateTime.now());

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _showDaySheet(date),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: isToday ? Border.all(color: scheme.primary, width: 2) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${date.day}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: isToday ? FontWeight.w800 : FontWeight.w600,
                color: isToday ? scheme.primary : scheme.onSurface,
              ),
            ),
            const SizedBox(height: 2),
            if (dominant != null)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: dominant.color,
                  shape: BoxShape.circle,
                ),
              )
            else
              const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  AttendanceStatus? _dominantStatus(List<Attendance> records) {
    if (records.isEmpty) return null;
    final counts = <String, int>{};
    for (final r in records) {
      counts[r.status] = (counts[r.status] ?? 0) + 1;
    }
    // Tie-break: P > H > L > A
    final priority = {'P': 0, 'H': 1, 'L': 2, 'A': 3};
    String? best;
    int bestCount = 0;
    counts.forEach((code, c) {
      if (c > bestCount ||
          (c == bestCount && (priority[code] ?? 99) < (priority[best] ?? 99))) {
        best = code;
        bestCount = c;
      }
    });
    return best == null ? null : AttendanceStatus.fromCode(best!);
  }

  Future<void> _showDaySheet(DateTime date) async {
    final ymd = AppDateUtils.ymd(date);
    final records = _recordsByDate[ymd] ?? const [];
    final statusByMember = {for (final r in records) r.memberId: r.status};

    await showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.7,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          AppDateUtils.humanDate(date),
                          style: Theme.of(ctx).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(
                        '${records.length} / ${_members.length} marked',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Flexible(
                  child: _members.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(24),
                          child: Text('No active members.'),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: _members.length,
                          separatorBuilder: (_, __) => const Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                          itemBuilder: (_, i) {
                            final m = _members[i];
                            final code = statusByMember[m.id];
                            return ListTile(
                              dense: true,
                              title: Text(
                                m.fullName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Text(m.memberCode),
                              trailing: code == null
                                  ? Text(
                                      'Not marked',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(ctx)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                    )
                                  : StatusChip(
                                      status: AttendanceStatus.fromCode(code),
                                      showCodeOnly: true,
                                    ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _legend() {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: AttendanceStatus.values
            .map(
              (s) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: s.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    s.label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}
