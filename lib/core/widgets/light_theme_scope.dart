import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_theme.dart';

/// Keeps the light theme for a part of the app that is always dark, such
/// as Cook mode or Welcome over its photos. Those screens are drawn for
/// light text on a dark backdrop already, so dark mode leaves them as
/// they are.
class LightThemeScope extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Theme(data: AppTheme.light, child: child);
  }
}
