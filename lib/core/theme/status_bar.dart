import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Status bar icons for a screen on the mesh gradient: dark icons on the
/// light screen, light icons in dark mode.
SystemUiOverlayStyle statusBarFor(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  return isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark;
}
