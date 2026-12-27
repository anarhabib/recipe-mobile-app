import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/food_ai/data/pantry_idea.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_button.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/recipes/presentation/food_texts.dart';
import 'package:nush/features/recipes/presentation/widgets/food_note.dart';

/// Warns about an AI idea, and holds [child] back when the idea has
/// something the user doesn't want.
class IdeaFoodCheck extends ConsumerWidget {
  const new({
    required this.idea,
    required this.languageCode,
    required this.onAnother,
    required this.child,
    super.key,
  });

  final IdeaMeal idea;
  final String languageCode;
  final VoidCallback onAnother;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final ingredients = [
      for (final line in idea.summary.lines) line.ingredient,
    ];
    final preferences = ref.watch(foodPreferencesStoreProvider);
    final check = FoodSafety.checkIngredients(
      ingredients,
      preferences,
      isUnchecked: true,
    );

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 1,
          child: FoodNote(
            warnings: FoodTexts.warnings(
              texts,
              check,
              ingredients,
              languageCode,
            ),
          ),
        ),
        if (FoodSafety.holdsBack(check, preferences))
          QuietButton(label: texts.ideaAnother, onTap: onAnother)
        else
          child,
      ],
    );
  }
}
