import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_layout.dart';

/// A light glass card on the goals and body pages.
class GoalsCard extends StatelessWidget {
  const new({required this.padding, required this.child, super.key});

  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: GoalsLayout.rowRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // Blurring the smooth gradient behind it would change nothing.
      blurred: false,
      child: Padding(padding: padding, child: child),
    );
  }
}
