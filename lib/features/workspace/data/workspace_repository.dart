// lib/features/workspace/data/workspace_repository.dart
import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/uuid.dart';

/// Manages the workspace (organization) row.
/// V1 has one workspace per install; V2+ may support multiple.
class WorkspaceRepository {
  final AppDatabase _db;
  WorkspaceRepository(this._db);

  /// Returns the current workspace (earliest non-deleted), or null.
  Future<Workspace?> getCurrent() async {
    final rows =
        await (_db.select(_db.workspaces)
              ..where((t) => t.deletedAt.isNull())
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)])
              ..limit(1))
            .get();
    return rows.isEmpty ? null : rows.first;
  }

  /// True if a workspace exists (used by splash/routing checks).
  Future<bool> hasWorkspace() async => (await getCurrent()) != null;

  /// Creates the workspace AND its owner admin profile in one transaction.
  /// Call once during workspace setup. Returns the created workspace.
  Future<Workspace> createWorkspace({
    required String name,
    required String category,
    String currencyUnit = 'USD',
    String? logoPath,
    String adminName = 'Admin',
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final workspaceId = newId();
    final adminId = newId();

    await _db.transaction(() async {
      await _db
          .into(_db.workspaces)
          .insert(
            WorkspacesCompanion.insert(
              id: workspaceId,
              name: name,
              category: Value(category),
              currencyUnit: Value(currencyUnit),
              logoPath: Value(logoPath),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _db
          .into(_db.adminProfiles)
          .insert(
            AdminProfilesCompanion.insert(
              id: adminId,
              workspaceId: workspaceId,
              name: Value(adminName),
              role: const Value('owner'),
              createdAt: now,
              updatedAt: now,
            ),
          );
    });

    final created = await getCurrent();
    if (created == null) {
      throw StateError('Workspace creation failed unexpectedly.');
    }
    return created;
  }

  /// Update editable workspace fields. Pass only what you want to change.
  Future<void> updateWorkspace({
    required String id,
    String? name,
    String? category,
    String? currencyUnit,
    String? logoPath,
  }) async {
    await (_db.update(_db.workspaces)..where((t) => t.id.equals(id))).write(
      WorkspacesCompanion(
        name: name == null ? const Value.absent() : Value(name),
        category: category == null ? const Value.absent() : Value(category),
        currencyUnit: currencyUnit == null
            ? const Value.absent()
            : Value(currencyUnit),
        logoPath: logoPath == null ? const Value.absent() : Value(logoPath),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
        syncState: const Value('dirty'),
      ),
    );
  }

  /// Soft delete workspace (used by "Reset app" in settings).
  Future<void> deleteWorkspace(String id) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await _db.transaction(() async {
      await (_db.update(_db.workspaces)..where((t) => t.id.equals(id))).write(
        WorkspacesCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncState: const Value('deleted'),
        ),
      );
      await (_db.update(_db.adminProfiles)
            ..where((t) => t.workspaceId.equals(id)))
          .write(
        AdminProfilesCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
          syncState: const Value('deleted'),
        ),
      );
    });
  }
}
