// lib/features/backup/data/backup_service.dart
import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';

/// V1 backup = JSON string covering the 5 live V1 tables.
/// V2 will add timeLogs / holidays / customStatuses / auditLogs.
/// V3 will add syncQueues.
///
/// The service works on JSON **strings** so the UI can:
///   - save to a file (path_provider)
///   - share via share_plus (WhatsApp / email / Drive)
///   - read from a picked file (file_picker)
///   - paste/import from clipboard
class BackupService {
  final AppDatabase _db;
  BackupService(this._db);

  static const int backupFormatVersion = 1;

  // ── Export ─────────────────────────────────────────────────

  /// Returns a pretty JSON string of all live V1 data.
  Future<String> exportToJson() async {
    final workspaces = await _db.select(_db.workspaces).get();
    final admins = await _db.select(_db.adminProfiles).get();
    final groups = await _db.select(_db.groups).get();
    final members = await _db.select(_db.members).get();
    final attendances = await _db.select(_db.attendances).get();

    final payload = {
      'version': backupFormatVersion,
      'exported_at': DateTime.now().millisecondsSinceEpoch,
      'data': {
        'workspaces': workspaces.map(_workspaceToMap).toList(),
        'admin_profiles': admins.map(_adminToMap).toList(),
        'groups': groups.map(_groupToMap).toList(),
        'members': members.map(_memberToMap).toList(),
        'attendances': attendances.map(_attendanceToMap).toList(),
      },
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  // ── Import ─────────────────────────────────────────────────

  /// Replaces ALL local V1 data with the contents of [jsonString].
  /// Runs inside a transaction — if anything fails, nothing is changed.
  Future<void> importFromJson(String jsonString) async {
    final decoded = jsonDecode(jsonString);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('Backup is not a valid JSON object.');
    }

    final version = decoded['version'];
    if (version is! int || version > backupFormatVersion) {
      throw FormatException(
        'Unsupported backup version: $version '
        '(this app supports up to $backupFormatVersion).',
      );
    }

    final data = decoded['data'];
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Backup is missing "data".');
    }

    final workspaces = _asList(data['workspaces']);
    final admins = _asList(data['admin_profiles']);
    final groups = _asList(data['groups']);
    final members = _asList(data['members']);
    final attendances = _asList(data['attendances']);

    await _db.transaction(() async {
      // Delete in reverse dependency order
      await _db.delete(_db.attendances).go();
      await _db.delete(_db.members).go();
      await _db.delete(_db.groups).go();
      await _db.delete(_db.adminProfiles).go();
      await _db.delete(_db.workspaces).go();

      // Insert in dependency order
      for (final m in workspaces) {
        await _db
            .into(_db.workspaces)
            .insert(_workspaceFromMap(m as Map<String, dynamic>));
      }
      for (final m in admins) {
        await _db
            .into(_db.adminProfiles)
            .insert(_adminFromMap(m as Map<String, dynamic>));
      }
      for (final m in groups) {
        await _db
            .into(_db.groups)
            .insert(_groupFromMap(m as Map<String, dynamic>));
      }
      for (final m in members) {
        await _db
            .into(_db.members)
            .insert(_memberFromMap(m as Map<String, dynamic>));
      }
      for (final m in attendances) {
        await _db
            .into(_db.attendances)
            .insert(_attendanceFromMap(m as Map<String, dynamic>));
      }
    });
  }

  // ── Serializers: row → map ─────────────────────────────────

  Map<String, dynamic> _commonToMap({
    required String id,
    required int createdAt,
    required int updatedAt,
    required int? deletedAt,
    required String syncState,
    required Map<String, dynamic> metaJson,
  }) {
    return {
      'id': id,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'sync_state': syncState,
      'meta_json': metaJson,
    };
  }

  Map<String, dynamic> _workspaceToMap(Workspace w) => {
    ..._commonToMap(
      id: w.id,
      createdAt: w.createdAt,
      updatedAt: w.updatedAt,
      deletedAt: w.deletedAt,
      syncState: w.syncState,
      metaJson: w.metaJson,
    ),
    'name': w.name,
    'category': w.category,
    'logo_path': w.logoPath,
    'currency_unit': w.currencyUnit,
  };

  Map<String, dynamic> _adminToMap(AdminProfile a) => {
    ..._commonToMap(
      id: a.id,
      createdAt: a.createdAt,
      updatedAt: a.updatedAt,
      deletedAt: a.deletedAt,
      syncState: a.syncState,
      metaJson: a.metaJson,
    ),
    'workspace_id': a.workspaceId,
    'name': a.name,
    'pin_hash': a.pinHash,
    'role': a.role,
    'allowed_group_ids_json': a.allowedGroupIdsJson,
  };

  Map<String, dynamic> _groupToMap(Group g) => {
    ..._commonToMap(
      id: g.id,
      createdAt: g.createdAt,
      updatedAt: g.updatedAt,
      deletedAt: g.deletedAt,
      syncState: g.syncState,
      metaJson: g.metaJson,
    ),
    'workspace_id': g.workspaceId,
    'name': g.name,
    'label_preset': g.labelPreset,
    'member_id_prefix': g.memberIdPrefix,
    'status': g.status,
    'archived_at': g.archivedAt,
  };

  Map<String, dynamic> _memberToMap(Member m) => {
    ..._commonToMap(
      id: m.id,
      createdAt: m.createdAt,
      updatedAt: m.updatedAt,
      deletedAt: m.deletedAt,
      syncState: m.syncState,
      metaJson: m.metaJson,
    ),
    'workspace_id': m.workspaceId,
    'group_id': m.groupId,
    'member_code': m.memberCode,
    'full_name': m.fullName,
    'phone': m.phone,
    'tags_json': m.tagsJson,
    'is_active': m.isActive,
    'gender': m.gender,
    'dob': m.dob,
    'address': m.address,
    'emergency_contact': m.emergencyContact,
    'blood_group': m.bloodGroup,
    'pay_rate': m.payRate,
    'work_pattern': m.workPattern,
  };

  Map<String, dynamic> _attendanceToMap(Attendance a) => {
    ..._commonToMap(
      id: a.id,
      createdAt: a.createdAt,
      updatedAt: a.updatedAt,
      deletedAt: a.deletedAt,
      syncState: a.syncState,
      metaJson: a.metaJson,
    ),
    'workspace_id': a.workspaceId,
    'group_id': a.groupId,
    'member_id': a.memberId,
    'attendance_date': a.attendanceDate,
    'status': a.status,
    'note': a.note,
  };

  // ── Deserializers: map → companion ─────────────────────────

  Map<String, dynamic> _metaFrom(dynamic v) {
    if (v is Map) return Map<String, dynamic>.from(v);
    return {};
  }

  List<String> _tagsFrom(dynamic v) {
    if (v is List) return v.map((e) => e.toString()).toList();
    return const [];
  }

  WorkspacesCompanion _workspaceFromMap(Map<String, dynamic> m) {
    return WorkspacesCompanion.insert(
      id: m['id'] as String,
      name: m['name'] as String,
      category: Value(m['category'] as String? ?? 'other'),
      logoPath: Value(m['logo_path'] as String?),
      currencyUnit: Value(m['currency_unit'] as String? ?? 'USD'),
      createdAt: m['created_at'] as int,
      updatedAt: m['updated_at'] as int,
      deletedAt: Value(m['deleted_at'] as int?),
      syncState: Value(m['sync_state'] as String? ?? 'local'),
      metaJson: Value(_metaFrom(m['meta_json'])),
    );
  }

  AdminProfilesCompanion _adminFromMap(Map<String, dynamic> m) {
    return AdminProfilesCompanion.insert(
      id: m['id'] as String,
      workspaceId: m['workspace_id'] as String,
      name: Value(m['name'] as String? ?? 'Admin'),
      pinHash: Value(m['pin_hash'] as String?),
      role: Value(m['role'] as String? ?? 'owner'),
      allowedGroupIdsJson: Value(m['allowed_group_ids_json'] as String?),
      createdAt: m['created_at'] as int,
      updatedAt: m['updated_at'] as int,
      deletedAt: Value(m['deleted_at'] as int?),
      syncState: Value(m['sync_state'] as String? ?? 'local'),
      metaJson: Value(_metaFrom(m['meta_json'])),
    );
  }

  GroupsCompanion _groupFromMap(Map<String, dynamic> m) {
    return GroupsCompanion.insert(
      id: m['id'] as String,
      workspaceId: m['workspace_id'] as String,
      name: m['name'] as String,
      labelPreset: Value(m['label_preset'] as String? ?? 'group'),
      memberIdPrefix: m['member_id_prefix'] as String,
      status: Value(m['status'] as String? ?? 'active'),
      archivedAt: Value(m['archived_at'] as int?),
      createdAt: m['created_at'] as int,
      updatedAt: m['updated_at'] as int,
      deletedAt: Value(m['deleted_at'] as int?),
      syncState: Value(m['sync_state'] as String? ?? 'local'),
      metaJson: Value(_metaFrom(m['meta_json'])),
    );
  }

  MembersCompanion _memberFromMap(Map<String, dynamic> m) {
    return MembersCompanion.insert(
      id: m['id'] as String,
      workspaceId: m['workspace_id'] as String,
      groupId: m['group_id'] as String,
      memberCode: m['member_code'] as String,
      fullName: m['full_name'] as String,
      phone: Value(m['phone'] as String?),
      tagsJson: Value(_tagsFrom(m['tags_json'])),
      isActive: Value(m['is_active'] as bool? ?? true),
      gender: Value(m['gender'] as String?),
      dob: Value(m['dob'] as String?),
      address: Value(m['address'] as String?),
      emergencyContact: Value(m['emergency_contact'] as String?),
      bloodGroup: Value(m['blood_group'] as String?),
      payRate: Value(m['pay_rate'] as int?),
      workPattern: Value(m['work_pattern'] as String?),
      createdAt: m['created_at'] as int,
      updatedAt: m['updated_at'] as int,
      deletedAt: Value(m['deleted_at'] as int?),
      syncState: Value(m['sync_state'] as String? ?? 'local'),
      metaJson: Value(_metaFrom(m['meta_json'])),
    );
  }

  AttendancesCompanion _attendanceFromMap(Map<String, dynamic> m) {
    return AttendancesCompanion.insert(
      id: m['id'] as String,
      workspaceId: m['workspace_id'] as String,
      groupId: m['group_id'] as String,
      memberId: m['member_id'] as String,
      attendanceDate: m['attendance_date'] as String,
      status: m['status'] as String,
      note: Value(m['note'] as String?),
      createdAt: m['created_at'] as int,
      updatedAt: m['updated_at'] as int,
      deletedAt: Value(m['deleted_at'] as int?),
      syncState: Value(m['sync_state'] as String? ?? 'local'),
      metaJson: Value(_metaFrom(m['meta_json'])),
    );
  }

  List<dynamic> _asList(dynamic v) {
    if (v is List) return v;
    return const [];
  }

  /// Deletes ALL local data. Used by "Reset app" in settings.
  /// Order respects foreign keys (children before parents).
  Future<void> wipeAll() async {
    await _db.transaction(() async {
      await _db.delete(_db.attendances).go();
      await _db.delete(_db.members).go();
      await _db.delete(_db.groups).go();
      await _db.delete(_db.adminProfiles).go();
      await _db.delete(_db.workspaces).go();
    });
  }
}
