// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Mise';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navDiary => 'Diary';

  @override
  String get navBasket => 'Basket';

  @override
  String get navProfile => 'Profile';

  @override
  String get navSearch => 'Search recipes';

  @override
  String get navSearchHint => 'Plov, lentils, basil…';

  @override
  String get navSearchClose => 'Close search';

  @override
  String navBackToTab(String tab) {
    return 'Back to $tab';
  }

  @override
  String get logoWordmark => 'mise';

  @override
  String get languageSwitchLabel => 'Language';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String get welcomeHeadlineLine1 => 'Every kitchen,';

  @override
  String get welcomeHeadlineLine2 => 'one plate';

  @override
  String get welcomeHeadlineLine3 => 'at a time.';

  @override
  String get welcomeBody =>
      'Cook recipes from kitchens around the world, see what each plate gives your body, and get the ingredients delivered.';

  @override
  String welcomeTagProtein(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString g protein';
  }

  @override
  String welcomeTagKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kcal';
  }

  @override
  String get welcomeTagKitchen => 'Azerbaijani kitchen';

  @override
  String get welcomeTagDish => 'Shah plov';

  @override
  String get welcomeStartCooking => 'Start cooking';

  @override
  String welcomeStep(int current, int total) {
    return 'Step $current of $total';
  }
}
