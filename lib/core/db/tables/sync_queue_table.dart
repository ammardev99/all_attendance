// lib/core/db/tables/sync_queue_table.dart
// V3 table — defined in V1 schema so V3 needs no migration. No UI until V3.
import 'package:drift/drift.dart';

import 'syncable_columns.dart';

/// Outbound sync queue. Each local change is enqueued, then pushed to
/// Laravel/Node API in V3. Deleted after successful sync.
/// Row data class: `SyncQueue`.
class SyncQueues extends Table with SyncableColumns {
  TextColumn get entity => text()(); // 'attendance' | 'member' | ...
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // insert | update | delete
  TextColumn get payloadJson => text()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
}