import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/widgets/ask_plan.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/data/own_meals.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/photo_draft.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:nush/features/nutrition/presentation/screens/meal_line_editing.dart';
import 'package:nush/features/nutrition/presentation/screens/photo_meal_editing.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_body.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_name_field.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_title.dart';
import 'package:nush/features/planner/data/meal_plan_store.dart';

/// Where the user puts a meal together from ingredients and sees its
/// numbers at once. Without [mealId] it makes a new meal and writes one
/// serving into the diary, or with [planDay] asks when to plan it; with
/// [mealId], it changes that saved meal.
/// Design: `design/screens/OwnMeal.dc.html`, screen 2.
class OwnMealScreen extends ConsumerStatefulWidget {
  const new({
    this.mealId,
    this.draft,
    this.photoDraft,
    this.planDay,
    super.key,
  });

  final String? mealId;

  /// A new meal that is already filled in, such as from a photo.
  final OwnMeal? draft;

  /// A new meal judged from a photo, shown with that photo.
  final PhotoDraft? photoDraft;
  final DateTime? planDay;

  @override
  ConsumerState<OwnMealScreen> createState() => _OwnMealScreenState();
}

class _OwnMealScreenState extends ConsumerState<OwnMealScreen>
    with MealLineEditing, PhotoMealEditing {
  @override
  late PhotoDraft? draft = widget.photoDraft;
  @override
  late OwnMeal meal =
      widget.photoDraft?.meal ??
      widget.draft ??
      ref.read(ownMealsProvider.notifier).byIdOrNew(widget.mealId);
  @override
  late final name = TextEditingController(text: meal.name);
  var _servingsRose = true;

  @override
  bool showsProblem = false;

  bool get _isNew => widget.mealId == null;

  @override
  void initState() {
    super.initState();
    name.addListener(_nameChanged);
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  void _nameChanged() => setState(() => meal = meal.copyWith(name: name.text));

  @override
  void close() {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.diary.name);
  }

  void _setServings(int servings) {
    setState(() {
      _servingsRose = servings > meal.servings;
      meal = OwnMealEdits.withServings(meal, servings);
    });
  }

  @override
  Future<void> save() async {
    final recipeId = unchangedRecipeId;
    if (recipeId != null) {
      unawaited(ref.read(mealLogStoreProvider.notifier).logNow(recipeId));

      return close();
    }

    final named = meal.copyWith(name: meal.name.trim());
    if (!OwnMealEdits.canSave(named)) {
      return setState(() => showsProblem = true);
    }

    ref.read(ownMealsProvider.notifier).save(named);
    if (_isNew && widget.planDay != null) return await _plan(named);
    if (_isNew) {
      unawaited(ref.read(mealLogStoreProvider.notifier).logOwnNow(named.id));
    }
    close();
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
    close();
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

    if ((draft, ingredients) case (final draft?, AsyncData(:final value))) {
      return photoView(draft, {
        for (final ingredient in value) ingredient.id: ingredient,
      }, languageCode);
    }

    return LightPage(
      onBack: close,
      children: [
        RiseIn(child: OwnMealTitle(isEstimate: meal.isEstimate)),
        RiseIn(order: 1, child: OwnMealNameField(controller: name)),
        ...switch (ingredients) {
          AsyncData(:final value) => [
            OwnMealBody(
              summary: OwnMealCalculator.summarize(meal, {
                for (final ingredient in value) ingredient.id: ingredient,
              }),
              languageCode: languageCode,
              servingsRose: _servingsRose,
              problem: showsProblem && !OwnMealEdits.canSave(meal)
                  ? texts.ownMealProblem
                  : null,
              saveLabel: _saveLabel(texts),
              onServings: _setServings,
              onAdd: () => addIngredient(languageCode),
              onChange: (line) =>
                  askAmount(line.ingredient, line.amount, languageCode),
              onRemove: remove,
              onSwap: (line) => unawaited(swap(line)),
              onSave: () => unawaited(save()),
            ),
          ],
          AsyncError() => [Text(texts.ownMealLoadFailed, textAlign: .center)],
          _ => const <Widget>[],
        },
      ],
    );
  }
}
