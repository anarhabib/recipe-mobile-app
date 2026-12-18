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
  String get welcomeTagDish => 'Шах-плов';

  @override
  String get welcomeStartCooking => 'Начать готовить';

  @override
  String welcomeStep(int current, int total) {
    return 'Шаг $current из $total';
  }
}
