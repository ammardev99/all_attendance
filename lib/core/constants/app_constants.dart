// lib/core/constants/app_constants.dart
import 'package:flutter/material.dart';

class PrefsKeys {
  static const onboardingDone = 'onboarding_done';
  static const workspaceId = 'workspace_id';
  static const themeMode = 'theme_mode';
  static const themeColor = 'theme_color';
  static const language = 'language';
  static const pinEnabled = 'pin_enabled';
}

class AppInfo {
  static const name = 'All Attendance';
  static const tagline = 'Attendance made simple';
}

enum AttendanceStatus {
  present('P', 'Present', Color(0xFF2E7D32)),
  absent('A', 'Absent', Color(0xFFC62828)),
  leave('L', 'Leave', Color(0xFFF9A825)),
  halfDay('H', 'Half-Day', Color(0xFF1976A2));

  final String code;
  final String label;
  final Color color;

  const AttendanceStatus(this.code, this.label, this.color);

  static AttendanceStatus fromCode(String code) {
    return AttendanceStatus.values.firstWhere(
      (s) => s.code == code,
      orElse: () => AttendanceStatus.present,
    );
  }
}

// ── NEW in this batch ─────────────────────────────────────────

typedef WorkspaceCategory = ({String key, String label, IconData icon});

class WorkspaceCategories {
  static const List<WorkspaceCategory> values = [
    (key: 'school', label: 'School', icon: Icons.school_rounded),
    (key: 'tuition', label: 'Home Tuition', icon: Icons.menu_book_rounded),
    (key: 'shop', label: 'Shop', icon: Icons.store_rounded),
    (key: 'office', label: 'Office', icon: Icons.business_rounded),
    (key: 'restaurant', label: 'Restaurant', icon: Icons.restaurant_rounded),
    (key: 'remote', label: 'Remote Team', icon: Icons.laptop_rounded),
    (key: 'other', label: 'Other', icon: Icons.more_horiz_rounded),
  ];

  static WorkspaceCategory byKey(String key) {
    return values.firstWhere((c) => c.key == key, orElse: () => values.last);
  }
}

typedef GroupLabelPreset = ({String key, String label});

class GroupLabelPresets {
  static const List<GroupLabelPreset> values = [
    (key: 'group', label: 'Group'),
    (key: 'class', label: 'Class'),
    (key: 'shift', label: 'Shift'),
    (key: 'team', label: 'Team'),
    (key: 'batch', label: 'Batch'),
  ];

  static GroupLabelPreset byKey(String key) {
    return values.firstWhere((p) => p.key == key, orElse: () => values.first);
  }
}
