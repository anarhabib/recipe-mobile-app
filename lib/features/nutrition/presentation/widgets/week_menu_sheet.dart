import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/core/widgets/choice_chip_row.dart';
import 'package:nush/core/widgets/healthy_only_row.dart';
import 'package:nush/core/widgets/knob_button.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/core/widgets/switch_row.dart';
import 'package:nush/features/nutrition/data/daily_goals_store.dart';
import 'package:nush/features/nutrition/presentation/widgets/week_menu_heading.dart';
import 'package:nush/features/nutrition/presentation/widgets/week_menu_pantry_row.dart';
import 'package:nush/features/planner/data/menu_choices_store.dart';
import 'package:nush/features/planner/domain/services/plan_days.dart';
import 'package:nush/features/recipes/data/healthy_only.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';

/// Asks what the week menu should be like. True when the user wants it
/// made, false when the sheet was closed.
Future<bool> showWeekMenuSheet(BuildContext context) async {
  final isReady = await showLightSheet<bool>(context, const WeekMenuSheet());

  return isReady ?? false;
}

/// Design: `design/screens/WeekMenu.dc.html`, screen 2. The choices are
/// saved at once, for the next menu too.
class WeekMenuSheet extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final choices = ref.watch(menuChoicesStoreProvider);
    final store = ref.read(menuChoicesStoreProvider.notifier);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          const SheetGrab(),
          const WeekMenuHeading(),
          const _DaysAndGoal(),
          _Diets(picked: choices.diet, onPicked: store.pickDiet),
          SwitchRow(
            icon: Icons.repeat_rounded,
            title: texts.weekMenuCookAhead,
            detail: texts.weekMenuCookAheadMore,
            isOn: choices.cooksAhead,
            onTap: store.toggleCooksAhead,
          ),
          SwitchRow(
            icon: Icons.auto_awesome_motion_rounded,
            title: texts.weekMenuNoRepeats,
            detail: texts.weekMenuNoRepeatsMore,
            isOn: choices.avoidsRepeats,
            onTap: store.toggleAvoidsRepeats,
          ),
          const WeekMenuPantryRow(),
          HealthyOnlyRow(
            isOn: ref.watch(healthyOnlyProvider),
            onTap: ref.read(healthyOnlyProvider.notifier).toggle,
          ),
          Text(texts.weekMenuKeeps, style: AppTypography.caption),
          KnobButton(
            label: texts.weekMenuBuild,
            onTap: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}

/// Which days the menu is for, and how much a day may have.
class _DaysAndGoal extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final days = PlanDays.menuDays(ref.watch(todayProvider));
    final date = DateFormat.MMMd(languageCode);
    final goal = ref.watch(dailyGoalsStoreProvider).of(.calories);

    return Text(
      AppLocalizations.of(context).weekMenuFor(
        '${date.format(days.first)} – ${date.format(days.last)}',
        NumberFormat.decimalPattern(languageCode).format(goal),
      ),
      style: AppTypography.caption,
    );
  }
}

class _Diets extends StatelessWidget {
  const new({required this.picked, required this.onPicked});

  final Diet? picked;
  final ValueChanged<Diet?> onPicked;

  /// Halal is left out: nearly every dish is.
  static const List<Diet?> _choices = [null, .vegetarian, .glutenFree];

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final names = [
      texts.weekMenuAllDishes,
      texts.dietVegetarian,
      texts.dietGlutenFree,
    ];

    return ChoiceChipRow(
      count: _choices.length,
      selectedIndex: _choices.indexOf(picked),
      onSelected: (index) => onPicked(_choices[index]),
      chipBuilder: (context, index, color) => Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          names[index],
          style: AppTypography.label.copyWith(color: color),
        ),
      ),
    );
  }
}
