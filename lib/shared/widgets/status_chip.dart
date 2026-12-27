// lib/shared/widgets/status_chip.dart
import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

/// Shows an attendance status as a colored chip.
/// - [selected] = true → solid colored background (used inside marking screen)
/// - [selected] = false → tinted background (used in lists/reports)
/// - [showCodeOnly] = true → just "P"/"A"/"L"/"H" (for tight rows)
/// - [onTap] → makes it interactive
class StatusChip extends StatelessWidget {
  final AttendanceStatus status;
  final bool selected;
  final bool showCodeOnly;
  final VoidCallback? onTap;

  const StatusChip({
    super.key,
    required this.status,
    this.selected = false,
    this.showCodeOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = status.color;
    final bg = selected ? color : color.withValues(alpha: 0.05);
    final fg = selected ? Colors.white : color;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: showCodeOnly ? 10 : 12,
            vertical: 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                status.code,
                style: TextStyle(
                  color: fg,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  height: 1.0,
                ),
              ),
              if (!showCodeOnly) ...[
                const SizedBox(width: 6),
                Text(
                  status.label,
                  style: TextStyle(
                    color: fg,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    height: 1.0,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
