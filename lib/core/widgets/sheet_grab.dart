import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';

/// The small bar at the top of a light sheet that says it can be pulled
/// down.
class SheetGrab extends StatelessWidget {
  const new({super.key});

  static const _width = 40.0;
  static const _height = 5.0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: _width,
        height: _height,
        margin: const .only(bottom: AppSpacing.gap8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: AppRadii.pill,
        ),
      ),
    );
  }
}
