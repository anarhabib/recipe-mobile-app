import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/cooked/data/recipe_cooks_source.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/dish_of_week.dart';

/// "This week: Qutab", a slim card on Discover that opens the recipe
/// (`docs/DESIGN.md` §8).
class DishOfWeekCard extends ConsumerWidget {
  const new({
    required this.recipes,
    required this.languageCode,
    required this.onOpen,
    super.key,
  });

  static const _height = 62.0;

  /// The room the card takes on Discover, with the gap over it.
  static const double slot = _height + AppSpacing.gap12;
  static const _circle = 44.0;

  /// The same gap around the circle on three sides.
  static const double _inset = (_height - _circle) / 2;

  final List<Recipe> recipes;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = DishOfWeek.of(recipes, ref.watch(todayProvider));
    if (recipe == null) return const SizedBox.shrink();

    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    // Without an answer the card still opens the dish.
    final count = ref.watch(recipeCooksProvider(recipe.id)).value?.count;

    return Pressable(
      onTap: () => onOpen(recipe),
      child: GlassSurface(
        borderRadius: const .all(.circular(_height / 2)),
        fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
        blurred: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _height),
          child: Padding(
            padding: const .all(_inset),
            child: Row(
              spacing: AppSpacing.gap12,
              children: [
                const _Flame(),
                Expanded(
                  child: _Words(
                    title: texts.dishOfWeek(recipe.title.resolve(languageCode)),
                    line: switch (count) {
                      null => null,
                      0 => texts.dishOfWeekFirst,
                      _ => texts.cookedCount(count),
                    },
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Flame extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: DishOfWeekCard._circle,
      child: DecoratedBox(
        decoration: BoxDecoration(color: AppColors.saffron, shape: .circle),
        child: Icon(Icons.local_fire_department_outlined, color: AppColors.ink),
      ),
    );
  }
}

class _Words extends StatelessWidget {
  const new({required this.title, required this.line});

  final String title;
  final String? line;

  @override
  Widget build(BuildContext context) {
    final line = this.line;

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: .ellipsis,
          style: AppTypography.labelStrong,
        ),
        if (line != null)
          Text(
            line,
            style: AppTypography.caption.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
