// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Mise';

  @override
  String get navDiscover => 'Kəşf';

  @override
  String get navDiary => 'Gündəlik';

  @override
  String get navBasket => 'Səbət';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSearch => 'Resept axtar';

  @override
  String get navSearchHint => 'Plov, mərci, reyhan…';

  @override
  String get navSearchClose => 'Axtarışı bağla';

  @override
  String navBackToTab(String tab) {
    return '$tab bölməsinə qayıt';
  }

  @override
  String get logoWordmark => 'mise';

  @override
  String get languageSwitchLabel => 'Dil';

  @override
  String get welcomeSkip => 'Keç';

  @override
  String get welcomeHeadlineLine1 => 'Hər mətbəx,';

  @override
  String get welcomeHeadlineLine2 => 'bir boşqab,';

  @override
  String get welcomeHeadlineLine3 => 'addım-addım.';

  @override
  String get welcomeBody =>
      'Dünya mətbəxlərindən reseptlər bişir, hər boşqabın bədəninə nə verdiyini gör və inqrediyentləri evə sifariş et.';

  @override
  String welcomeTagProtein(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString q zülal';
  }

  @override
  String welcomeTagKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kkal';
  }

  @override
  String get welcomeTagKitchen => 'Azərbaycan mətbəxi';

  @override
  String get welcomeStartCooking => 'Bişirməyə başla';

  @override
  String welcomeStep(int current, int total) {
    return 'Addım $current / $total';
  }

  @override
  String get discoverGreeting => 'Salam!';

  @override
  String get discoverQuestion => 'Bu axşam nə bişirək?';

  @override
  String get discoverSearchHint => 'Yemək və ya inqrediyent axtar';

  @override
  String get discoverKitchens => 'Mətbəxlər';

  @override
  String discoverTonight(String kitchen) {
    return 'Bu axşam: $kitchen mətbəxi';
  }

  @override
  String get discoverNoRecipe => 'Bu mətbəxdən hələ resept yoxdur.';

  @override
  String get macroProtein => 'Zülal';

  @override
  String get macroCarbs => 'Karbohidrat';

  @override
  String gramsShort(int grams) {
    final intl.NumberFormat gramsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String gramsString = gramsNumberFormat.format(grams);

    return '$gramsString q';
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

    return '$minutesString dəq · $kcalString kkal';
  }

  @override
  String get discoverSaveRecipe => 'Resepti saxla';

  @override
  String get discoverCookThis => 'Bunu bişir';

  @override
  String get discoverAddToBasket => 'İnqrediyentləri səbətə əlavə et';

  @override
  String get discoverTodaySoFar => 'Bu gün indiyədək';

  @override
  String discoverTodayKcal(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '$eatenString / $goalString kkal';
  }

  @override
  String get discoverLoading => 'Reseptlər yüklənir';

  @override
  String get discoverLoadError => 'Reseptləri yükləmək alınmadı.';

  @override
  String get retry => 'Yenidən cəhd et';
}
