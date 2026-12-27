// lib/core/db/tables/admin_profile_table.dart
import 'package:drift/drift.dart';

import 'syncable_columns.dart';
import 'workspace_table.dart';

/// Admin profile stored locally. V1 = single admin, V2 = multiple with RBAC.
/// Row data class: `AdminProfile`.
class AdminProfiles extends Table with SyncableColumns {
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get name => text().withDefault(const Constant('Admin'))();
  TextColumn get pinHash => text().nullable()(); // flutter_secure_storage in V1
  TextColumn get role =>
      text().withDefault(const Constant('owner'))(); // owner|admin|sub-admin

  // V2-ready (nullable, unused in V1): JSON array of allowed group IDs.
  // null = all groups.
  TextColumn get allowedGroupIdsJson => text().nullable()();
}