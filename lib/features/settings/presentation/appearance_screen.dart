// lib/features/settings/presentation/appearance_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/theme/theme_controller.dart';
import '../../../shared/settings_widgets.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  static const List<(Color color, String name)> _presetColors = [
    (Color(0xFF6464FF), 'Indigo'),
    (Color(0xFF00897B), 'Teal'),
    (Color(0xFF2E7D32), 'Green'),
    (Color(0xFFEF6C00), 'Orange'),
    (Color(0xFF8E24AA), 'Purple'),
    (Color(0xFFD32F2F), 'Red'),
  ];

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeController>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar.large(title: Text('Appearance')),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
            sliver: SliverList.list(
              children: [
                SettingsSection(
                  title: 'Theme',
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Theme mode',
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ThemeMode>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.system,
                            icon: Icon(Icons.brightness_auto_rounded, size: 18),
                            label: Text('Auto'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            icon: Icon(Icons.light_mode_rounded, size: 18),
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            icon: Icon(Icons.dark_mode_rounded, size: 18),
                            label: Text('Dark'),
                          ),
                        ],
                        selected: {themeCtrl.themeMode},
                        onSelectionChanged: (s) {
                          if (s.isNotEmpty) themeCtrl.setThemeMode(s.first);
                        },
                      ),
                    ),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Accent color',
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _presetColors.map((entry) {
                        final (color, label) = entry;
                        final selected =
                            color.toARGB32() == themeCtrl.seedColor.toARGB32();
                        return Semantics(
                          button: true,
                          selected: selected,
                          label: '$label accent color',
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => themeCtrl.setSeedColor(color),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: selected
                                    ? Border.all(
                                        color: scheme.onSurface,
                                        width: 3,
                                      )
                                    : Border.all(color: scheme.outlineVariant),
                              ),
                              child: selected
                                  ? const Icon(
                                      Icons.check_rounded,
                                      color: Colors.white,
                                      size: 22,
                                    )
                                  : null,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SettingsSection(
                  title: 'Language',
                  children: [
                    SettingsTile(
                      icon: Icons.language_rounded,
                      title: 'App language',
                      subtitle: 'English · More languages in V2',
                      onTap: () {
                        ScaffoldMessenger.of(context)
                          ..clearSnackBars()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Multi-language support arrives in V2.',
                              ),
                            ),
                          );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
