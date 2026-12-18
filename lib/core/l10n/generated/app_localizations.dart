import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_az.dart';
import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('az'),
    Locale('en'),
    Locale('ru'),
  ];

  /// The app's name, shown in the phone's app switcher. Not translated.
  ///
  /// In az, this message translates to:
  /// **'Mise'**
  String get appTitle;

  /// Bottom nav tab and the title of the Discover tab (recipes by kitchen).
  ///
  /// In az, this message translates to:
  /// **'Kəşf'**
  String get navDiscover;

  /// Bottom nav tab and the title of the nutrition diary tab.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik'**
  String get navDiary;

  /// Bottom nav tab and the title of the shopping basket tab.
  ///
  /// In az, this message translates to:
  /// **'Səbət'**
  String get navBasket;

  /// Bottom nav tab and the title of the Profile tab.
  ///
  /// In az, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// Screen reader name of the round Search button next to the tab bar.
  ///
  /// In az, this message translates to:
  /// **'Resept axtar'**
  String get navSearch;

  /// Placeholder in the open search field in the tab bar. Example dishes and ingredients.
  ///
  /// In az, this message translates to:
  /// **'Plov, mərci, reyhan…'**
  String get navSearchHint;

  /// Screen reader name of the close button in the open search field.
  ///
  /// In az, this message translates to:
  /// **'Axtarışı bağla'**
  String get navSearchClose;

  /// Screen reader name of the small circle that replaces the tabs while search is open. Tapping it closes search.
  ///
  /// In az, this message translates to:
  /// **'{tab} bölməsinə qayıt'**
  String navBackToTab(String tab);

  /// The lowercase wordmark in the logo, followed by a colored dot. Not translated.
  ///
  /// In az, this message translates to:
  /// **'mise'**
  String get logoWordmark;

  /// Screen reader name of the AZ / RU / EN switch.
  ///
  /// In az, this message translates to:
  /// **'Dil'**
  String get languageSwitchLabel;

  /// Top-right link on Welcome that opens Discover.
  ///
  /// In az, this message translates to:
  /// **'Keç'**
  String get welcomeSkip;

  /// Welcome headline, line 1 of 3. The three lines read as one sentence.
  ///
  /// In az, this message translates to:
  /// **'Hər mətbəx,'**
  String get welcomeHeadlineLine1;

  /// Welcome headline, line 2 of 3. Shown in olive after a fork-and-knife pill. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'bir boşqab,'**
  String get welcomeHeadlineLine2;

  /// Welcome headline, line 3 of 3.
  ///
  /// In az, this message translates to:
  /// **'addım-addım.'**
  String get welcomeHeadlineLine3;

  /// Paragraph under the Welcome headline.
  ///
  /// In az, this message translates to:
  /// **'Dünya mətbəxlərindən reseptlər bişir, hər boşqabın bədəninə nə verdiyini gör və inqrediyentləri evə sifariş et.'**
  String get welcomeBody;

  /// Floating tag next to the Welcome photo: protein per serving of the dish, calculated from the seed.
  ///
  /// In az, this message translates to:
  /// **'{grams} q zülal'**
  String welcomeTagProtein(int grams);

  /// Floating tag next to the Welcome photo: calories per serving of the dish, calculated from the seed.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal'**
  String welcomeTagKcal(int kcal);

  /// Small line above the dish name on a Welcome tag.
  ///
  /// In az, this message translates to:
  /// **'Azərbaycan mətbəxi'**
  String get welcomeTagKitchen;

  /// Main button on Welcome. Opens Discover.
  ///
  /// In az, this message translates to:
  /// **'Bişirməyə başla'**
  String get welcomeStartCooking;

  /// Screen reader text for the page dots on Welcome.
  ///
  /// In az, this message translates to:
  /// **'Addım {current} / {total}'**
  String welcomeStep(int current, int total);

  /// Greeting at the top of Discover. No name until there are accounts.
  ///
  /// In az, this message translates to:
  /// **'Salam!'**
  String get discoverGreeting;

  /// Line under the Discover greeting.
  ///
  /// In az, this message translates to:
  /// **'Bu axşam nə bişirək?'**
  String get discoverQuestion;

  /// Section title above the kitchen selector on Discover.
  ///
  /// In az, this message translates to:
  /// **'Mətbəxlər'**
  String get discoverKitchens;

  /// Section title above tonight's recipe card. {kitchen} is the kitchen's name, such as Azərbaycan, and is not declined.
  ///
  /// In az, this message translates to:
  /// **'Bu axşam: {kitchen} mətbəxi'**
  String discoverTonight(String kitchen);

  /// Shown instead of the recipe card when a kitchen has no recipes.
  ///
  /// In az, this message translates to:
  /// **'Bu mətbəxdən hələ resept yoxdur.'**
  String get discoverNoRecipe;

  /// Nutrient name next to an amount in grams.
  ///
  /// In az, this message translates to:
  /// **'Zülal'**
  String get macroProtein;

  /// Nutrient name next to an amount in grams.
  ///
  /// In az, this message translates to:
  /// **'Karbohidrat'**
  String get macroCarbs;

  /// An amount in grams, such as protein in a serving.
  ///
  /// In az, this message translates to:
  /// **'{grams} q'**
  String gramsShort(int grams);

  /// Cooking time and calories per serving on the recipe card.
  ///
  /// In az, this message translates to:
  /// **'{minutes} dəq · {kcal} kkal'**
  String discoverRecipeMeta(int minutes, int kcal);

  /// Screen reader name of the heart button on the recipe card.
  ///
  /// In az, this message translates to:
  /// **'Resepti saxla'**
  String get discoverSaveRecipe;

  /// Dark button under the recipe card. Opens the recipe.
  ///
  /// In az, this message translates to:
  /// **'Bunu bişir'**
  String get discoverCookThis;

  /// Screen reader name of the + button next to Cook this.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyentləri səbətə əlavə et'**
  String get discoverAddToBasket;

  /// Screen reader text while Discover loads.
  ///
  /// In az, this message translates to:
  /// **'Reseptlər yüklənir'**
  String get discoverLoading;

  /// Shown on Discover when the recipes can't be read.
  ///
  /// In az, this message translates to:
  /// **'Reseptləri yükləmək alınmadı.'**
  String get discoverLoadError;

  /// Button that tries a failed action again.
  ///
  /// In az, this message translates to:
  /// **'Yenidən cəhd et'**
  String get retry;

  /// Screen reader name of a back button.
  ///
  /// In az, this message translates to:
  /// **'Geri'**
  String get back;

  /// Line above the dish name on Recipe detail: kitchen name (not declined), cooking time and difficulty.
  ///
  /// In az, this message translates to:
  /// **'{kitchen} · {minutes} dəq · {difficulty}'**
  String recipeMeta(String kitchen, int minutes, String difficulty);

  /// How hard a recipe is.
  ///
  /// In az, this message translates to:
  /// **'Asan'**
  String get difficultyEasy;

  /// How hard a recipe is.
  ///
  /// In az, this message translates to:
  /// **'Orta'**
  String get difficultyMedium;

  /// How hard a recipe is.
  ///
  /// In az, this message translates to:
  /// **'Çətin'**
  String get difficultyHard;

  /// Small word under the number in the servings stepper. Only the word is shown; the number is above it.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{porsiya}}'**
  String recipeServingsUnit(int count);

  /// Screen reader name of the − button in the servings stepper.
  ///
  /// In az, this message translates to:
  /// **'Porsiyanı azalt'**
  String get recipeServingsLess;

  /// Screen reader name of the + button in the servings stepper.
  ///
  /// In az, this message translates to:
  /// **'Porsiyanı artır'**
  String get recipeServingsMore;

  /// Unit under the calorie number in the ring.
  ///
  /// In az, this message translates to:
  /// **'kkal'**
  String get kcalUnit;

  /// Nutrient name next to an amount in grams.
  ///
  /// In az, this message translates to:
  /// **'Yağ'**
  String get macroFat;

  /// Section title above the ingredient list.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyentlər'**
  String get recipeIngredients;

  /// Hint next to the Ingredients title: tapping an ingredient marks it as already at home.
  ///
  /// In az, this message translates to:
  /// **'Evdə olanlara toxun'**
  String get recipeIngredientsHint;

  /// An ingredient amount in grams.
  ///
  /// In az, this message translates to:
  /// **'{amount} q'**
  String amountGrams(num amount);

  /// An ingredient amount counted in pieces, such as onions. Can be a half (0,5).
  ///
  /// In az, this message translates to:
  /// **'{amount} ədəd'**
  String amountPieces(num amount);

  /// An ingredient amount counted in sheets, such as thin lavash. Can be a half (0,5).
  ///
  /// In az, this message translates to:
  /// **'{amount} vərəq'**
  String amountSheets(num amount);

  /// An ingredient amount in tablespoons. Can be a half (0,5).
  ///
  /// In az, this message translates to:
  /// **'{amount} xörək qaşığı'**
  String amountTablespoons(num amount);

  /// An ingredient amount counted in garlic cloves. Can be a half (0,5).
  ///
  /// In az, this message translates to:
  /// **'{amount} diş'**
  String amountCloves(num amount);

  /// Dark button at the bottom of Recipe detail. Opens step-by-step cooking.
  ///
  /// In az, this message translates to:
  /// **'Necə bişirilir'**
  String get recipeHowToMake;

  /// Olive button at the bottom of Recipe detail: puts the ingredients not ticked as at home into the basket.
  ///
  /// In az, this message translates to:
  /// **'{count} məhsulu səbətə at'**
  String recipeAddMissing(int count);

  /// Shown on the basket button when every ingredient is ticked as at home. Nothing to add.
  ///
  /// In az, this message translates to:
  /// **'Hamısı evdə var'**
  String get recipeAllAtHome;

  /// The basket button after the ingredients were added. Opens the basket.
  ///
  /// In az, this message translates to:
  /// **'Səbətdədir · Bax'**
  String get recipeInBasket;

  /// Screen reader text while Recipe detail loads.
  ///
  /// In az, this message translates to:
  /// **'Resept yüklənir'**
  String get recipeLoading;

  /// Shown on Recipe detail when the recipe can't be read.
  ///
  /// In az, this message translates to:
  /// **'Resepti yükləmək alınmadı.'**
  String get recipeLoadError;

  /// Shown on Recipe detail when no recipe has the id in the link.
  ///
  /// In az, this message translates to:
  /// **'Bu resept tapılmadı.'**
  String get recipeNotFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['az', 'en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'az':
      return AppLocalizationsAz();
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
