import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

class OnboardingSlideData {
  final IconData icon;
  final String title;
  final String body;

  const OnboardingSlideData({
    required this.icon,
    required this.title,
    required this.body,
  });
}

/// Holds onboarding slide data, current index, and completion logic.
/// UI listens with AnimatedBuilder (see onboarding_screen.dart).
class OnboardingController extends ChangeNotifier {
  static const List<OnboardingSlideData> slides = [
    OnboardingSlideData(
      icon: Icons.groups_rounded,
      title: 'Multiple Groups, One App',
      body: 'Create separate groups for classes, shifts, teams, or departments — all in one place.',
    ),
    OnboardingSlideData(
      icon: Icons.fact_check_rounded,
      title: 'Mark Attendance in Seconds',
      body: 'Tap P, A, L, or H for each member. Use "Mark All Present" to save time.',
    ),
    OnboardingSlideData(
      icon: Icons.insights_rounded,
      title: 'Insights That Matter',
      body: 'Track present days, absences, and monthly summaries per member or per group.',
    ),
  ];

  static int get slideCount => slides.length;

  int _index = 0;
  int get index => _index;
  bool get isLast => _index == slideCount - 1;

  void setIndex(int i) {
    if (i < 0 || i >= slideCount || i == _index) return;
    _index = i;
    notifyListeners();
  }

  /// Persists onboarding completion — splash will route past it on next launch.
  Future<void> complete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboardingDone, true);
  }
}
