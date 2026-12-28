import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/nutrition/presentation/widgets/dashed_border_painter.dart';
import 'package:nush/features/nutrition/presentation/widgets/our_portion.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

/// Our own serving of the dish, to compare with the plate. A tap chooses it
/// and puts its amounts in; the next one takes them back.
class OurPortionCard extends StatelessWidget {
  const new({required this.portion, required this.onTap, super.key});

  final OurPortion portion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppPalette.of(context);

    return MergeSemantics(
      child: Semantics(
        toggled: portion.isUsed,
        child: Pressable(
          onTap: onTap,
          child: CustomPaint(
            foregroundPainter: DashedBorderPainter(
              color: portion.isUsed ? colors.primary : palette.oliveLight,
              borderRadius: AppRadii.card,
              isSolid: portion.isUsed,
            ),
            child: AnimatedContainer(
              duration: ReducedMotion.duration(context, AppDurations.navFill),
              curve: AppCurves.smoothOut,
              padding: const .all(AppSpacing.gap14),
              decoration: BoxDecoration(
                color: portion.isUsed
                    ? palette.oliveTint
                    : palette.oliveTint.withValues(alpha: 0),
                borderRadius: AppRadii.card,
              ),
              child: _Numbers(portion),
            ),
          ),
        ),
      ),
    );
  }
}

/// Our serving's weight and numbers, with a tick once it is chosen.
class _Numbers extends StatelessWidget {
  const new(this.portion);

  final OurPortion portion;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [
        Row(
          spacing: AppSpacing.gap6,
          children: [
            if (portion.isUsed)
              Icon(
                Icons.check_circle_rounded,
                size: AppSpacing.gap18,
                color: Theme.of(context).colorScheme.primary,
              ),
            Expanded(
              child: Text(texts.ourPortion, style: AppTypography.labelStrong),
            ),
            Text(
              texts.ownMealGrams(portion.grams.round()),
              style: AppTypography.labelStrong,
            ),
          ],
        ),
        Wrap(
          alignment: .spaceBetween,
          spacing: AppSpacing.gap10,
          children: [
            for (final text in _parts(texts, portion.nutrition))
              Text(text, style: AppTypography.caption),
          ],
        ),
      ],
    );
  }

  List<String> _parts(AppLocalizations texts, Nutrition numbers) {
    String grams(String label, double value) {
      return '$label ${texts.ownMealGrams(value.round())}';
    }

    return [
      texts.diaryKcal(numbers.calories.round()),
      grams(texts.macroProtein, numbers.protein),
      grams(texts.macroCarbsShort, numbers.carbs),
      grams(texts.macroFat, numbers.fat),
    ];
  }
}
