import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/pantry/domain/services/ingredient_search.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_chip.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

/// The ingredients that match [query] as chips, in alphabetical order. A
/// tapped chip stays in its place, so the next one doesn't move away.
class PantryChips extends StatelessWidget {
  const new({
    required this.ingredients,
    required this.query,
    required this.languageCode,
    required this.atHomeIds,
    required this.onToggle,
    super.key,
  });

  final List<Ingredient> ingredients;
  final String query;
  final String languageCode;
  final Set<String> atHomeIds;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final found = IngredientSearch.find(
      ingredients,
      query: query,
      languageCode: languageCode,
    );
    if (found.isEmpty) {
      return Semantics(
        liveRegion: true,
        child: Text(
          AppLocalizations.of(context).pantryNotFound,
          style: AppTypography.body,
        ),
      );
    }

    return Wrap(
      spacing: AppSpacing.gap8,
      runSpacing: AppSpacing.gap6,
      children: [
        for (final ingredient in found)
          PantryChip(
            // Keeps a chip's animation with its ingredient while filtering.
            key: ValueKey(ingredient.id),
            name: ingredient.name.resolve(languageCode),
            icon: ingredient.icon,
            color: Color(ingredient.color),
            isAtHome: atHomeIds.contains(ingredient.id),
            onTap: () => onToggle(ingredient.id),
          ),
      ],
    );
  }
}
