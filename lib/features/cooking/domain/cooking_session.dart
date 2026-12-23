import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/cooking/domain/step_timer.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe_step.dart';

part 'cooking_session.freezed.dart';

/// One time cooking [recipe]: which step the cook is on, and its timer.
@freezed
abstract class CookingSession with _$CookingSession {
  const factory({
    required Recipe recipe,

    /// Counts from 0. Always a step the recipe has.
    required int stepIndex,

    /// Null on a step without a set time, such as chopping herbs.
    required StepTimer? timer,

    /// Whether the last move went to a later step, so the text slides in
    /// from the right side.
    @Default(true) bool movedForward,
  }) = _CookingSession;

  const new _();

  /// Starts at the first step. The recipe must have at least one.
  factory start(Recipe recipe) {
    return CookingSession(
      recipe: recipe,
      stepIndex: 0,
      timer: _timerFor(recipe.steps.first),
    );
  }

  int get stepCount => recipe.steps.length;

  RecipeStep get step => recipe.steps[stepIndex];

  bool get isFirst => stepIndex == 0;

  bool get isLast => stepIndex == stepCount - 1;

  /// The ingredients this step uses, in the order the step lists them.
  List<Ingredient> get stepIngredients {
    final byId = {
      for (final line in recipe.ingredients)
        line.ingredient.id: line.ingredient,
    };

    return [for (final id in step.ingredientIds) ?byId[id]];
  }

  /// How full the progress segment of step [index] is, from 0 to 1.
  /// Earlier steps are full, and the current one follows its timer.
  double progressOf(int index) {
    if (index < stepIndex) return 1;
    if (index > stepIndex) return 0;

    return timer?.progress ?? 0;
  }

  CookingSession next() => isLast ? this : _moveTo(stepIndex + 1);

  CookingSession previous() => isFirst ? this : _moveTo(stepIndex - 1);

  /// The step the cook picked in the list. An index the recipe doesn't have
  /// changes nothing.
  CookingSession goTo(int index) {
    final isStep = index >= 0 && index < stepCount;

    return isStep && index != stepIndex ? _moveTo(index) : this;
  }

  /// Every step opens with its own full timer.
  CookingSession _moveTo(int index) {
    return copyWith(
      stepIndex: index,
      timer: _timerFor(recipe.steps[index]),
      movedForward: index > stepIndex,
    );
  }

  static StepTimer? _timerFor(RecipeStep step) {
    final time = step.timer;

    return time == null ? null : StepTimer.ready(time);
  }
}
