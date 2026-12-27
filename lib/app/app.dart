import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

class AllAttendanceApp extends StatelessWidget {
  final GoRouter router;

  const AllAttendanceApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    // Watch theme controller so theme mode / seed color changes apply instantly.
    final themeController = context.watch<ThemeController>();

    return MaterialApp.router(
      title: 'All Attendance',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(themeController.seedColor),
      darkTheme: AppTheme.dark(themeController.seedColor),
      themeMode: themeController.themeMode,
      routerConfig: router,
    );
  }
}
