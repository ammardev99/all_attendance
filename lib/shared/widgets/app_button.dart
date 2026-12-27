import 'package:flutter/material.dart';

enum _Variant { filled, outlined, text }

/// Consistent app-wide button wrapper.
/// - [AppButton] → filled primary
/// - [AppButton.outlined] → outlined
/// - [AppButton.text] → text
/// Handles loading state automatically (disables + spinner).
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool isLoading;
  final bool fullWidth;
  final _Variant _variant;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.fullWidth = true,
  }) : _variant = _Variant.filled;

  const AppButton.outlined({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.fullWidth = true,
  }) : _variant = _Variant.outlined;

  const AppButton.text({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.fullWidth = false,
  }) : _variant = _Variant.text;

  @override
  Widget build(BuildContext context) {
    final effective = isLoading ? null : onPressed;
    final child = _buildChild();

    final Widget button;
    switch (_variant) {
      case _Variant.filled:
        button = FilledButton(onPressed: effective, child: child);
        break;
      case _Variant.outlined:
        button = OutlinedButton(onPressed: effective, child: child);
        break;
      case _Variant.text:
        button = TextButton(onPressed: effective, child: child);
        break;
    }

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }

  Widget _buildChild() {
    if (isLoading) {
      return const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2.5),
      );
    }
    final children = <Widget>[];
    if (icon != null) {
      children.add(Icon(icon, size: 18));
      children.add(const SizedBox(width: 8));
    }
    children.add(Text(label));
    if (trailingIcon != null) {
      children.add(const SizedBox(width: 8));
      children.add(Icon(trailingIcon, size: 18));
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }
}
