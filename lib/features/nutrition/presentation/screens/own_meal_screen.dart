import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/core/widgets/ask_plan.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/data/own_meals.dart';
import 'package:mise/features/nutrition/domain/entities/meal_dish.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:mise/features/nutrition/presentation/widgets/amount_sheet.dart';
import 'package:mise/features/nutrition/presentation/widgets/ingredient_picker_sheet.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_body.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_name_field.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_title.dart';
import 'package:mise/features/planner/data/meal_plan_store.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';
import 'package:mise/features/recipes/domain/entities/recipe_ingredient.dart';

/// Where the user puts a meal together from ingredients and sees its
/// numbers at once. Without [mealId] it makes a new meal and writes one
/// serving into the diary, or with [planDay] asks when to plan it; with
/// [mealId], it changes that saved meal.
/// Design: `design/screens/OwnMeal.dc.html`, screen 2.
class OwnMealScreen extends ConsumerStatefulWidget {
  const new({this.mealId, this.planDay, super.key});

  final String? mealId;
  final DateTime? planDay;

  @override
  ConsumerState<OwnMealScreen> createState() => _OwnMealScreenState();
}

class _OwnMealScreenState extends ConsumerState<OwnMealScreen> {
  late OwnMeal _meal = _startingMeal();
  late final _name = TextEditingController(text: _meal.name);
  var _servingsRose = true;

  /// Problems are named only after the first try.
  var _showsProblem = false;

  bool get _isNew => widget.mealId == null;

  OwnMeal _startingMeal() {
    final saved = ref.read(ownMealsProvider);
    for (final meal in saved) {
      if (meal.id == widget.mealId) return meal;
    }

    return OwnMeal(id: ref.read(ownMealsProvider.notifier).newId(), name: '');
  }

  @override
  void initState() {
    super.initState();
    _name.addListener(_nameChanged);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _nameChanged() =>
      setState(() => _meal = _meal.copyWith(name: _name.text));

  void _close() {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.diary.name);
  }

  void _setServings(int servings) {
    setState(() {
      _servingsRose = servings > _meal.servings;
      _meal = OwnMealEdits.withServings(_meal, servings);
    });
  }

  Future<void> _addIngredient(String languageCode) async {
    final ingredient = await showIngredientPicker(context);
    if (ingredient == null || !mounted) return;

    await _askAmount(
      ingredient,
      OwnMealEdits.firstAmount(ingredient.unit),
      languageCode,
    );
  }

  Future<void> _askAmount(
    Ingredient ingredient,
    double amount,
    String languageCode,
  ) async {
    final picked = await showAmountSheet(
      context,
      ingredient: ingredient,
      amount: amount,
      languageCode: languageCode,
    );
    if (picked == null || !mounted) return;

    setState(() => _meal = OwnMealEdits.withLine(_meal, ingredient.id, picked));
  }

  void _remove(RecipeIngredient line) {
    setState(() => _meal = OwnMealEdits.withoutLine(_meal, line.ingredient.id));
  }

  Future<void> _save() async {
    final meal = _meal.copyWith(name: _meal.name.trim());
    if (!OwnMealEdits.canSave(meal)) {
      return setState(() => _showsProblem = true);
    }

    ref.read(ownMealsProvider.notifier).save(meal);
    if (_isNew && widget.planDay != null) return await _plan(meal);
    if (_isNew) {
      unawaited(ref.read(mealLogStoreProvider.notifier).logOwnNow(meal.id));
    }
    _close();
  }

  /// The meal is saved either way; closing the sheet only skips the plan.
  Future<void> _plan(OwnMeal meal) async {
    final languageCode = ref.read(appLocaleProvider).languageCode;
    final plan = await askPlan(
      context,
      dish: MealDish.own(meal.id),
      name: meal.name,
      now: ref.read(clockProvider)(),
      languageCode: languageCode,
      preferredDay: widget.planDay,
    );
    if (!mounted) return;

    if (plan != null) {
      ref.read(mealPlanStoreProvider.notifier).add(plan);
      showPlanned(context, plan, languageCode);
    }
    _close();
  }

  String _saveLabel(AppLocalizations texts) {
    if (!_isNew) return texts.ownMealSave;

    return widget.planDay == null ? texts.ownMealLog : texts.recipePlan;
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final ingredients = ref.watch(allIngredientsProvider);

    return LightPage(
      onBack: _close,
      children: [
        const RiseIn(child: OwnMealTitle()),
        RiseIn(order: 1, child: OwnMealNameField(controller: _name)),
        ...switch (ingredients) {
          AsyncData(:final value) => [
            OwnMealBody(
              summary: OwnMealCalculator.summarize(_meal, {
                for (final ingredient in value) ingredient.id: ingredient,
              }),
              languageCode: languageCode,
              servingsRose: _servingsRose,
              problem: _showsProblem && !OwnMealEdits.canSave(_meal)
                  ? texts.ownMealProblem
                  : null,
              saveLabel: _saveLabel(texts),
              onServings: _setServings,
              onAdd: () => _addIngredient(languageCode),
              onChange: (line) =>
                  _askAmount(line.ingredient, line.amount, languageCode),
              onRemove: _remove,
              onSave: () => unawaited(_save()),
            ),
          ],
          AsyncError() => [Text(texts.ownMealLoadFailed, textAlign: .center)],
          _ => const <Widget>[],
        },
      ],
    );
  }
}
