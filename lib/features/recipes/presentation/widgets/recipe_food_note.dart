import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/recipes/presentation/food_texts.dart';
import 'package:nush/features/recipes/presentation/widgets/food_note.dart';

/// What the opened recipe has of the things the user doesn't want.
class RecipeFoodNote extends ConsumerWidget {
  const new({required this.recipe, required this.languageCode, super.key});

  final Recipe recipe;
  final String languageCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(foodPreferencesStoreProvider);

    final texts = AppLocalizations.of(context);
    final left = FoodSafety.leaveOut(recipe, preferences);

    return FoodNote(
      warnings: [
        ...FoodTexts.warnings(texts, FoodSafety.check(recipe, preferences), [
          for (final line in recipe.ingredients) line.ingredient,
        ], languageCode),
        if (left != null)
          texts.allergyCookWithoutMore(left.name.resolve(languageCode)),
      ],
    );
  }
}
