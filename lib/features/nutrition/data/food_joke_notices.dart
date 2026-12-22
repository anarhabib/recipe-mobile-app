import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/food_joke_text.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/features/nutrition/data/food_joke_today.dart';
import 'package:mise/features/nutrition/data/food_jokes_on.dart';
import 'package:mise/features/nutrition/data/goal_notices_on.dart';
import 'package:mise/features/nutrition/data/goal_notifier_provider.dart';
import 'package:mise/features/nutrition/data/today_left.dart';
import 'package:mise/features/nutrition/domain/entities/food_joke.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_joke_notices.g.dart';

/// Sends the day's joke to the phone as soon as the meal is written down,
/// at most once a day. `App` holds it.
///
/// Over the calorie goal it stays quiet: `GoalNotices` speaks then, and two
/// notifications about one meal are too many. The Diary still has the joke.
@Riverpod(keepAlive: true)
class FoodJokeNotices extends _$FoodJokeNotices {
  ({DateTime date, bool hasJoke})? _last;
  DateTime? _toldOn;

  @override
  Future<void> build() async {
    final isOn =
        ref.watch(foodJokesOnProvider) && ref.watch(goalNoticesOnProvider);
    if (!isOn) {
      _last = null;

      return;
    }

    final date = ref.watch(todayProvider);
    final (FoodJoke? joke, double left) found;
    try {
      found = (
        await ref.watch(foodJokeTodayProvider.future),
        (await ref.watch(todayLeftProvider.future)).calories,
      );
    } on Failure {
      return;
    }
    // A newer start has taken over.
    if (!ref.mounted) return;

    final (joke, left) = found;
    final before = _last;
    _last = (date: date, hasJoke: joke != null);

    // A meal from before the app was opened is no news.
    final isNew = before != null && before.date == date && !before.hasJoke;
    if (joke == null || !isNew || _toldOn == date || left <= 0) return;

    _toldOn = date;
    await _tell(joke);
  }

  Future<void> _tell(FoodJoke joke) {
    final locale = ref.read(appLocaleProvider);
    final text = foodJokeText(
      lookupAppLocalizations(locale),
      joke,
      dish: joke.meal.nameIn(locale.languageCode),
    );

    return ref.read(phoneGoalNoticesProvider).joke(text);
  }
}
