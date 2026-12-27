// lib/core/prefs/prefs_service.dart
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

/// Typed wrapper around SharedPreferences for app-level settings.
/// Theme keys (`theme_mode`, `theme_color`) stay in ThemeController.
/// This service owns: workspace_id, onboarding_done, language, pin_enabled,
/// and last-selected group.
class PrefsService {
  final SharedPreferences _prefs;
  PrefsService(this._prefs);

  // ── Workspace ──────────────────────────────────────────────
  String? get workspaceId => _prefs.getString(PrefsKeys.workspaceId);
  Future<void> setWorkspaceId(String id) =>
      _prefs.setString(PrefsKeys.workspaceId, id);
  Future<void> clearWorkspaceId() => _prefs.remove(PrefsKeys.workspaceId);

  // ── Onboarding ─────────────────────────────────────────────
  bool get onboardingDone => _prefs.getBool(PrefsKeys.onboardingDone) ?? false;
  Future<void> setOnboardingDone(bool value) =>
      _prefs.setBool(PrefsKeys.onboardingDone, value);

  // ── Language ───────────────────────────────────────────────
  String get language => _prefs.getString(PrefsKeys.language) ?? 'en';
  Future<void> setLanguage(String lang) =>
      _prefs.setString(PrefsKeys.language, lang);

  // ── PIN ────────────────────────────────────────────────────
  bool get pinEnabled => _prefs.getBool(PrefsKeys.pinEnabled) ?? false;
  Future<void> setPinEnabled(bool value) =>
      _prefs.setBool(PrefsKeys.pinEnabled, value);

  // ── Last selection (convenience for dashboard prefill) ─────
  String? get lastGroupId => _prefs.getString('last_group_id');
  Future<void> setLastGroupId(String id) =>
      _prefs.setString('last_group_id', id);

  String? get lastAttendanceGroupId =>
      _prefs.getString('last_attendance_group_id');
  Future<void> setLastAttendanceGroupId(String id) =>
      _prefs.setString('last_attendance_group_id', id);

  /// Wipes all prefs. Used by "Reset app" in settings (V2 also).
  Future<void> clearAll() => _prefs.clear();
}
