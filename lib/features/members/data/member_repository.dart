// lib/features/members/data/member_repository.dart
import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/uuid.dart';

/// Manages members within groups.
class MemberRepository {
  final AppDatabase _db;
  MemberRepository(this._db);

  // ── Reads ──────────────────────────────────────────────────

  Future<List<Member>> listByGroup(String groupId, {bool activeOnly = false}) {
    final query = _db.select(_db.members)
      ..where((t) => t.groupId.equals(groupId) & t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.memberCode)]);
    if (activeOnly) {
      query.where((t) => t.isActive.equals(true));
    }
    return query.get();
  }

  Future<List<Member>> listByWorkspace(String workspaceId) {
    return (_db.select(_db.members)
          ..where(
            (t) => t.workspaceId.equals(workspaceId) & t.deletedAt.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.fullName)]))
        .get();
  }

  Future<Member?> getById(String id) {
    return (_db.select(
      _db.members,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  /// Simple name/code/phone search within a group.
  Future<List<Member>> search(String groupId, String query) async {
    final q = '%${query.trim().toLowerCase()}%';
    return (_db.select(_db.members)..where(
          (t) =>
              t.groupId.equals(groupId) &
              t.deletedAt.isNull() &
              (t.fullName.lower().like(q) |
                  t.memberCode.lower().like(q) |
                  t.phone.lower().like(q)),
        ))
        .get();
  }

  // ── Writes ─────────────────────────────────────────────────

  /// Creates a member. If [memberCode] is null, caller should pass
  /// the value from `GroupRepository.getNextMemberCode(groupId)`.
  Future<Member> create({
    required String workspaceId,
    required String groupId,
    required String memberCode,
    required String fullName,
    String? phone,
    List<String> tags = const [],
    bool isActive = true,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = newId();

    await _db
        .into(_db.members)
        .insert(
          MembersCompanion.insert(
            id: id,
            workspaceId: workspaceId,
            groupId: groupId,
            memberCode: memberCode,
            fullName: fullName,
            phone: Value(phone),
            tagsJson: Value(tags),
            isActive: Value(isActive),
            createdAt: now,
            updatedAt: now,
          ),
        );

    return (await getById(id))!;
  }

  /// Update editable fields. Pass only what you want to change.
  Future<void> update({
    required String id,
    String? fullName,
    String? phone,
    List<String>? tags,
    bool? isActive,
    // V2 fields (accept now, UI fills later):
    String? gender,
    String? dob,
    String? address,
    String? emergencyContact,
    String? bloodGroup,
    int? payRate,
    String? workPattern,
  }) async {
    await (_db.update(_db.members)..where((t) => t.id.equals(id))).write(
      MembersCompanion(
        fullName: fullName == null ? const Value.absent() : Value(fullName),
        phone: phone == null ? const Value.absent() : Value(phone),
        tagsJson: tags == null ? const Value.absent() : Value(tags),
        isActive: isActive == null ? const Value.absent() : Value(isActive),
        gender: gender == null ? const Value.absent() : Value(gender),
        dob: dob == null ? const Value.absent() : Value(dob),
        address: address == null ? const Value.absent() : Value(address),
        emergencyContact: emergencyContact == null
            ? const Value.absent()
            : Value(emergencyContact),
        bloodGroup: bloodGroup == null
            ? const Value.absent()
            : Value(bloodGroup),
        payRate: payRate == null ? const Value.absent() : Value(payRate),
        workPattern: workPattern == null
            ? const Value.absent()
            : Value(workPattern),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        syncState: const Value('dirty'),
      ),
    );
  }

  /// Flip active/inactive (used for "Remove from roll call" but keep history).
  Future<void> toggleActive(String id) async {
    final current = await getById(id);
    if (current == null) return;
    await (_db.update(_db.members)..where((t) => t.id.equals(id))).write(
      MembersCompanion(
        isActive: Value(!current.isActive),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        syncState: const Value('dirty'),
      ),
    );
  }

  /// Soft delete (permanent hide from lists; history preserved).
  Future<void> delete(String id) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.members)..where((t) => t.id.equals(id))).write(
      MembersCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
        syncState: const Value('deleted'),
      ),
    );
  }

  /// Count of active, non-deleted members across the whole workspace.
  /// Used by the dashboard.
  Future<int> countActiveInWorkspace(String workspaceId) async {
    final count = _db.members.id.count();
    final query = _db.selectOnly(_db.members)
      ..addColumns([count])
      ..where(
        _db.members.workspaceId.equals(workspaceId) &
            _db.members.deletedAt.isNull() &
            _db.members.isActive.equals(true),
      );
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }
}
