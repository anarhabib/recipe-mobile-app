import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/capitalize_first.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/meal_slot_names.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/plan_sheet.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/services/meal_slot_picker.dart';
import 'package:nush/features/planner/domain/services/plan_days.dart';

/// Asks when to plan [dish], named [name], on the plan sheet. It starts on
/// [preferredDay] when that can be planned, and on the meal of the day it
/// is [now]. Gives the planned meal, or null when the sheet was closed.
///
/// The caller saves it with `MealPlanStore.add` and calls [showPlanned].
Future<MealLog?> askPlan(
  BuildContext context, {
  required MealDish dish,
  required String name,
  required DateTime now,
  required String languageCode,
  DateTime? preferredDay,
}) async {
  final texts = AppLocalizations.of(context);
  final today = DateTime(now.year, now.month, now.day);
  final days = PlanDays.choices(today);

  final choice = await showPlanSheet(
    context,
    dish: name,
    days: days,
    firstDay: PlanDays.firstChoice(today, preferredDay),
    slotNames: [for (final slot in MealSlot.values) mealSlotName(texts, slot)],
    firstSlot: MealSlotPicker.at(now).index,
    languageCode: languageCode,
  );
  if (choice == null) return null;

  return MealLog(
    date: choice.day,
    slot: MealSlot.values[choice.slotIndex],
    dish: dish,
  );
}

/// Says in a toast on which day and at which meal [plan] was planned.
void showPlanned(BuildContext context, MealLog plan, String languageCode) {
  final texts = AppLocalizations.of(context);
  final day = DateFormat.EEEE(languageCode).format(plan.date);

  AppToast.show(
    context,
    title: texts.planAdded,
    message: texts.planAddedWhen(
      capitalizeFirst(day, languageCode),
      mealSlotName(texts, plan.slot),
    ),
  );
}
