// lib/features/groups/data/group_repository.dart
import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/uuid.dart';

/// Manages groups (cohorts/classes/shifts/teams).
class GroupRepository {
  final AppDatabase _db;
  GroupRepository(this._db);

  // ── Reads ──────────────────────────────────────────────────

  Future<List<Group>> listActive(String workspaceId) {
    return (_db.select(_db.groups)
          ..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.deletedAt.isNull() &
                t.status.equals('active'),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<List<Group>> listArchived(String workspaceId) {
    return (_db.select(_db.groups)
          ..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.deletedAt.isNull() &
                t.status.equals('archived'),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.archivedAt)]))
        .get();
  }

  Future<List<Group>> listAll(String workspaceId) {
    return (_db.select(_db.groups)
          ..where(
            (t) => t.workspaceId.equals(workspaceId) & t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<Group?> getById(String id) {
    return (_db.select(
      _db.groups,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // ── Writes ─────────────────────────────────────────────────

  /// Creates a new group. If [memberIdPrefix] is null, suggests one (GRP1, GRP2…).
  Future<Group> create({
    required String workspaceId,
    required String name,
    String labelPreset = 'group',
    String? memberIdPrefix,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final prefix = memberIdPrefix ?? await suggestMemberIdPrefix(workspaceId);
    final id = newId();

    await _db
        .into(_db.groups)
        .insert(
          GroupsCompanion.insert(
            id: id,
            workspaceId: workspaceId,
            name: name,
            labelPreset: Value(labelPreset),
            memberIdPrefix: prefix,
            status: const Value('active'),
            createdAt: now,
            updatedAt: now,
          ),
        );

    return (await getById(id))!;
  }

  Future<void> update({
    required String id,
    String? name,
    String? labelPreset,
  }) async {
    await (_db.update(_db.groups)..where((t) => t.id.equals(id))).write(
      GroupsCompanion(
        name: name == null ? const Value.absent() : Value(name),
        labelPreset: labelPreset == null
            ? const Value.absent()
            : Value(labelPreset),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        syncState: const Value('dirty'),
      ),
    );
  }

  /// Archive (soft close) — hidden from daily marking but visible in reports.
  Future<void> archive(String id) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.groups)..where((t) => t.id.equals(id))).write(
      GroupsCompanion(
        status: const Value('archived'),
        archivedAt: Value(now),
        updatedAt: Value(now),
        syncState: const Value('dirty'),
      ),
    );
  }

  Future<void> unarchive(String id) async {
    await (_db.update(_db.groups)..where((t) => t.id.equals(id))).write(
      GroupsCompanion(
        status: const Value('active'),
        archivedAt: const Value(null),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        syncState: const Value('dirty'),
      ),
    );
  }

  /// Soft delete the group. Use [archive] for the normal "close" flow.
  Future<void> delete(String id) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.groups)..where((t) => t.id.equals(id))).write(
      GroupsCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncState: const Value('deleted'),
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────

  /// Generates a suggested prefix (GRP1, GRP2, …) based on group count.
  Future<String> suggestMemberIdPrefix(String workspaceId) async {
    final existing = await listAll(workspaceId);
    final next = existing.length + 1;
    return 'GRP$next';
  }

  /// Returns the next free member code for a group, e.g. `GRP1-004`.
  Future<String> getNextMemberCode(String groupId) async {
    final group = await getById(groupId);
    if (group == null) {
      throw StateError('Group not found: $groupId');
    }
    final prefix = group.memberIdPrefix;

    final rows = await (_db.select(
      _db.members,
    )..where((t) => t.groupId.equals(groupId) & t.deletedAt.isNull())).get();

    int maxNum = 0;
    for (final m in rows) {
      if (m.memberCode.startsWith('$prefix-')) {
        final suffix = m.memberCode.substring(prefix.length + 1);
        final n = int.tryParse(suffix);
        if (n != null && n > maxNum) maxNum = n;
      }
    }

    return '$prefix-${(maxNum + 1).toString().padLeft(3, '0')}';
  }

  /// Count of active members in a group (used by dashboard/list tiles).
  Future<int> countActiveMembers(String groupId) async {
    final count = _db.members.id.count();
    final query = _db.selectOnly(_db.members)
      ..addColumns([count])
      ..where(
        _db.members.groupId.equals(groupId) &
            _db.members.deletedAt.isNull() &
            _db.members.isActive.equals(true),
      );
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }
}
