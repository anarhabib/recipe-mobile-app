import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';

/// A light glass card with a title and rows under it: an idea's ingredients
/// or its steps.
class IdeaCard extends StatelessWidget {
  const new({required this.title, required this.rows, super.key});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: AppRadii.listCard,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: const .all(AppSpacing.gap16),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.gap12,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: AppTypography.titleSmall),
            ),
            ...rows,
          ],
        ),
      ),
    );
  }
}
