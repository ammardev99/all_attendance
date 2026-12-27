
# V2 ROADMAP LOCK FILE

- Project: All Attendance (com.zicore.allattendance)

> Locked: V1 Offline MVP complete

- Next resume: V2 development (after 6 months / after 10k users)

---

## 1. WHERE WE ARE — V1 OFFLINE MVP (COMPLETE)

### 1.1 App Identity

- Name: All Attendance
- Package: `com.zicore.allattendance`
- Flutter project: `all_attendance`
- Theme seed: `#6464FF` (Indigo/Periwinkle), Material 3
- Positioning: Universal offline attendance tracker (school, tuition, shop, office, restaurant, remote team)

### 1.2 V1 Dependencies (`pubspec.yaml`)

go_router: ^14.6.2          # routing
provider: ^6.1.2            # DI / state
shared_preferences: ^2.3.3  # app settings
drift: ^2.20.0              # SQLite ORM
drift_flutter: ^0.2.0       # DB path
uuid: ^4.5.0                # UUID v4
url_launcher: ^6.3.1        # call / WhatsApp
path_provider: ^2.1.4       # backup file I/O
share_plus: ^10.1.1         # share backup
file_picker: ^8.1.4         # pick backup file

> dev_dependencies: build_runner, drift_dev, flutter_lints

## 1.3 Folder Structure (V1 as-built)

lib/
├── main.dart # DI wiring: DB, prefs, repos
├── app/
│   ├── app.dart # MaterialApp.router + theme
│   ├── router.dart # GoRouter, all V1 routes
│   └── theme/
│       ├── app_theme.dart # Material 3, #6464FF seed
│       └── theme_controller.dart # theme_mode + theme_color (SharedPrefs)
│
├── core/
│   ├── constants/app_constants.dart # PrefsKeys, AttendanceStatus, categories
│   ├── db/
│   │   ├── app_database.dart # Drift DB, ALL tables registered
│   │   ├── app_database.g.dart # generated (~12k lines)
│   │   ├── tables/
│   │   │   ├── syncable_columns.dart # id, timestamps, sync_state, meta_json
│   │   │   ├── workspace_table.dart
│   │   │   ├── admin_profile_table.dart
│   │   │   ├── groups_table.dart
│   │   │   ├── members_table.dart
│   │   │   ├── attendance_table.dart
│   │   │   ├── time_logs_table.dart # V2 dormant
│   │   │   ├── holidays_table.dart # V2 dormant
│   │   │   ├── custom_statuses_table.dart # V2 dormant
│   │   │   ├── audit_logs_table.dart # V2 dormant
│   │   │   └── sync_queue_table.dart # V3 dormant
│   │   ├── converters/
│   │   │   ├── meta_json_converter.dart # Map <-> JSON text
│   │   │   └── tags_json_converter.dart # List< String> <-> JSON text
│   │   └── migrations/README.md # upgrade policy
│   ├── prefs/prefs_service.dart # typed SharedPrefs wrapper
│   ├── utils/
│   │   ├── uuid_gen.dart
│   │   ├── meta_helper.dart # read/write meta_json keys
│   │   └── date_utils.dart # ymd, humanDate, monthYear
│   └── ...
│
├── features/
│   ├── onboarding/
│   │   ├── controller.dart
│   │   └── presentation/
│   │       ├── splash_screen.dart
│   │       └── onboarding_screen.dart
│   ├── workspace/
│   │   ├── data/workspace_repository.dart
│   │   └── presentation/workspace_setup_screen.dart
│   ├── groups/
│   │   ├── data/group_repository.dart
│   │   └── presentation/
│   │       ├── groups_list_screen.dart
│   │       ├── group_form_screen.dart
│   │       └── group_detail_screen.dart
│   ├── members/
│   │   ├── data/member_repository.dart
│   │   └── presentation/member_form_screen.dart
│   ├── attendance/
│   │   ├── data/attendance_repository.dart
│   │   └── presentation/
│   │       ├── attendance_marking_screen.dart
│   │       └── calendar_view_screen.dart
│   ├── dashboard/
│   │   └── presentation/dashboard_screen.dart
│   ├── reports/
│   │   └── presentation/member_monthly_summary_screen.dart
│   ├── backup/
│   │   └── data/backup_service.dart
│   ├── settings/
│   │   └── presentation/settings_screen.dart
│   │
│   └── [V2 STUBS — folders reserved, no code yet]
│       ├── timetracking/
│       ├── i18n/
│       ├── local_rbac/
│       ├── exports/
│       ├── reminders/
│       ├── sync/ # V3
│       └── ads/ # optional V2
│
├── shared/
│   └── widgets/
│       ├── app_button.dart
│       ├── status_chip.dart # P/A/L/H chip
│       └── empty_state.dart
│
assets/
├── images/onboarding/ # empty
└── images/logo/ # empty

### 1.4 Database Schema (V1 + ALL V2/V3 tables already created)

**Every table has these metadata columns (via `SyncableColumns` mixin):**

- `id` TEXT PK (UUID v4)
- `created_at` INTEGER (epoch ms)
- `updated_at` INTEGER (epoch ms)
- `deleted_at` INTEGER nullable (soft delete tombstone)
- `sync_state` TEXT (`'local'` | `'dirty'` | `'synced'` | `'deleted'`)
- `meta_json` TEXT (JSON map, `Map<String, dynamic>` in Dart)

**V1 ACTIVE tables:**

- `Workspaces`: `name`, `category`, `logo_path`, `currency_unit`
- `AdminProfiles`: `workspace_id`, `name`, `pin_hash`, `role`, `allowed_group_ids_json` (V2-ready)
- `Groups`: `workspace_id`, `name`, `label_preset`, `member_id_prefix`, `status`, `archived_at`
- `Members`: `workspace_id`, `group_id`, `member_code`, `full_name`, `phone`, `tags_json`, `is_active`
  - V2-ready nullable columns: `gender`, `dob`, `address`, `emergency_contact`, `blood_group`, `pay_rate`, `work_pattern`
- `Attendances`: `workspace_id`, `group_id`, `member_id`, `attendance_date` (`yyyy-mm-dd`), `status` (P/A/L/H), `note`
  - UNIQUE: `(group_id, member_id, attendance_date)`

**V2 DORMANT tables (created, no UI yet):**

- `TimeLogs`: `attendance_id`, `member_id`, `group_id`, `work_date`, `check_in`, `check_out`, `total_minutes`
- `Holidays`: `workspace_id`, `date`, `name`, `type`
- `CustomStatuses`: `workspace_id`, `code`, `label`, `color`, `counts_as_present`
- `AuditLogs`: `entity`, `entity_id`, `action`, `old_json`, `new_json`, `changed_by`, `changed_at`

**V3 DORMANT tables:**

- `SyncQueues`: `entity`, `entity_id`, `operation`, `payload_json`, `retry_count`, `last_error`

### 1.5 V1 Feature List (all shipped, tested)

- [x] Onboarding: 3-slide carousel, skip, next, get started
- [x] Splash: branded, session routing (onboarding → workspace → dashboard)
- [x] Workspace setup: name + category, idempotent (reuses existing)
- [x] Groups: list (Active + Archived tabs), create, edit, archive, unarchive
- [x] Group detail: member count, Mark Attendance button, Add Member, member list
- [x] Members: create (auto member code GRP1-001), edit, phone, tags, one-tap Call, one-tap WhatsApp, monthly report link
- [x] Attendance marking: date picker, per-member P/A/L/H chips, instant save per tap, Mark All Present FAB, live summary
- [x] Dashboard: today P/A/L/H counts (all + per group), quick actions, group cards with mini stats
- [x] Calendar: month nav, group dropdown, color-coded dots, day sheet with member statuses
- [x] Member monthly report: month nav, P/A/L/H cards, present-days-adjusted banner, daily breakdown
- [x] Settings: theme mode (auto/light/dark), accent color (6 presets), language placeholder, export backup (JSON share), import backup (file picker), reset app
- [x] Backup: export/import JSON, wipeAll

### 1.6 Patterns & Conventions (HOW WE WORK)

**DI:**

- All infra (DB, PrefsService, ThemeController, Repositories, BackupService) registered as `Provider` in `main.dart` via `MultiProvider`.
- `ThemeController` is `ChangeNotifierProvider` (watched in `app.dart`).
- Screens read via `context.read<T>()` for actions, `context.watch<T>()` for reactive UI.

**Repository pattern:**

- Stateless classes, take `AppDatabase` in constructor.
- Every `create`/`update` sets `updatedAt = now` and `syncState = 'dirty'`.
- Every `delete` uses soft delete (`deletedAt = now`, `syncState = 'deleted'`).
- Queries filter `deletedAt.isNull()` by default.
- `markAttendance` / `markAllPresent` **resurrect** soft-deleted rows to avoid unique-constraint collisions.

**Routing:**

- `GoRouter`, routes as `AppRoutes` string constants.
- Object passing via `context.push(AppRoutes.x, extra: object)`.
- Screens that receive `extra` null-check and show `_ErrorScreen`.

**Navigation patterns:**

- `context.push(...)` for forward navigation (returns on pop).
- `context.go(...)` for reset-style (splash → onboarding → dashboard).
- Screens that mutate data call `_load()` on return from push.

**Date handling:**

- Calendar-only dates as `String 'yyyy-mm-dd'` (no timezone bugs).
- Timestamps as `int` epoch ms.
- `AppDateUtils.ymd()`, `AppDateUtils.fromYmd()` helpers (renamed from `DateUtils` to avoid colliding with Flutter's `material.dart`).
- No `intl` dependency — English-only in V1.

**JSON columns:**

- `meta_json` → `Map<String, dynamic>` in Dart via `MetaJsonConverter`.
- `tags_json` → `List<String>` in Dart via `TagsJsonConverter`.
- `MetaHelper.read/write/remove` for runtime key-values.

**Widgets:**

- `AppButton` (filled / outlined / text variants, loading state).
- `StatusChip` (selected vs unselected, code-only vs full label).
- `EmptyState` (icon, title, optional subtitle, optional action).

**Naming:**

- Table class plural: `Workspaces`, `Groups`, `Members`, `Attendances`.
- Row data class singular: `Workspace`, `Group`, `Member`, `Attendance`.
- Companion: `WorkspacesCompanion`, etc.
- Repos: `XRepository`, methods return domain row objects.
- Screens: `XScreen` in `features/X/presentation/`.
- Repos: `XRepository` in `features/X/data/`.

**Schema additions policy:**

- V2 columns pre-added to V1 tables → **V2 needs ZERO migrations**.
- New tables for V2 pre-created in `app_database.dart`.
- If a NEW column is truly needed: add nullable or with-default, bump `schemaVersion`, add `MigrationStrategy.onUpgrade` case.

**State:**

- Screens use `StatefulWidget` + `setState`.
- No BLoC / Riverpod / MobX.
- Reload pattern: `_loading = true` → fetch → `_loading = false`.

**Error handling:**

- Repository throws on bad state (e.g. missing group).
- Screens `try/catch` and show `SnackBar`.
- No global error handler in V1 — add in V2 if needed.

**Testing:**

- Not in V1. Add in V2: unit tests for repos, widget tests for critical screens (attendance marking, backup round-trip).

---

## 2. WHERE WE GO — V2 OFFLINE GROWTH

### 2.1 V2 Objectives

- 10k users acquired on V1 → unlock V2 features.
- **Still offline-first** — no cloud sync, no multi-device.
- Rich member profiles, time tracking, reports, local RBAC, i18n, reminders, exports.

### 2.2 V2 Feature List (in priority order)

**Priority 1 — Member profile depth** (biggest user value)

- [ ] Extended member form: gender, DOB, address, emergency contact, blood group, pay rate, work pattern
- [ ] Update `MemberFormScreen` to add all fields
- [ ] Update `MemberRepository.update` — columns already exist, just expose them
- [ ] Show extended info in group detail member tile (expandable?)
- **V1 link:** `Members` table has ALL these columns already. `MemberRepository.update` already accepts them as optional params. Only the **form UI** is missing.

> **Priority 2 — Time tracking (check-in / check-out)**

- [ ] New `TimeTrackingRepository` (uses `TimeLogs` table)
- [ ] Attendance marking screen: add optional check-in/out buttons per member
- [ ] Auto-calculate `total_minutes` from `check_in` / `check_out`
- [ ] Show hours in member monthly report
- [ ] Time picker / "now" button UX
- **V1 link:** `TimeLogs` table exists with all needed columns. `Attendances` has no `hours` column — derive from `TimeLogs` join in reports, or denormalize by adding `total_minutes` to `Attendances` (bump `schemaVersion` if denormalizing).

> **Priority 3 — Holidays + Custom statuses**

- [ ] New `HolidayRepository` (uses `Holidays` table)
- [ ] Settings screen: "Holidays" management
- [ ] Attendance marking: exclude holidays from "absent" counts
- [ ] New `CustomStatusRepository` (uses `CustomStatuses` table)
- [ ] Settings: add/edit custom statuses (LATE, WFH, OT, etc.)
- [ ] Attendance marking: show built-in P/A/L/H + custom codes
- [ ] StatusChip refactor to accept custom codes/colors
- **V1 link:** Both tables exist. `AttendanceStatus` enum in `app_constants.dart` is hardcoded P/A/L/H — extend it to support custom statuses loaded from DB, or make StatusChip take raw `{code, label, color}` instead of the enum.

> **Priority 4 — Enhanced analytics**

- [ ] New all-groups analytics page (trend charts? optional)
- [ ] Per-group monthly report (all members at once, sortable)
- [ ] Present-days-adjusted leaderboard / summary
- **V1 link:** `AttendanceRepository.getDateCounts` already supports `groupId == null` for workspace-wide counts. `getMonthlySummary` is per-member — add `getGroupMonthlySummary`.

> **Priority 5 — Local RBAC (multi-admin on same device)**

- [ ] New `LocalAdminRepository` (uses `AdminProfiles` table)
- [ ] Settings: "Admins" management (add/edit/PIN)
- [ ] PIN gate on app open (uses `flutter_secure_storage`)
- [ ] Per-admin allowed group list (uses `allowedGroupIdsJson`)
- [ ] Enforce: sub-admin sees only assigned groups in lists/attendance
- [ ] Current admin switcher on dashboard
- **V1 link:** `AdminProfiles` table already has `allowed_group_ids_json`. `PrefsService` has `pinEnabled` flag. Need to add `flutter_secure_storage` dependency + PIN setup flow.

> **Priority 6 — Audit log**

- [ ] New `AuditRepository` (uses `AuditLogs` table)
- [ ] Log every attendance edit, member create/update/delete, group archive
- [ ] Settings: view audit log (filter by entity type)
- **V1 link:** `AuditLogs` table exists. Hook into existing repo write methods — every `create`/`update`/`delete` should call `AuditRepository.log(...)` inside the same transaction.

> **Priority 7 — i18n + RTL**

- [ ] Add `flutter_localizations` + `intl` to pubspec
- [ ] Create `lib/l10n/` with ARB files: en, ur, ar, hi, es
- [ ] Replace all hardcoded strings with `AppLocalizations.of(context).x`
- [ ] Settings: language picker (updates `PrefsService.setLanguage`)
- [ ] Wrap `MaterialApp.router` with `supportedLocales` + `localizationsDelegates`
- [ ] RTL test: Arabic/Urdu screens must flip correctly
- **V1 link:** `PrefsService.language` exists. Language card in settings currently shows "coming in V2" snackbar — replace with real picker. All strings are currently English-hardcoded.

> **Priority 8 — Local reminders**

- [ ] Add `flutter_local_notifications` dependency
- [ ] Reminder per group: daily at HH:MM
- [ ] Settings: reminders list (add/edit/delete)
- [ ] Schedule via `zonedSchedule`, cancel on group archive
- **V1 link:** None — fully new. Store reminder configs in SharedPrefs as JSON list, or add `Reminders` table if you want DB queries later.

> **Priority 9 — Exports (PDF + CSV)**

- [ ] Add `pdf` + `printing` + `csv` + `path_provider` dependencies
- [ ] Member monthly report → PDF (logo, header, table)
- [ ] Group monthly report → CSV (all members × days)
- [ ] Share PDF via `share_plus`
- [ ] WhatsApp shareable summary card (image via `screenshot` pkg)
- **V1 link:** `BackupService` proves the "generate file → share" pattern. Copy that approach for PDF/CSV. `MemberMonthlySummaryScreen` is the primary export source.

> **Priority 10 — Auto salary / fee estimation**

- [ ] Add `presentDays` / `totalHours` computation service
- [ ] Member report: show "Estimated salary = presentDays × rate"
- [ ] Settings: per-workspace currency symbol (already have `currency_unit`)
- **V1 link:** `Members.pay_rate` (int, minor units) exists. `MonthlySummary.presentDays` exists in `AttendanceRepository`. Add a `SalaryCalculator` util. V2's time tracking gives hours-based calc too.

**Priority 11 — QR kiosk mode** (optional, low priority)

- [ ] Add `mobile_scanner` dependency
- [ ] Kiosk screen: camera scans member QR → marks Present
- [ ] Member QR generator (printable)
- **V1 link:** None — fully new. Use `Attendances` table for write.

**Priority 12 — Leave requests** (optional)

- [ ] New `LeaveRequests` table (needs schema bump)
- [ ] Kiosk: member submits leave request
- [ ] Admin approves/rejects → auto-marks L
- **V1 link:** None — needs a `LeaveRequests` table added.

**Priority 13 — CSV bulk import** (optional)

- [ ] Group detail: "Import members" via CSV
- [ ] Format: name, phone, tags
- **V1 link:** `MemberRepository.create` already exists. Loop it.

**Priority 14 — Ads** (optional, only if allowing internet)

- [ ] Add `google_mobile_ads` dependency
- [ ] Banner on dashboard/groups list (never block attendance button)
- [ ] Interstitial capped: 1/session after save or archive
- **V1 link:** Fully new. Gate behind a `V1_NO_ADS` build flag so your 10k users on V1 don't suddenly get ads after update without warning.

### 2.3 V2 Non-Goals (deferred to V3)

- Cloud sync / multi-device
- Online auth (email/OTP)
- Real push notifications (FCM)
- GPS / geofence check-in
- Member self-service portal (web)
- ERP / payroll integrations
- Cross-device RBAC

---

## 3. HOW V2 PLUGS INTO V1 (file-by-file map)

| V2 Feature | V1 File to Extend | V1 Hook Already Present |
| :--- | :--- | :--- |
| Extended member profile | `member_form_screen.dart` | Form fields + repo `update(...)` params |
| Time tracking | `attendance_marking_screen.dart` + new repo | `TimeLogs` table |
| Holidays | `attendance_marking_screen.dart` + new repo | `Holidays` table |
| Custom statuses | `app_constants.dart` + `status_chip.dart` + new repo | `CustomStatuses` table |
| Enhanced analytics | `dashboard_screen.dart` + new analytics screen | `getDateCounts(groupId: null)` |
| Local RBAC | `settings_screen.dart` + new repo + PIN flow | `AdminProfiles.allowedGroupIdsJson`, `PrefsService.pinEnabled` |
| Audit log | All repos (hook write) + settings viewer | `AuditLogs` table |
| i18n / RTL | All screens + `app.dart` | `PrefsService.language` |
| Reminders | `settings_screen.dart` + new service | None |
| Exports PDF/CSV | `member_monthly_summary_screen.dart` | `BackupService` pattern |
| Salary calc | `member_monthly_summary_screen.dart` | `Members.payRate`, `MonthlySummary.presentDays` |
| QR kiosk | New screen + route | `Attendances` table |
| Leave requests | New table + screen | None — schema bump needed |
| Ads | `dashboard_screen.dart`, `groups_list_screen.dart` | None |

---

## 4. V2 SCHEMA CHANGES (mostly ZERO)

**Already in V1 (NO migration needed):**

- `Members` V2 columns: `gender`, `dob`, `address`, `emergency_contact`, `blood_group`, `pay_rate`, `work_pattern`
- `AdminProfiles`: `allowed_group_ids_json`
- Tables: `TimeLogs`, `Holidays`, `CustomStatuses`, `AuditLogs`

**New tables needed in V2 (add + bump `schemaVersion`):**

- `LeaveRequests` (only if you build leave requests)
- `Reminders` (if you want DB-driven reminders; else SharedPrefs)

**Columns likely to add in V2:**

- `Attendances.total_minutes` (optional denormalization for fast monthly hour totals) — add as nullable int, default null.
- `Groups.reminder_enabled` / `reminder_time` (optional, if not in SharedPrefs)
- `Members.qr_code` (if QR kiosk; could be derived from id)

**Migration strategy when you add a column:**

@override
int get schemaVersion => 2; // bump from 1

@override
MigrationStrategy get migration => MigrationStrategy(
  onCreate: (m) => m.createAll(),
  onUpgrade: (m, from, to) async {
    if (from < 2) {
      await m.addColumn(attendances, attendances.totalMinutes);
    }
  },
);

Remember to run `dart run build_runner build --delete-conflicting-outputs` after every schema change.

---

## 5. V3 ONLINE SYNC (do NOT start until 10k users on V1/V2)

### 5.1 Sync Architecture (planned)

- Backend: Laravel + MySQL (recommended over Firebase at scale)
- Sync flow:
  - Every repo write enqueues a `SyncQueues` row (already have table)
  - Sync worker pulls `SyncQueues` where `sync_state != 'synced'`
  - POST batch → Laravel `/api/sync` → returns server `updated_at`
  - Mark row synced, delete queue entry
  - Pull: GET `/api/sync?since=<last_sync_at>` → merge
- Conflict resolution: last-write-wins by `updated_at` (V1 default)
- Auth: Email/password + JWT (or Laravel Sanctum)
- Multi-device: `WorkspaceId` becomes cloud `organization_id`
- Backup: Cloud auto-backup replaces local JSON export as default

### 5.2 V3 Tables (already in V1 schema)

- `SyncQueues` — outbound change queue (`entity`, `operation`, `payload`)
- Need to add: `Devices`, `ConflictLog`, `CloudAccountLink`

### 5.3 V3 New Features

- Cloud sync + multi-device
- Real push notifications (FCM) replacing local reminders
- Member self-service portal (web)
- QR check-in kiosk (online)
- GPS / geofence check-in
- ERP / payroll CSV exports
- Cloud backup to Google Drive (in addition to sync)
- Custom branding on PDF exports (workspace logo — already have `Workspace.logo_path`, upload it to cloud)

### 5.4 V3 Migration from V2

- No forced migration — V1/V2 data stays local until user opts in
- "Sign in to sync" flow pushes existing local data to cloud
- `sync_state` on V1/V2 rows becomes meaningful (currently always `'local'` or `'dirty'`; becomes `'synced'` after first push)

---

## 6. KEY DECISIONS LOG (why we chose X)

| Decision | Choice | Why |
| :--- | :--- | :--- |
| DB engine | Drift (SQLite) | Type-safe, migrations, joins, sync-ready |
| App settings | SharedPreferences | Simple, synchronous-ish, no schema |
| PIN storage | `flutter_secure_storage` (V2) | Secure, not in SharedPrefs |
| Routing | GoRouter | Declarative, deep-link friendly |
| State mgmt | Provider + setState | Simple, no BLoC overhead |
| IDs | UUID v4 text | Sync-friendly, no auto-increment conflicts |
| Soft delete | `deleted_at` tombstone | Preserves history, sync-safe |
| Date storage | `yyyy-mm-dd` text | No timezone bugs, range queries easy |
| Timestamp storage | int epoch ms | Sortable, cheap |
| JSON in columns | Converter → Dart Map/List | Runtime keys without migrations |
| V2 tables pre-created | Yes | Zero migration for V2 |
| V2 columns pre-added | Yes (nullable) | Zero migration for V2 |
| Ads | Deferred (V2 optional) | Offline-first mission; don't surprise 10k users |
| Backend (V3) | Laravel + MySQL | Cheaper than Firebase at attendance volume |
| i18n | ARB + `flutter_localizations` | Standard, RTL support |
| Time tracking | Separate `TimeLogs` table | Keeps `Attendances` clean, adds optional join |

---

## 7. V1 TESTED FLOWS (retest these after V2 work)

- [ ] Fresh install → splash → onboarding → workspace → dashboard
- [ ] Create group → add member → mark P/A/L/H → dashboard updates
- [ ] Mark All Present → all statuses become P, snackbar confirms
- [ ] Calendar → tap day → bottom sheet shows member statuses
- [ ] Group detail → member tile → report icon → monthly summary
- [ ] Settings → change theme mode → instant apply
- [ ] Settings → change accent color → instant apply
- [ ] Settings → export backup → share file → import → data restored
- [ ] Settings → reset app → returns to onboarding
- [ ] Kill and reopen → splash → dashboard (`workspace_id` persisted)
- [ ] Archive group → hidden from Active tab, visible in Archived
- [ ] Call / WhatsApp buttons → launch external apps (real device)

---

## 8. KNOWN V1 LIMITATIONS (documented, not bugs)

- No undo after reset app (user must confirm dialog)
- No multi-select in attendance marking (tap one status at a time)
- Calendar only shows active members' data (not archived groups)
- Backup JSON is full-replace, not merge
- No PIN lock on app open (V2 RBAC will add)
- Language card in settings is a placeholder (V2 i18n)
- All text is English-only
- No hours tracking yet (V2)
- No salary calculation yet (V2)
- No PDF/CSV export yet (V2)
- No push notifications yet (V3 — V2 has local reminders)
- No cloud sync yet (V3)

---

## 9. WHEN RESUMING AFTER 6 MONTHS

**Step 1 — Verify V1 still builds:**

cd all_attendance
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter run

**Step 2 — Run the V1 test flows (§7) before touching anything.**

**Step 3 — Pick V2 Priority 1 and start:**

- Open `lib/features/members/presentation/member_form_screen.dart`
- Open `lib/features/members/data/member_repository.dart`
- Add the 7 V2 fields to the form (columns already exist)
- Run `flutter analyze` and test on a real device

**Step 4 — Track progress:**

- Copy this file → `V2_PROGRESS.md`
- Move completed checkboxes from §2.2 to a "Done" section
- Keep both files updated

**Step 5 — Only after V2 complete and 10k users:**

- Copy this file → `V3_ROADMAP_LOCK.md`
- Start with `SyncQueues` worker + Laravel API skeleton

---

## 10. QUICK REFERENCE

**Generate Drift code after schema change:**

> dart run build_runner build --delete-conflicting-outputs

**Clear build cache (when weird errors):**

flutter clean
flutter pub get

**Check issues:**

flutter analyze

**Where to add new repo:**

- Create `lib/features/<module>/data/<name>_repository.dart`
- Add `Provider` in `main.dart` under `MultiProvider`
- Read via `context.read<NameRepository>()` in screens

**Where to add new screen:**

- Create `lib/features/<module>/presentation/<name>_screen.dart`
- Add route constant in `AppRoutes`
- Add `GoRoute` in `createRouter()` in `app/router.dart`

**Where to add new table:**

- Create `lib/core/db/tables/<name>_table.dart`
- Mix in `SyncableColumns`
- Add to `@DriftDatabase(tables: [...])` in `app_database.dart`
- Bump `schemaVersion` + add `MigrationStrategy.onUpgrade` case
- Run `build_runner`

---

> **END OF V1 HANDOFF — V2 READY TO START WHEN USER BASE HITS 10K OR AFTER 6 MONTHS**

- **Last updated:** December 27, 2026
- **Version locked:** V1.0.0 (Offline MVP)
- **Approved by:** Ammar Shafiq (`AmmarDev99`)

When you're ready to commit and tag V1 in PowerShell:

powershell
git add V2_ROADMAP_LOCK.md
git commit -m "docs: add V2_ROADMAP_LOCK.md for V1.0.0 offline MVP"
git tag v1.0.0-offline-mvp
git push origin main --tags
