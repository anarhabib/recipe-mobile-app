import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_language.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/profile/presentation/widgets/favorites_row.dart';
import 'package:mise/features/profile/presentation/widgets/language_row.dart';
import 'package:mise/features/profile/presentation/widgets/photo_credits_link.dart';
import 'package:mise/features/profile/presentation/widgets/profile_rise.dart';
import 'package:mise/features/recipes/data/favorite_recipes.dart';

/// The Profile tab: the app's language, the favorite recipes, and a small
/// link to the photo credits at the bottom. The pantry and goals join it in
/// their own tasks.
class ProfileScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(appLocaleProvider).languageCode;
    // The bottom padding already includes the floating tab bar.
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap8;

    return SafeArea(
      bottom: false,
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
    );
  }
}

class _Content extends ConsumerWidget {
  const new({required this.selected, required this.onSelected});

  final AppLanguage selected;
  final ValueChanged<AppLanguage> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        const ProfileRise(child: _Title()),
        const SizedBox(height: AppSpacing.gap14),
        ProfileRise(
          order: 1,
          child: LanguageRow(selected: selected, onSelected: onSelected),
        ),
        const SizedBox(height: AppSpacing.gap14),
        ProfileRise(
          order: 2,
          child: FavoritesRow(
            count: ref.watch(favoriteRecipesProvider).length,
            onTap: () => unawaited(context.pushNamed(AppRoute.favorites.name)),
          ),
        ),
        const Spacer(),
        PhotoCreditsLink(
          onTap: () => unawaited(context.pushNamed(AppRoute.photoCredits.name)),
        ),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        AppLocalizations.of(context).navProfile,
        style: AppTypography.h1,
      ),
    );
  }
}
