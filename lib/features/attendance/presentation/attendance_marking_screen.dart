// lib/features/attendance/presentation/attendance_marking_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../members/data/member_repository.dart';
import '../data/attendance_repository.dart';

/// Daily roll-call screen for one group.
/// - Tap a chip → saves immediately.
/// - "All Present" FAB → bulk save (overrides existing marks).
class AttendanceMarkingScreen extends StatefulWidget {
  final Group group;

  const AttendanceMarkingScreen({super.key, required this.group});

  @override
  State<AttendanceMarkingScreen> createState() =>
      _AttendanceMarkingScreenState();
}

class _AttendanceMarkingScreenState extends State<AttendanceMarkingScreen> {
  late DateTime _date;
  List<Member> _members = [];
  final Map<String, String> _statuses = {}; // memberId -> P/A/L/H
  bool _loading = true;
  // ignore: prefer_final_fields
  bool _bulkSaving = false;

  @override
  void initState() {
    super.initState();
    _date = DateTime.now();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final memberRepo = context.read<MemberRepository>();
    final attendanceRepo = context.read<AttendanceRepository>();

    final members = await memberRepo.listByGroup(
      widget.group.id,
      activeOnly: true,
    );
    final existing = await attendanceRepo.getForDate(
      widget.group.id,
      AppDateUtils.ymd(_date),
    );

    if (!mounted) return;
    setState(() {
      _members = members;
      _statuses
        ..clear()
        ..addEntries(
          existing.entries.map((e) => MapEntry(e.key, e.value.status)),
        );
      _loading = false;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked == null) return;
    setState(() => _date = picked);
    _load();
  }

  Future<void> _markStatus(Member member, AttendanceStatus status) async {
    if (_bulkSaving) return;

    final previous = _statuses[member.id];
    setState(() => _statuses[member.id] = status.code);

    try {
      await context.read<AttendanceRepository>().markAttendance(
        workspaceId: widget.group.workspaceId,
        groupId: widget.group.id,
        memberId: member.id,
        date: AppDateUtils.ymd(_date),
        status: status.code,
      );
    } catch (e) {
      // Revert on error
      if (!mounted) return;
      setState(() {
        if (previous == null) {
          _statuses.remove(member.id);
        } else {
          _statuses[member.id] = previous;
        }
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Save failed: $e')));
    }
  }

  // Future<void> _markAllPresent() async {
  //   if (_members.isEmpty) return;
  //   setState(() => _bulkSaving = true);

  //   // Optimistic update
  //   final previous = Map<String, String>.from(_statuses);
  //   setState(() {
  //     for (final m in _members) {
  //       _statuses[m.id] = 'P';
  //     }
  //   });

  //   try {
  //     await context.read<AttendanceRepository>().markAllPresent(
  //       workspaceId: widget.group.workspaceId,
  //       groupId: widget.group.id,
  //       date: AppDateUtils.ymd(_date),
  //       memberIds: _members.map((m) => m.id).toList(),
  //     );
  //     if (!mounted) return;
  //     setState(() => _bulkSaving = false);
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Marked ${_members.length} as Present'),
  //         behavior: SnackBarBehavior.floating,
  //         duration: const Duration(seconds: 2),
  //       ),
  //     );
  //   } catch (e) {
  //     if (!mounted) return;
  //     setState(() {
  //       _bulkSaving = false;
  //       _statuses
  //         ..clear()
  //         ..addAll(previous);
  //     });
  //     ScaffoldMessenger.of(context)
  //         .showSnackBar(SnackBar(content: Text('Bulk save failed: $e')));
  //   }
  // }

  int _countOf(String code) => _statuses.values.where((s) => s == code).length;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.group.name),
            Text(
              'Mark Attendance',
              style: TextStyle(
                fontSize: 12,
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Pick date',
            icon: const Icon(Icons.calendar_month_rounded),
            onPressed: _pickDate,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _members.isEmpty
          ? EmptyState(
              icon: Icons.person_off_rounded,
              title: 'No active members',
              subtitle:
                  'Add active members to this group before marking attendance.',
            )
          : Column(
              children: [
                _summaryBar(scheme),
                Expanded(child: _memberList()),
              ],
            ),
      // floatingActionButton: _members.isEmpty
      //     ? null
      //     : FloatingActionButton.extended(
      //         onPressed: _bulkSaving ? null : _markAllPresent,
      //         icon: _bulkSaving
      //             ? const SizedBox(
      //                 width: 18,
      //                 height: 18,
      //                 child: CircularProgressIndicator(strokeWidth: 2.5),
      //               )
      //             : const Icon(Icons.done_all_rounded),
      //         label: const Text('All Present'),
      //       ),
    );
  }

  Widget _summaryBar(ColorScheme scheme) {
    final marked = _statuses.length;
    return Container(
      width: double.infinity,
      color: scheme.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${AppDateUtils.humanDate(_date)} · ${widget.group.name}',
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _statPill(
                scheme,
                'P',
                _countOf('P'),
                AttendanceStatus.present.color,
              ),
              _statPill(
                scheme,
                'A',
                _countOf('A'),
                AttendanceStatus.absent.color,
              ),
              _statPill(
                scheme,
                'L',
                _countOf('L'),
                AttendanceStatus.leave.color,
              ),
              _statPill(
                scheme,
                'H',
                _countOf('H'),
                AttendanceStatus.halfDay.color,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '$marked of ${_members.length} marked',
            style: TextStyle(
              fontSize: 12,
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statPill(ColorScheme scheme, String code, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$code: $count',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }

  Widget _memberList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
      itemCount: _members.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) => _memberTile(_members[i]),
    );
  }

  Widget _memberTile(Member member) {
    final scheme = Theme.of(context).colorScheme;
    final current = _statuses[member.id];
    final initial = member.fullName.isNotEmpty
        ? member.fullName[0].toUpperCase()
        : '?';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: scheme.primaryContainer,
                  child: Text(
                    initial,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member.fullName,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        member.memberCode,
                        style: TextStyle(
                          fontSize: 11,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (current == null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'x',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                const SizedBox(width: 10),
                Row(
                  children: AttendanceStatus.values.map((s) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: StatusChip(
                        status: s,
                        selected: current == s.code,
                        showCodeOnly: true,
                        onTap: () => _markStatus(member, s),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
