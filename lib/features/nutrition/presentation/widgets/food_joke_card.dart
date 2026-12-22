import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/food_joke_text.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/row_icon.dart';
import 'package:mise/features/nutrition/data/food_joke_today.dart';
import 'package:mise/features/nutrition/data/food_jokes_on.dart';

/// Today's joke about a meal that isn't healthy, the same as in the
/// notification. Takes no place when there is none.
class FoodJokeCard extends ConsumerWidget {
  const new({required this.languageCode, super.key});

  final String languageCode;

  static const double _inset = AppSpacing.gap10;
  static final BorderRadius _radius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(RowIcon.size / 2)),
    _inset,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final joke = ref.watch(foodJokeTodayProvider).value;
    if (joke == null || !ref.watch(foodJokesOnProvider)) {
      return const SizedBox.shrink();
    }

    final colors = Theme.of(context).colorScheme;
    final text = foodJokeText(
      AppLocalizations.of(context),
      joke,
      dish: joke.meal.nameIn(languageCode),
    );

    return Padding(
      padding: const .only(top: AppSpacing.gap14),
      child: RiseIn(
        order: 3,
        child: MergeSemantics(
          child: GlassSurface(
            borderRadius: _radius,
            fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
            // Blurring the smooth gradient behind it would change nothing.
            blurred: false,
            child: Padding(
              padding: const .all(_inset),
              child: Row(
                spacing: AppSpacing.gap12,
                children: [
                  RowIcon(
                    icon: Icons.sentiment_satisfied_alt_rounded,
                    color: colors.primary,
                  ),
                  Expanded(
                    child: _Words(title: text.title, body: text.body),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Words extends StatelessWidget {
  const new({required this.title, required this.body});

  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(title, style: AppTypography.titleSmall),
        if (body case final body?) Text(body, style: AppTypography.caption),
      ],
    );
  }
}
