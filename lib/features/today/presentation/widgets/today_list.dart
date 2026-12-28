import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/flags/current_plan.dart';
import 'package:nush/core/flags/user_plan.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_button.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_note.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/pantry_match.dart';
import 'package:nush/features/recipes/presentation/open_recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:nush/features/today/data/today_picks.dart';

/// Today's dishes, why these, and for Plus the button for other ones.
class TodayList extends ConsumerWidget {
  const new({required this.recipes, super.key});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final atHomeIds = ref.watch(pantryIdsProvider);
    final isPlus = ref.watch(currentPlanProvider) == UserPlan.plus;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
      children: [
        for (final (index, recipe) in recipes.indexed)
          RecipePhotoCard(
            key: ValueKey(recipe.id),
            recipe: recipe,
            kitchen: null,
            missing: atHomeIds.isEmpty
                ? null
                : PantryMatch.gapOf(recipe, atHomeIds),
            languageCode: languageCode,
            height: DiscoverLayout.cardHeight,
            index: index + 1,
            onTap: () => unawaited(openRecipe(context, recipe)),
          ),
        RiseIn(order: 4, child: QuietNote(texts.todayNote)),
        if (isPlus)
          QuietButton(
            label: texts.todayAnother,
            onTap: () =>
                unawaited(ref.read(todaysPicksProvider.notifier).another()),
          )
        else
          QuietNote(texts.todayFreeNote),
      ],
    );
  }
}
