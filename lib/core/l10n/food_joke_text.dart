import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/nutrition/domain/entities/food_joke.dart';
import 'package:nush/features/nutrition/domain/entities/goal_notice.dart';

/// The joke in the user's language, another one every day. It sounds like a
/// friend, and is never about the person's body or willpower.
GoalNotice foodJokeText(
  AppLocalizations texts,
  FoodJoke joke, {
  required String dish,
}) {
  final jokes = switch (joke.problem) {
    .processedMeat => [
      (title: texts.jokeMeatTitle1, body: texts.jokeMeatBody1),
      (title: texts.jokeMeatTitle2, body: texts.jokeMeatBody2),
    ],
    .salt => [
      (title: texts.jokeSaltTitle1, body: texts.jokeSaltBody1),
      (title: texts.jokeSaltTitle2, body: texts.jokeSaltBody2),
      (title: texts.jokeSaltTitle3, body: texts.jokeSaltBody3),
    ],
    .saturates => [
      (title: texts.jokeFatTitle1, body: texts.jokeFatBody1),
      (title: texts.jokeFatTitle2(dish), body: texts.jokeFatBody2),
    ],
    .addedSugar => [
      (title: texts.jokeSugarTitle1, body: texts.jokeSugarBody1),
      (title: texts.jokeSugarTitle2, body: null),
    ],
    .fewVegetables => [
      (title: texts.jokeGreensTitle1, body: null),
      (title: texts.jokeGreensTitle2, body: texts.jokeGreensBody2),
    ],
  };

  return jokes[joke.dayNumber % jokes.length];
}
