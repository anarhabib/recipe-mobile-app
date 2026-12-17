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
  String get welcomeTagline => 'Каждая кухня — по одной тарелке.';

  @override
  String get navDiscover => 'Обзор';

  @override
  String get navDiary => 'Дневник';

  @override
  String get navBasket => 'Корзина';

  @override
  String get navProfile => 'Профиль';
}
