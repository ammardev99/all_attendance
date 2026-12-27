# Database Migrations READMEv1.md

## Current state

- `schemaVersion = 1` (V1 Offline MVP)
- **All V1 + V2 + V3 tables are already created** in `app_database.dart`.
- **All V2 columns are already present** on `Members` and `AdminProfiles` (nullable, unused in V1).

## V2 plan

- **No migration needed.**
- V2 work is purely UI + repository code that fills the V2 columns and uses
  `TimeLogs`, `Holidays`, `CustomStatuses`, `AuditLogs`.

## V3 plan

- Sync engine uses `SyncQueues` (already defined).
- New columns (if any) require bumping `schemaVersion` to 2 and adding
  a `MigrationStrategy`:

```dart
@override
MigrationStrategy get migration => MigrationStrategy(
  onCreate: (m) async {
    await m.createAll();
  },
  onUpgrade: (m, from, to) async {
    // if (from < 2) {
    //   await m.addColumn(groups, groups.someNewColumn);
    // }
  },
);
