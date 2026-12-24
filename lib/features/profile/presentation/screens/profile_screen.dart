import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/core/l10n/app_language.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/healthy_only_row.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/domain/entities/nutrient.dart';
import 'package:nush/features/own_recipes/data/own_recipe_cards.dart';
import 'package:nush/features/pantry/data/pantry_ids.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/presentation/widgets/account_row.dart';
import 'package:nush/features/profile/presentation/widgets/food_preferences_row.dart';
import 'package:nush/features/profile/presentation/widgets/language_row.dart';
import 'package:nush/features/profile/presentation/widgets/profile_footer.dart';
import 'package:nush/features/profile/presentation/widgets/profile_link_row.dart';
import 'package:nush/features/profile/presentation/widgets/profile_top.dart';
import 'package:nush/features/recipes/data/favorite_recipes.dart';
import 'package:nush/features/recipes/data/healthy_only.dart';

/// The Profile tab: who is signed in, the app's language, the favorite
/// recipes, the user's own recipes, friends and family, the pantry, the daily
/// goals, the healthy dishes switch, and small links at the bottom.
/// Without an account, a row offers to log in.
class ProfileScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(appLocaleProvider).languageCode;
    // The bottom padding already includes the floating tab bar.
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap8;

    return SafeArea(
      bottom: false,
      child: ContentWidth(
        child: CustomScrollView(
          slivers: [
            // As tall as the screen, so the link can sit at its bottom.
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: .fromLTRB(
                  AppSpacing.screenSide,
                  AppSpacing.screenTop,
                  AppSpacing.screenSide,
                  bottom,
                ),
                child: _Content(
                  selected: AppLanguage.fromCode(code),
                  onSelected: (language) =>
                      ref.read(appLocaleProvider.notifier).choose(language),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const new({required this.selected, required this.onSelected});

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final account = ref.watch(accountStoreProvider);

    return Column(
      crossAxisAlignment: .start,
      children: [
        const RiseIn(child: ProfileTop()),
        const SizedBox(height: AppSpacing.gap14),
        RiseIn(
          order: 1,
          child: LanguageRow(selected: selected, onSelected: onSelected),
        ),
        const SizedBox(height: AppSpacing.gap14),
        if (!account.isSignedIn || account.needsSomething) ...const [
          RiseIn(order: 2, child: AccountRow()),
          SizedBox(height: AppSpacing.gap10),
        ],
        RiseIn(
          order: 3,
          child: ProfileLinkRow(
            icon: Icons.favorite_rounded,
            iconColor: AppPalette.of(context).tomato,
            title: texts.favorites,
            detail: texts.favoritesCount(
              ref.watch(favoriteRecipesProvider).length,
            ),
            onTap: () => unawaited(context.pushNamed(AppRoute.favorites.name)),
          ),
        ),
        const SizedBox(height: AppSpacing.gap10),
        RiseIn(
          order: 4,
          child: ProfileLinkRow(
            icon: Icons.menu_book_outlined,
            iconColor: Theme.of(context).colorScheme.primary,
            title: texts.ownRecipes,
            detail: texts.favoritesCount(ref.watch(ownRecipeCountProvider)),
            onTap: () => unawaited(context.pushNamed(AppRoute.ownRecipes.name)),
          ),
        ),
        if (ref.watch(featureFlagsProvider).isOn(Feature.community)) ...[
          const SizedBox(height: AppSpacing.gap10),
          RiseIn(
            order: 5,
            child: ProfileLinkRow(
              icon: Icons.group_outlined,
              iconColor: Theme.of(context).colorScheme.primary,
              title: texts.friends,
              detail: texts.friendsDetail,
              onTap: () => unawaited(context.pushNamed(AppRoute.friends.name)),
            ),
          ),
          const SizedBox(height: AppSpacing.gap10),
          RiseIn(
            order: 6,
            child: ProfileLinkRow(
              icon: Icons.cottage_outlined,
              iconColor: Theme.of(context).colorScheme.primary,
              title: texts.family,
              detail: texts.familyDetail,
              onTap: () => unawaited(context.pushNamed(AppRoute.family.name)),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.gap10),
        RiseIn(
          order: 7,
          child: ProfileLinkRow(
            icon: Icons.kitchen_outlined,
            iconColor: Theme.of(context).colorScheme.primary,
            title: texts.pantry,
            detail: texts.pantryCount(ref.watch(pantryIdsProvider).length),
            onTap: () => unawaited(context.pushNamed(AppRoute.pantry.name)),
          ),
        ),
        const SizedBox(height: AppSpacing.gap10),
        RiseIn(
          order: 8,
          child: ProfileLinkRow(
            icon: Icons.flag_outlined,
            iconColor: Theme.of(context).colorScheme.primary,
            title: texts.goals,
            detail: texts.diaryKcal(
              ref.watch(dailyGoalsStoreProvider).of(Nutrient.calories),
            ),
            onTap: () => unawaited(context.pushNamed(AppRoute.goals.name)),
          ),
        ),
        const SizedBox(height: AppSpacing.gap10),
        const RiseIn(order: 9, child: FoodPreferencesRow()),
        const SizedBox(height: AppSpacing.gap10),
        RiseIn(
          order: 10,
          child: HealthyOnlyRow(
            isOn: ref.watch(healthyOnlyProvider),
            onTap: ref.read(healthyOnlyProvider.notifier).toggle,
          ),
        ),
        const Spacer(),
        ProfileFooter(
          onCredits: () =>
              unawaited(context.pushNamed(AppRoute.photoCredits.name)),
        ),
      ],
    );
  }
}
