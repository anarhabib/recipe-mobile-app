import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/empty_note.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/features/community/data/author_recipes_shown.dart';
import 'package:mise/features/community/domain/entities/author_profile.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';
import 'package:mise/features/recipes/presentation/open_recipe.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_card_column.dart';

/// What somebody shares, or why there is nothing to see. Recipes are for
/// followers, so the others are asked to follow.
class AuthorRecipes extends ConsumerWidget {
  const new({required this.profile, required this.isMe, super.key});

  final AuthorProfile profile;
  final bool isMe;

  String _noteOf(AppLocalizations texts) {
    if (isMe) return texts.authorNoOwnRecipes;
    if (!profile.isFollowing && profile.recipeCount > 0) {
      return texts.authorFollowToSee;
    }

    return texts.authorNoRecipes;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final recipes = ref
        .watch(authorRecipesShownProvider(profile.id, isMe: isMe))
        .value;
    final favoriteIds = ref.watch(favoriteRecipesProvider);
    if (recipes == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap12,
      children: [
        RiseIn(order: 2, child: SectionTitle(texts.authorRecipesTitle)),
        if (recipes.isEmpty)
          RiseIn(
            order: 3,
            child: EmptyNote(
              icon: Icons.menu_book_rounded,
              text: _noteOf(texts),
            ),
          )
        else
          RecipeCardColumn(
            recipes: recipes,
            kitchenOf: (_) => null,
            missingOf: (_) => null,
            isFavorite: (recipe) => favoriteIds.contains(recipe.id),
            onFavorite: (recipe) =>
                ref.read(favoriteRecipesProvider.notifier).toggle(recipe.id),
            languageCode: ref.watch(appLocaleProvider).languageCode,
            onOpen: (recipe) => unawaited(openRecipe(context, recipe)),
          ),
      ],
    );
  }
}
