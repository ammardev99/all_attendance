import 'package:flutter/material.dart';

/// Shared SharedPreferences keys — centralised so no screen hard-codes strings.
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

/// Four default attendance statuses. [code] is what gets stored in DB.
/// Colors are brand-safe and distinct in both light and dark themes.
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
