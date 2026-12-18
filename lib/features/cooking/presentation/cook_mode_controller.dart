import 'dart:async';

import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/domain/step_timer.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cook_mode_controller.g.dart';

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second.
///
/// It is dropped when the screen closes, which also stops the clock.
@riverpod
class CookModeController extends _$CookModeController {
  Timer? _clock;

  @override
  Future<CookingSession> build(String recipeId) async {
    ref.onDispose(_stopClock);
    final result = await ref
        .watch(recipeRepositoryProvider)
        .recipeById(recipeId);

    final recipe = switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
    if (recipe.steps.isEmpty) {
      throw DataFailure(StateError('No steps in $recipeId'));
    }

    return CookingSession.start(recipe);
  }

  void nextStep() => _move((session) => session.next());

  void previousStep() => _move((session) => session.previous());

  /// Writes the finished dish into the diary.
  Future<void> logMeal() {
    return ref.read(mealLogStoreProvider.notifier).logNow(recipeId);
  }

  /// Starts, pauses, continues or restarts the step's timer.
  void toggleTimer() {
    final session = state.value;
    final timer = session?.timer;
    if (session == null || timer == null) return;

    _stopClock();
    if (timer.isRunning) {
      _show(session, timer.pause());

      return;
    }

    _show(session, timer.start());
    _clock = Timer.periodic(AppDurations.timerTick, (_) => _tick());
  }

  void _tick() {
    final session = state.value;
    final timer = session?.timer?.tick();
    if (session == null || timer == null) return;

    if (timer.isDone) _stopClock();
    _show(session, timer);
  }

  void _move(CookingSession Function(CookingSession session) move) {
    final session = state.value;
    if (session == null) return;

    final moved = move(session);
    // Already at the first or last step: a running timer keeps going.
    if (moved.stepIndex == session.stepIndex) return;

    _stopClock();
    state = AsyncData(moved);
  }

  void _show(CookingSession session, StepTimer timer) {
    state = AsyncData(session.copyWith(timer: timer));
  }

  void _stopClock() {
    _clock?.cancel();
    _clock = null;
  }
}
