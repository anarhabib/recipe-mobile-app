import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/cooking/data/exact_alarm_asked.dart';
import 'package:mise/features/cooking/data/screen_awake.dart';
import 'package:mise/features/cooking/data/timer_alarm.dart';
import 'package:mise/features/cooking/data/timer_notices.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/domain/step_alarm.dart';
import 'package:mise/features/cooking/domain/step_timer.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cook_mode_controller.g.dart';

/// Runs How to make for one recipe: moves between steps and counts the
/// step's timer down every second. It rings when the time is up, shows the
/// timer on the lock screen, and keeps the phone's screen on.
///
/// It is dropped when the screen closes, which stops all of that.
@riverpod
class CookModeController extends _$CookModeController {
  Timer? _clock;
  late StepAlarm _alarm;

  @override
  Future<CookingSession> build(String recipeId) async {
    ref.onDispose(_stopClock);
    _keepScreenOn();
    _followLifecycle();
    _alarm = StepAlarm(
      notifier: ref.watch(timerNoticesProvider),
      ring: ref.watch(timerAlarmProvider),
    );
    ref.onDispose(_alarm.stop);

    return CookingSession.start(await _loadRecipe());
  }

  /// The recipe together with its steps.
  Future<Recipe> _loadRecipe() async {
    final repository = ref.watch(recipeRepositoryProvider);
    final recipe = _valueOf(await repository.recipeById(recipeId));
    final steps = _valueOf(await repository.recipeSteps(recipeId));
    if (steps.isEmpty) {
      throw DataFailure(StateError('No steps in $recipeId'));
    }

    return recipe.copyWith(steps: steps);
  }

  // A failure becomes Riverpod's error state, which the screen shows.
  static T _valueOf<T>(Result<T> result) {
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  void nextStep() => _move((session) => session.next());

  void previousStep() => _move((session) => session.previous());

  void goToStep(int index) => _move((session) => session.goTo(index));

  /// Writes the finished dish into the diary.
  Future<void> logMeal() {
    return ref.read(mealLogStoreProvider.notifier).logNow(recipeId);
  }

  /// Opens the phone's settings page for exact alarms.
  Future<void> openExactSettings() {
    return ref.read(timerNoticesProvider).openExactSettings();
  }

  /// Starts, pauses, continues or restarts the step's timer.
  ///
  /// Gives true when the user should be asked to allow exact alarms. That
  /// happens only once.
  Future<bool> toggleTimer() async {
    final session = state.value;
    final timer = session?.timer;
    if (session == null || timer == null) return false;

    _stopClock();
    final now = ref.read(clockProvider)();
    if (timer.isRunning) {
      _show(session, timer.pause(now));
      _alarm.stop();

      return false;
    }

    final started = timer.start(now);
    _show(session, started);
    _clock = Timer.periodic(AppDurations.timerTick, (_) => _tick());

    return await _startAlarm(session, started.endsAt ?? now);
  }

  Future<bool> _startAlarm(CookingSession session, DateTime endsAt) async {
    final languageCode = ref.read(appLocaleProvider).languageCode;
    final access = await _alarm.start((
      endsAt: endsAt,
      stepTitle: session.step.title.resolve(languageCode),
      recipeTitle: session.recipe.title.resolve(languageCode),
    ));
    if (!ref.mounted || access != .inexact) return false;
    if (ref.read(exactAlarmAskedProvider)) return false;

    ref.read(exactAlarmAskedProvider.notifier).markAsked();

    return true;
  }

  void _keepScreenOn() {
    final keepAwake = ref.watch(screenAwakeProvider);
    unawaited(keepAwake(on: true));
    ref.onDispose(() => unawaited(keepAwake(on: false)));
  }

  /// The phone may pause the app in the background. Back in front, the timer
  /// shows the right time at once instead of at the next second.
  void _followLifecycle() {
    final lifecycle = AppLifecycleListener(onResume: _onResume);
    ref.onDispose(lifecycle.dispose);
  }

  void _onResume() {
    _tick();
    // The cook has seen it now, so the phone's notification can go.
    if (state.value?.timer?.isDone ?? false) _alarm.stop();
    unawaited(_alarm.refresh());
  }

  void _tick() {
    final session = state.value;
    final timer = session?.timer?.tick(ref.read(clockProvider)());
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
    _alarm.stop();
    state = AsyncData(moved);
  }

  /// Shows [timer], and rings once when it has just finished.
  void _show(CookingSession session, StepTimer timer) {
    final wasDone = session.timer?.isDone ?? false;
    state = AsyncData(session.copyWith(timer: timer));
    if (!timer.isDone || wasDone) return;

    _alarm.finish(now: ref.read(clockProvider)(), isInFront: _isInFront);
  }

  /// Whether the user sees the app. Null means it has just started.
  static bool get _isInFront {
    return switch (WidgetsBinding.instance.lifecycleState) {
      null || .resumed || .inactive => true,
      .hidden || .paused || .detached => false,
    };
  }

  void _stopClock() {
    _clock?.cancel();
    _clock = null;
  }
}
