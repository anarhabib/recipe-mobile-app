import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/ingredient_tile.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/pantry/domain/entities/pantry_item.dart';
import 'package:mise/features/pantry/domain/services/pantry_overview.dart';
import 'package:mise/features/pantry/presentation/widgets/level_pill.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

/// One thing at home: its name, how long it has been there and its level.
class PantryRow extends StatelessWidget {
  const new({
    required this.item,
    required this.ingredient,
    required this.languageCode,
    required this.now,
    required this.onTap,
    required this.onLevelTap,
    super.key,
  });

  final PantryItem item;
  final Ingredient ingredient;
  final String languageCode;
  final DateTime now;

  /// Opens where it is kept.
  final VoidCallback onTap;
  final VoidCallback onLevelTap;

  @override
  Widget build(BuildContext context) {
    final name = ingredient.name.resolve(languageCode);

    return Row(
      spacing: AppSpacing.gap10,
      children: [
        Expanded(
          child: Pressable(
            onTap: onTap,
            child: Row(
              spacing: AppSpacing.gap10,
              children: [
                IngredientTile(
                  icon: ingredient.icon,
                  color: Color(ingredient.color),
                ),
                Expanded(
                  child: _Name(name: name, item: item, now: now),
                ),
              ],
            ),
          ),
        ),
        LevelPill(name: name, isLow: item.isLow, onTap: onLevelTap),
      ],
    );
  }
}

class _Name extends StatelessWidget {
  const new({required this.name, required this.item, required this.now});

  final String name;
  final PantryItem item;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final days = PantryOverview.daysAtHome(item, now);
    final isSoon = PantryOverview.isDueSoon(item, now);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(name, style: AppTypography.labelStrong),
        if (days != null)
          Text(
            isSoon ? texts.pantrySoonDays(days) : texts.pantryDaysAgo(days),
            style: AppTypography.caption.copyWith(
              color: isSoon
                  ? AppPalette.of(context).tomato
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
