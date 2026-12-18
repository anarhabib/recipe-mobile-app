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
  String get welcomeStartCooking => 'Start cooking';

  @override
  String welcomeStep(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get discoverGreeting => 'Hello!';

  @override
  String get discoverQuestion => 'What are we cooking tonight?';

  @override
  String get discoverSearchHint => 'Search a dish or ingredient';

  @override
  String get discoverKitchens => 'Kitchens';

  @override
  String discoverTonight(String kitchen) {
    return 'Tonight: $kitchen kitchen';
  }

  @override
  String get discoverNoRecipe => 'No recipes from this kitchen yet.';

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Carbs';

  @override
  String gramsShort(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString g';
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

    return '$minutesString min · $kcalString kcal';
  }

  @override
  String get discoverSaveRecipe => 'Save recipe';

  @override
  String get discoverCookThis => 'Cook this';

  @override
  String get discoverAddToBasket => 'Add ingredients to basket';

  @override
  String get discoverTodaySoFar => 'Today so far';

  @override
  String discoverTodayKcal(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '$eatenString of $goalString kcal';
  }

  @override
  String get discoverLoading => 'Loading recipes';

  @override
  String get discoverLoadError => 'Couldn\'t load the recipes.';

  @override
  String get retry => 'Try again';
}
