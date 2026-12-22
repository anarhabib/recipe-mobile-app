import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/domain/entities/daily_goals.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_rings.dart';
import 'package:mise/features/nutrition/presentation/widgets/goal_line.dart';
import 'package:mise/features/nutrition/presentation/widgets/ring_share_button.dart';
import 'package:mise/features/recipes/domain/entities/nutrition.dart';

/// The dark glass card with the day's rings and what they mean.
class RingCard extends ConsumerWidget {
  const new({
    required this.eaten,
    required this.languageCode,
    this.onShare,
    super.key,
  });

  final Nutrition eaten;
  final String languageCode;

  /// Null shows no share button.
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onShare = this.onShare;
    final goals = ref.watch(dailyGoalsStoreProvider);
    const light = AppColors.onDark;

    return DefaultTextStyle.merge(
      style: const TextStyle(color: light),
      child: GlassSurface(
        dark: true,
        fill: AppPalette.of(context).ringCard,
        borderRadius: AppRadii.card,
        // See WeekStrip: no blur on the smooth gradient.
        blurred: false,
        child: Padding(
          padding: const .all(AppSpacing.screenSide),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap16,
            children: [
              Row(
                spacing: AppSpacing.gap16,
                children: [
                  DiaryRings(
                    eaten: eaten,
                    goals: goals,
                    languageCode: languageCode,
                  ),
                  Expanded(
                    child: _Goals(
                      eaten: eaten,
                      goals: goals,
                      languageCode: languageCode,
                    ),
                  ),
                ],
              ),
              if (onShare != null) RingShareButton(onTap: onShare),
            ],
          ),
        ),
      ),
    );
  }
}

class _Goals extends StatelessWidget {
  const new({
    required this.eaten,
    required this.goals,
    required this.languageCode,
  });

  final Nutrition eaten;
  final DailyGoals goals;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    final percent = NumberFormat.percentPattern(languageCode);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
      children: [
        GoalLine(
          name: texts.diaryEnergy,
          // Not cut at 100%: a big day says so, though its ring is just full.
          amount: percent.format(eaten.calories / goals.of(Nutrient.calories)),
          goal: goals.of(Nutrient.calories),
          color: palette.oliveLight,
        ),
        GoalLine(
          name: texts.macroProtein,
          amount: texts.gramsShort(eaten.protein.round()),
          goal: goals.of(Nutrient.protein),
          color: palette.saffron,
        ),
        GoalLine(
          name: texts.diaryFiber,
          amount: texts.gramsShort(eaten.fiber.round()),
          goal: goals.of(Nutrient.fiber),
          color: AppColors.tomatoOnDark,
        ),
      ],
    );
  }
}
