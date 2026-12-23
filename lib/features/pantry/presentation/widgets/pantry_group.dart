import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';

/// A place at home with its title and rows on one glass card.
class PantryGroup extends StatelessWidget {
  const new({required this.title, required this.rows, super.key});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        Padding(
          padding: const .symmetric(horizontal: AppSpacing.gap6),
          child: Semantics(
            header: true,
            child: Text(
              '$title · ${rows.length}',
              style: AppTypography.labelStrong,
            ),
          ),
        ),
        GlassSurface(
          borderRadius: AppRadii.listCardLarge,
          blurred: false,
          child: Padding(
            padding: const .all(AppSpacing.gap8),
            child: Column(spacing: AppSpacing.gap6, children: rows),
          ),
        ),
      ],
    );
  }
}
