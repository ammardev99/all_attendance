// lib/features/attendance/data/attendance_repository.dart
import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/uuid.dart';

/// Aggregated monthly summary for a single member.
class MonthlySummary {
  final int present;
  final int absent;
  final int leave;
  final int halfDay;
  final int total;

  const MonthlySummary({
    required this.present,
    required this.absent,
    required this.leave,
    required this.halfDay,
    required this.total,
  });

  int get presentDays => present + (halfDay ~/ 2); // half-day counts as 0.5
}

/// All attendance operations: marking, bulk mark, counts, monthly summary.
class AttendanceRepository {
  final AppDatabase _db;
  AttendanceRepository(this._db);

  // ── Reads ──────────────────────────────────────────────────

  /// Returns a map of memberId → Attendance for the given group+date.
  Future<Map<String, Attendance>> getForDate(
    String groupId,
    String date,
  ) async {
    final rows =
        await (_db.select(_db.attendances)..where(
              (t) =>
                  t.groupId.equals(groupId) &
                  t.attendanceDate.equals(date) &
                  t.deletedAt.isNull(),
            ))
            .get();
    return {for (final r in rows) r.memberId: r};
  }

  /// All attendance records for a member in a date range (inclusive).
  Future<List<Attendance>> getForMemberRange(
    String memberId,
    String fromDate,
    String toDate,
  ) {
    return (_db.select(_db.attendances)
          ..where(
            (t) =>
                t.memberId.equals(memberId) &
                t.attendanceDate.isBiggerOrEqualValue(fromDate) &
                t.attendanceDate.isSmallerOrEqualValue(toDate) &
                t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.attendanceDate)]))
        .get();
  }

  /// All attendance records for a group in a date range (inclusive).
  Future<List<Attendance>> getForGroupRange(
    String groupId,
    String fromDate,
    String toDate,
  ) {
    return (_db.select(_db.attendances)
          ..where(
            (t) =>
                t.groupId.equals(groupId) &
                t.attendanceDate.isBiggerOrEqualValue(fromDate) &
                t.attendanceDate.isSmallerOrEqualValue(toDate) &
                t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.attendanceDate)]))
        .get();
  }

  /// Counts by status code for a date. If [groupId] is null, counts across
  /// the whole workspace (used by dashboard "All groups").
  Future<Map<String, int>> getDateCounts({
    required String workspaceId,
    required String date,
    String? groupId,
  }) async {
    final query = _db.select(_db.attendances)
      ..where((t) {
        final base =
            t.workspaceId.equals(workspaceId) &
            t.attendanceDate.equals(date) &
            t.deletedAt.isNull();
        return groupId == null ? base : base & t.groupId.equals(groupId);
      });

    final rows = await query.get();
    final counts = <String, int>{'P': 0, 'A': 0, 'L': 0, 'H': 0};
    for (final r in rows) {
      counts[r.status] = (counts[r.status] ?? 0) + 1;
    }
    return counts;
  }

  /// Monthly breakdown for one member. `year` and `month` are 1-based month.
  Future<MonthlySummary> getMonthlySummary(
    String memberId,
    int year,
    int month,
  ) async {
    final from = _ymd(year, month, 1);
    // Day 0 of next month = last day of current month.
    final lastDay = DateTime(year, month + 1, 0).day;
    final to = _ymd(year, month, lastDay);

    final rows = await getForMemberRange(memberId, from, to);

    int p = 0, a = 0, l = 0, h = 0;
    for (final r in rows) {
      switch (r.status) {
        case 'P':
          p++;
          break;
        case 'A':
          a++;
          break;
        case 'L':
          l++;
          break;
        case 'H':
          h++;
          break;
      }
    }

    return MonthlySummary(
      present: p,
      absent: a,
      leave: l,
      halfDay: h,
      total: rows.length,
    );
  }

  // ── Writes ─────────────────────────────────────────────────

  /// Marks (upsert) a single member's attendance for a date.
  /// Also resurrects soft-deleted records to avoid unique-constraint errors.
  Future<void> markAttendance({
    required String workspaceId,
    required String groupId,
    required String memberId,
    required String date,
    required String status,
    String? note,
  }) async {
    final any =
        await (_db.select(_db.attendances)..where(
              (t) =>
                  t.groupId.equals(groupId) &
                  t.memberId.equals(memberId) &
                  t.attendanceDate.equals(date),
            ))
            .getSingleOrNull();

    final now = DateTime.now().millisecondsSinceEpoch;

    if (any != null) {
      await (_db.update(
        _db.attendances,
      )..where((t) => t.id.equals(any.id))).write(
        AttendancesCompanion(
          status: Value(status),
          note: Value(note),
          deletedAt: const Value(null), // resurrect if soft-deleted
          updatedAt: Value(now),
          syncState: const Value('dirty'),
        ),
      );
    } else {
      await _db
          .into(_db.attendances)
          .insert(
            AttendancesCompanion.insert(
              id: newId(),
              workspaceId: workspaceId,
              groupId: groupId,
              memberId: memberId,
              attendanceDate: date,
              status: status,
              note: Value(note),
              createdAt: now,
              updatedAt: now,
            ),
          );
    }
  }

  /// Marks ALL listed members as Present in one batch.
  /// Handles both new inserts and updates (including resurrection of soft-deletes).
  Future<void> markAllPresent({
    required String workspaceId,
    required String groupId,
    required String date,
    required List<String> memberIds,
  }) async {
    if (memberIds.isEmpty) return;
    final now = DateTime.now().millisecondsSinceEpoch;

    // Fetch ALL records for this group+date (including soft-deleted)
    final existing =
        await (_db.select(_db.attendances)..where(
              (t) => t.groupId.equals(groupId) & t.attendanceDate.equals(date),
            ))
            .get();
    final byMember = {for (final r in existing) r.memberId: r};

    final rows = <AttendancesCompanion>[];
    for (final memberId in memberIds) {
      final current = byMember[memberId];
      if (current != null) {
        rows.add(
          AttendancesCompanion(
            id: Value(current.id),
            status: const Value('P'),
            deletedAt: const Value(null),
            updatedAt: Value(now),
            syncState: const Value('dirty'),
          ),
        );
      } else {
        rows.add(
          AttendancesCompanion.insert(
            id: newId(),
            workspaceId: workspaceId,
            groupId: groupId,
            memberId: memberId,
            attendanceDate: date,
            status: 'P',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }
    }

    await _db.batch((b) {
      b.insertAllOnConflictUpdate(_db.attendances, rows);
    });
  }

  /// Marks (upsert) a single member's attendance for a date.

  // Future<void> markAttendance({
  //   required String workspaceId,
  //   required String groupId,
  //   required String memberId,
  //   required String date,
  //   required String status, // P | A | L | H
  //   String? note,
  // }) async {
  //   final existing = await (_db.select(_db.attendances)
  //         ..where((t) =>
  //             t.groupId.equals(groupId) &
  //             t.memberId.equals(memberId) &
  //             t.attendanceDate.equals(date) &
  //             t.deletedAt.isNull()))
  //       .getSingleOrNull();

  //   final now = DateTime.now().millisecondsSinceEpoch;

  //   if (existing != null) {
  //     await (_db.update(_db.attendances)
  //           ..where((t) => t.id.equals(existing.id)))
  //         .write(
  //       AttendancesCompanion(
  //         status: Value(status),
  //         note: Value(note),
  //         updatedAt: Value(now),
  //         syncState: const Value('dirty'),
  //       ),
  //     );
  //   } else {
  //     await _db.into(_db.attendances).insert(
  //           AttendancesCompanion.insert(
  //             id: newId(),
  //             workspaceId: workspaceId,
  //             groupId: groupId,
  //             memberId: memberId,
  //             attendanceDate: date,
  //             status: status,
  //             note: Value(note),
  //             createdAt: now,
  //             updatedAt: now,
  //           ),
  //         );
  //   }
  // }

  /// Marks ALL listed members as Present in a single transaction.
  /// Existing records are updated; missing ones are inserted.
  /// Uses `insertAllOnConflictUpdate` on primary key for a fast batch.

  // Future<void> markAllPresent({
  //   required String workspaceId,
  //   required String groupId,
  //   required String date,
  //   required List<String> memberIds,
  // }) async {
  //   if (memberIds.isEmpty) return;

  //   final existing = await getForDate(groupId, date);
  //   final now = DateTime.now().millisecondsSinceEpoch;

  //   final rows = <AttendancesCompanion>[];
  //   for (final memberId in memberIds) {
  //     final current = existing[memberId];
  //     if (current != null) {
  //       // Update existing row (only touch status/timestamps)
  //       rows.add(AttendancesCompanion(
  //         id: Value(current.id),
  //         status: const Value('P'),
  //         updatedAt: Value(now),
  //         syncState: const Value('dirty'),
  //       ));
  //     } else {
  //       rows.add(AttendancesCompanion.insert(
  //         id: newId(),
  //         workspaceId: workspaceId,
  //         groupId: groupId,
  //         memberId: memberId,
  //         attendanceDate: date,
  //         status: 'P',
  //         createdAt: now,
  //         updatedAt: now,
  //       ));
  //     }
  //   }

  //   await _db.batch((b) {
  //     b.insertAllOnConflictUpdate(_db.attendances, rows);
  //   });
  // }

  /// Removes attendance for a whole group on a date (rare; used before re-mark).
  Future<void> clearForDate(String groupId, String date) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.attendances)..where(
          (t) =>
              t.groupId.equals(groupId) &
              t.attendanceDate.equals(date) &
              t.deletedAt.isNull(),
        ))
        .write(
          AttendancesCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
            syncState: const Value('deleted'),
          ),
        );
  }

  // ── Date helper ────────────────────────────────────────────
  static String _ymd(int year, int month, int day) {
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$year-$m-$d';
  }
}
