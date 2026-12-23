import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/community/domain/entities/author_profile.dart';
import 'package:mise/features/community/domain/entities/profile_badge.dart';
import 'package:mise/features/cooked/data/recipe_cooks_source.dart';

/// The badges somebody earned, as round icons with their names. Takes no
/// room while there are none (`docs/DESIGN.md` §8).
class ProfileBadges extends ConsumerWidget {
  const new({required this.profile, super.key});

  final AuthorProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badges = ProfileBadge.earned(
      recipes: profile.recipeCount,
      cooks: ref.watch(cookedByProvider(profile.id)).value,
      cookedByOthers: ref.watch(cookedTotalProvider(profile.id)).value,
    );
    if (badges.isEmpty) return const SizedBox.shrink();

    return RiseIn(
      order: 2,
      child: Wrap(
        alignment: .center,
        spacing: AppSpacing.gap12,
        runSpacing: AppSpacing.gap10,
        children: [for (final badge in badges) _Badge(badge)],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const new(this.badge);

  static const _circle = 34.0;
  static const _icon = 18.0;
  static const _width = 76.0;

  final ProfileBadge badge;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final (icon, name) = switch (badge) {
      .firstCook => (Icons.restaurant_rounded, texts.badgeFirstCook),
      .tenCooks => (Icons.local_fire_department_outlined, texts.badgeTenCooks),
      .firstRecipe => (Icons.menu_book_outlined, texts.badgeFirstRecipe),
      .popular => (Icons.favorite_border_rounded, texts.badgePopular),
    };

    return MergeSemantics(
      child: SizedBox(
        width: _width,
        child: Column(
          spacing: AppSpacing.gap6,
          children: [
            SizedBox.square(
              dimension: _circle,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surface.withValues(
                    alpha: AppGlass.meshCardFill,
                  ),
                  shape: .circle,
                ),
                child: Icon(icon, size: _icon, color: colors.primary),
              ),
            ),
            Text(name, textAlign: .center, style: AppTypography.caption),
          ],
        ),
      ),
    );
  }
}
