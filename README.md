# All Attendance

**All Attendance** is an offline-first, cross-industry attendance, roster, and time-tracking mobile application built with **Flutter**. Designed with neutral, modular terminology, it works seamlessly for **schools, home tuition, retail shops, restaurants, offices, and remote teams**.

- **App Name:** All Attendance
- **Package Name:** `com.zicore.allattendance` *(working)*
- **Primary Theme Color:** `#6464FF` (Indigo / Periwinkle)
- **Local Database:** Drift (SQLite) — `all_attendance.db`

---

> Track attendance, shifts & rosters for schools, shops, offices, and teams. (75 characters)

All Attendance is a fast, simple, and industry-agnostic attendance and roster tracker built to work anywhere—without rigid HR or school jargon.

Whether you manage a school class, home tuition batch, retail shop, restaurant shift, corporate office, or remote team, All Attendance adapts to your workflow. Create multiple groups, add members with custom tags, mark daily attendance in seconds, and track monthly reports—all offline-first right on your device.

KEY FEATURES

• Multi-Group Management
Create and organize unlimited independent groups (Classes, Shifts, Teams, Batches). Archive closed groups anytime to keep your active dashboard clean while preserving historical records.

• Fast Daily Attendance (P / A / L / H)
Mark attendance effortlessly with four universal statuses: Present (P), Absent (A), Leave (L), and Half-Day (H). Use the quick "Mark All Present" option to complete roll call in seconds.

• Rich Member Profiles
Store everything you need in one place:
– Unique Group-Scoped Member IDs (e.g., GRP-001)
– Flexible Tags / Labels (e.g., Staff, Student, Waiter, Intern, Manager)
– One-tap Call & WhatsApp quick actions
– Optional details: Gender, Date of Birth, Address, Emergency Contact, Blood Group
– Work Pattern / Shift Type & Pay/Fee Rate tracking

• Time Tracking & Session Logs
Log Check-In and Check-Out timestamps to automatically calculate daily and monthly working or session hours.

• Interactive Calendar View
View color-coded monthly attendance grids for any group or individual member for quick historical lookup and edits.

• Clear Analytics & Reports
– Global overview across all active groups
– Group-wise breakdowns (active and archived)
– Member-wise monthly summaries showing total Present Days and accumulated hours

• Offline-First & Fast
Powered by a local SQLite database for instant performance even without an internet connection.

Built for:
• Schools, Academies & Home Tutors
• Shops, Retail Stores & Restaurants
• Offices, Field Crews & Remote Teams

Download All Attendance and simplify how you track every group, every day.

## Core Architecture & Modules

The codebase is organized into decoupled, scalable modules:

1. **Identity & Access (`auth` / `onboarding`)**
   - Splash screen, 3-slide onboarding walkthrough, Sign Up, Login, Forgot Password.
2. **Workspace & Profile (`workspace`)**
   - Organization profile setup (name, logo, category preset, timezone) and app settings.
3. **Group Management (`groups`)**
   - Multi-group creation, editing, archiving/closing groups, shift patterns, and group-scoped Member ID prefixes.
4. **Member Directory (`members`)**
   - Member profiles, custom tags/labels, quick-action Call & WhatsApp integration, emergency/medical info, and pay/fee rate fields.
5. **Attendance & Time Tracking (`attendance`)**
   - Daily bulk marking (`P` / `A` / `L` / `H`), Check-In / Check-Out session logs, and color-coded Calendar View.
6. **Analytics & Reporting (`reports`)**
   - Global dashboard across all active groups, group-wise summaries, and member-wise monthly present-day & hour reports.

---

## Generic Terminology Standard

| Domain-Specific Term | Global Term Used in App |
| :--- | :--- |
| Company Profile | **Organization / Workspace** |
| Room / Class / Team | **Group** |
| Staff / Students / Peers | **Members** |
| Position / Role | **Tags / Labels** |
| Salary Amount | **Pay Rate / Fee Rate** |
| Working Hours | **Session Duration / Time Logs** |
| P / A / L / H | **Present / Absent / Leave / Half-Day** |
| Group Closed | **Archived Group** |

---

## Tech Stack & Data Layer

- **Framework:** Flutter (Dart), Material 3, Edge-to-Edge UI
- **Local Database:** **Drift** (`drift` + `drift_flutter`) backed by SQLite (`all_attendance.db`)
  - Chosen for relational integrity (`workspaces` → `groups` → `members` → `attendance_logs` / `time_logs`), fast SQL aggregations (`GROUP BY` / `SUM`) for monthly reports, typed migrations, and reactive streams.
- **Preferences:** `shared_preferences` (lightweight UI flags only: theme, onboarding status, last selected group)
- **Secure Storage:** `flutter_secure_storage` (auth tokens & session secrets)
- **Sync-Ready Design:** Uses UUID/ULID primary keys, `updated_at`, `deleted_at` (soft delete), and a local `sync_outbox` pattern for future backend integration (**Laravel SQL**, **Node.js**, or **Firebase**).

---

## Product Roadmap

### MVP (Core Loop)

- Splash, Onboarding & Auth (Sign Up, Login, Forgot Password)
- Basic Workspace setup & Multi-Group creation/archiving
- Lean Member profiles (Name, Group-scoped ID, Phone with Call/WhatsApp, Tags)
- Daily P/A/L/H bulk marking + "Mark All Present"
- Basic Calendar View & monthly Present/Absent summary

### V1 (Full Utility & Monetization Foundation)

- Extended Member profiles (Gender, DOB, Address, Emergency Contact, Blood Group, Pay/Fee Rate, Work Pattern)
- Check-In / Check-Out time logs with auto-calculated session hours
- Global, Group-wise, and Member-wise monthly analytics
- Ad-supported Free Tier (Banner + capped Interstitial) & basic Pro Tier (Ad-Free, unlimited Groups/Members)

### V2 (Automation, Exports & Localization)

- Push/Local attendance reminders
- Multi-language support (i18n) with RTL layout
- One-tap PDF / CSV / Excel exports & WhatsApp summary sharing
- Auto-calculated estimated salary/wage/fee totals
- Custom statuses (Late, Remote, Overtime) & Holiday calendar
- Automated cloud sync & manual backup

### V3 (Teams & B2B Scale)

- Multi-Admin & Role-Based Access Control (RBAC)
- QR Code check-in kiosk & optional GPS/Geofenced check-in
- Leave requests & edit audit logs
- Custom branding on exported reports (White-Label Pro)

---

## Getting Started

```bash
# Install dependencies
flutter pub get

# Generate Drift database code
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
