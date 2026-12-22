import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/nutrition/presentation/providers/week_menu_state.dart';

/// An average day's calories and protein, and how many different dishes
/// the week has.
class WeekMenuNumbers extends StatelessWidget {
  const new({required this.state, required this.languageCode, super.key});

  final WeekMenuState state;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final average = state.average;
    final calories = NumberFormat.decimalPattern(languageCode)
        .format(average.calories.round());

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap8,
        children: [
          _Number(calories, texts.weekMenuKcal),
          _Number(
            texts.weekMenuGrams(average.protein.round()),
            texts.weekMenuProtein,
          ),
          _Number('${state.dishCount}', texts.weekMenuDishes),
        ],
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const new(this.number, this.label);

  final String number;
  final String label;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Expanded(
      child: MergeSemantics(
        child: GlassSurface(
          borderRadius: AppRadii.listCard,
          fill: surface.withValues(alpha: AppGlass.meshCardFill),
          blurred: false,
          child: Padding(
            padding: const .all(AppSpacing.gap12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                FittedBox(
                  child: BlurSwap(
                    child: Text(
                      number,
                      key: ValueKey(number),
                      style: AppTypography.cardTitle,
                    ),
                  ),
                ),
                Text(label, style: AppTypography.captionSmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
