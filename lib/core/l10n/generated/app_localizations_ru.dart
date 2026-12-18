// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Mise';

  @override
  String get navDiscover => 'Обзор';

  @override
  String get navDiary => 'Дневник';

  @override
  String get navBasket => 'Корзина';

  @override
  String get navProfile => 'Профиль';

  @override
  String get navSearch => 'Найти рецепт';

  @override
  String get navSearchHint => 'Плов, чечевица, базилик…';

  @override
  String get navSearchClose => 'Закрыть поиск';

  @override
  String navBackToTab(String tab) {
    return 'Вернуться в раздел «$tab»';
  }

  @override
  String get logoWordmark => 'mise';

  @override
  String get languageSwitchLabel => 'Язык';

  @override
  String get welcomeSkip => 'Пропустить';

  @override
  String get welcomeHeadlineLine1 => 'Каждая кухня —';

  @override
  String get welcomeHeadlineLine2 => 'тарелка';

  @override
  String get welcomeHeadlineLine3 => 'за тарелкой.';

  @override
  String get welcomeBody =>
      'Готовьте блюда кухонь мира, смотрите, что каждая тарелка даёт вашему телу, и заказывайте продукты домой.';

  @override
  String welcomeTagProtein(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString г белка';
  }

  @override
  String welcomeTagKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString ккал';
  }

  @override
  String get welcomeTagKitchen => 'Азербайджанская кухня';

  @override
  String get welcomeStartCooking => 'Начать готовить';

  @override
  String welcomeStep(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get discoverGreeting => 'Привет!';

  @override
  String get discoverQuestion => 'Что приготовим сегодня вечером?';

  @override
  String get discoverKitchens => 'Кухни';

  @override
  String discoverTonight(String kitchen) {
    return 'На ужин: $kitchen кухня';
  }

  @override
  String get discoverNoRecipe => 'Рецептов этой кухни пока нет.';

  @override
  String get macroProtein => 'Белки';

  @override
  String get macroCarbs => 'Углеводы';

  @override
  String gramsShort(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString г';
  }

  @override
  String discoverRecipeMeta(int minutes, int kcal) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$minutesString мин · $kcalString ккал';
  }

  @override
  String get discoverSaveRecipe => 'Сохранить рецепт';

  @override
  String get discoverCookThis => 'Готовить';

  @override
  String get discoverAddToBasket => 'Добавить продукты в корзину';

  @override
  String get discoverLoading => 'Загружаем рецепты';

  @override
  String get discoverLoadError => 'Не удалось загрузить рецепты.';

  @override
  String get retry => 'Повторить';

  @override
  String get back => 'Назад';

  @override
  String recipeMeta(String kitchen, int minutes, String difficulty) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$kitchen · $minutesString мин · $difficulty';
  }

  @override
  String get difficultyEasy => 'Легко';

  @override
  String get difficultyMedium => 'Средне';

  @override
  String get difficultyHard => 'Сложно';

  @override
  String recipeServingsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'порции',
      many: 'порций',
      few: 'порции',
      one: 'порция',
    );
    return '$_temp0';
  }

  @override
  String get recipeServingsLess => 'Меньше порций';

  @override
  String get recipeServingsMore => 'Больше порций';

  @override
  String get kcalUnit => 'ккал';

  @override
  String get macroFat => 'Жиры';

  @override
  String get recipeIngredients => 'Ингредиенты';

  @override
  String get recipeIngredientsHint => 'Отметьте, что есть дома';

  @override
  String amountGrams(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString г';
  }

  @override
  String amountPieces(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString шт.';
  }

  @override
  String amountSheets(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString листа',
      many: '$amountString листов',
      few: '$amountString листа',
      one: '$amountString лист',
    );
    return '$_temp0';
  }

  @override
  String amountTablespoons(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString ст. л.';
  }

  @override
  String amountCloves(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString зубчика',
      many: '$amountString зубчиков',
      few: '$amountString зубчика',
      one: '$amountString зубчик',
    );
    return '$_temp0';
  }

  @override
  String get recipeHowToMake => 'Как готовить';

  @override
  String recipeAddMissing(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В корзину $countString продукта',
      many: 'В корзину $countString продуктов',
      few: 'В корзину $countString продукта',
      one: 'В корзину $countString продукт',
    );
    return '$_temp0';
  }

  @override
  String get recipeAllAtHome => 'Всё есть дома';

  @override
  String get recipeInBasket => 'В корзине · Открыть';

  @override
  String get recipeLoading => 'Рецепт загружается';

  @override
  String get recipeLoadError => 'Не удалось загрузить рецепт.';

  @override
  String get recipeNotFound => 'Такой рецепт не найден.';
}
