import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/capitalize_first.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/nutrition/presentation/providers/week_menu_state.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_row.dart';
import 'package:mise/features/planner/domain/entities/menu_task.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// One day of the week menu: its date, its calories and its meals.
class WeekMenuDay extends StatelessWidget {
  const new({
    required this.day,
    required this.rows,
    required this.calories,
    required this.languageCode,
    required this.onOpen,
    required this.onSwap,
    super.key,
  });

  final DateTime day;
  final List<MenuRow> rows;
  final int calories;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;
  final ValueChanged<MenuTask> onSwap;

  /// Between the days.
  static const double gap = AppSpacing.gap12;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return GlassSurface(
      borderRadius: DiaryLayout.mealRadius,
      fill: surface.withValues(alpha: AppGlass.meshCardFill),
      // See WeekStrip: no blur on the smooth gradient.
      blurred: false,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          _Header(day: day, calories: calories, languageCode: languageCode),
          for (final row in rows)
            BlurSwap(
              child: WeekMenuRow(
                key: ValueKey(row.meal.log),
                row: row,
                languageCode: languageCode,
                onOpen: onOpen,
                onSwap: onSwap,
              ),
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const new({
    required this.day,
    required this.calories,
    required this.languageCode,
  });

  final DateTime day;
  final int calories;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final weekday = capitalizeFirst(
      DateFormat.EEEE(languageCode).format(day),
      languageCode,
    );

    return Padding(
      padding: const .fromLTRB(
        AppSpacing.gap14,
        AppSpacing.gap14,
        AppSpacing.gap14,
        AppSpacing.gap6,
      ),
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                '$weekday, ${day.day}',
                style: AppTypography.titleSmall,
              ),
            ),
          ),
          BlurSwap(
            child: Text(
              AppLocalizations.of(context).diaryKcal(calories),
              key: ValueKey(calories),
              style: AppTypography.labelStrong,
            ),
          ),
        ],
      ),
    );
  }
}
