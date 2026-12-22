import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/nutrition/domain/entities/food_joke.dart';

/// The joke in the user's language, with a light next step under it. It is
/// always about the dish, never about the person.
({String title, String body}) foodJokeText(
  AppLocalizations texts,
  FoodJoke joke, {
  required String dish,
}) {
  final (first, second) = switch (joke.problem) {
    .processedMeat => (
      (title: texts.jokeMeatTitle1, body: texts.jokeMeatBody1(dish)),
      (title: texts.jokeMeatTitle2, body: texts.jokeMeatBody2(dish)),
    ),
    .salt => (
      (title: texts.jokeSaltTitle1, body: texts.jokeSaltBody1(dish)),
      (title: texts.jokeSaltTitle2, body: texts.jokeSaltBody2(dish)),
    ),
    .saturates => (
      (title: texts.jokeFatTitle1, body: texts.jokeFatBody1(dish)),
      (title: texts.jokeFatTitle2, body: texts.jokeFatBody2(dish)),
    ),
    .addedSugar => (
      (title: texts.jokeSugarTitle1, body: texts.jokeSugarBody1(dish)),
      (title: texts.jokeSugarTitle2, body: texts.jokeSugarBody2(dish)),
    ),
    .fewVegetables => (
      (title: texts.jokeGreensTitle1, body: texts.jokeGreensBody1(dish)),
      (title: texts.jokeGreensTitle2, body: texts.jokeGreensBody2(dish)),
    ),
  };

  return joke.isSecond ? second : first;
}
