import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// Still shapes where the title, nutrition card and first ingredients will
/// be, while the recipe loads. Still, because a spinner never settles in
/// tests and the seed loads in a moment.
class RecipeDetailLoading extends StatelessWidget {
  const new({super.key});

  static const _titleHeight = 56.0;
  static const _cardHeight = 104.0;
  static const _rowHeight = 56.0;
  static const _rows = 3;

  @override
  Widget build(BuildContext context) {
    final shape = AppPalette.of(context).track;

    return Semantics(
      label: AppLocalizations.of(context).recipeLoading,
      child: ExcludeSemantics(
        // On short phones the shapes run past the sheet and are cut off.
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Padding(
            padding: const .fromLTRB(
              RecipeDetailLayout.sheetSide,
              AppSpacing.gap12,
              RecipeDetailLayout.sheetSide,
              0,
            ),
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.gap12,
              children: [
                _Block(height: _titleHeight, color: shape),
                _Block(height: _cardHeight, color: shape),
                for (var row = 0; row < _rows; row++)
                  _Block(height: _rowHeight, color: shape),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const new({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: color, borderRadius: AppRadii.listCard),
      child: SizedBox(height: height),
    );
  }
}
