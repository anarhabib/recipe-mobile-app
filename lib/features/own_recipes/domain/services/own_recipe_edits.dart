import 'package:mise/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/own_step.dart';

/// The changes the user can make to an own recipe, and their limits.
abstract final class OwnRecipeEdits {
  static const minMinutes = 5;
  static const maxMinutes = 600;
  static const _minutesStep = 5;

  /// Above this many minutes, − and + move by [_longStep].
  static const _longFrom = 60;
  static const _longStep = 15;

  static const maxSteps = 30;

  /// A step longer than this is cut, so it fits the account's column.
  static const maxStepLength = 600;

  static const maxTimer = 240;

  static OwnRecipe withLine(OwnRecipe recipe, String id, double amount) {
    return recipe.copyWith(
      lines: OwnMealEdits.withLine(recipe.asMeal, id, amount).lines,
    );
  }

  static OwnRecipe withoutLine(OwnRecipe recipe, String id) {
    return recipe.copyWith(
      lines: OwnMealEdits.withoutLine(recipe.asMeal, id).lines,
    );
  }

  static OwnRecipe withServings(OwnRecipe recipe, int servings) {
    return recipe.copyWith(
      servings: OwnMealEdits.withServings(recipe.asMeal, servings).servings,
    );
  }

  /// The cooking time after − or +.
  static int nextMinutes(int minutes, {required bool isMore}) {
    return _next(minutes, isMore: isMore).clamp(minMinutes, maxMinutes);
  }

  /// The timer after − or +. Null is no timer, below the shortest one.
  static int? nextTimer(int? minutes, {required bool isMore}) {
    final now = minutes ?? 0;
    final next = now < _minutesStep || (now == _minutesStep && !isMore)
        ? now + (isMore ? 1 : -1)
        : _next(now, isMore: isMore);

    return next <= 0 ? null : next.clamp(1, maxTimer);
  }

  static int _next(int minutes, {required bool isMore}) {
    if (isMore) {
      return minutes + (minutes < _longFrom ? _minutesStep : _longStep);
    }

    return minutes - (minutes <= _longFrom ? _minutesStep : _longStep);
  }

  static OwnRecipe withNewStep(OwnRecipe recipe, OwnStep step) {
    if (recipe.steps.length >= maxSteps) return recipe;

    return recipe.copyWith(steps: [...recipe.steps, step]);
  }

  static OwnRecipe withStep(OwnRecipe recipe, int index, OwnStep step) {
    return recipe.copyWith(steps: [...recipe.steps]..[index] = step);
  }

  static OwnRecipe withoutStep(OwnRecipe recipe, int index) {
    return recipe.copyWith(steps: [...recipe.steps]..removeAt(index));
  }

  /// Moves the step at [from] to stand at [to] once it is taken out.
  static OwnRecipe withMovedStep(OwnRecipe recipe, int from, int to) {
    final steps = [...recipe.steps];
    final moved = steps.removeAt(from);

    return recipe.copyWith(steps: steps..insert(to, moved));
  }
}
