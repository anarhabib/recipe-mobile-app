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
  /// **'Nush'**
  String get appTitle;

  /// Bottom nav tab and the title of the Discover tab (recipes by meal category).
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
  /// **'nush'**
  String get logoWordmark;

  /// Label of the language setting on Profile, and the screen reader name of both language switches.
  ///
  /// In az, this message translates to:
  /// **'Dil'**
  String get languageSwitchLabel;

  /// Top-right link on Welcome that opens Discover.
  ///
  /// In az, this message translates to:
  /// **'Keç'**
  String get welcomeSkip;

  /// Welcome page 1 headline, line 1 of 2, in a lighter weight. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Hər istəyə'**
  String get welcomeRecipesLight;

  /// Welcome page 1 headline, line 2 of 2, bold.
  ///
  /// In az, this message translates to:
  /// **'bir resept.'**
  String get welcomeRecipesBold;

  /// Welcome page 1: the swipe deck.
  ///
  /// In az, this message translates to:
  /// **'Dünya mətbəxlərindən reseptləri sürüşdürərək seç.'**
  String get welcomeRecipesFind;

  /// Welcome page 1: cooking mode.
  ///
  /// In az, this message translates to:
  /// **'Addım-addım bişir, taymer vaxtı özü saysın.'**
  String get welcomeRecipesCook;

  /// Welcome page 1: own recipes, which followers can see.
  ///
  /// In az, this message translates to:
  /// **'Öz reseptini yaz, dostlarınla paylaş.'**
  String get welcomeRecipesOwn;

  /// Welcome page 2 headline, line 1 of 2.
  ///
  /// In az, this message translates to:
  /// **'Nə yediyini'**
  String get welcomeDiaryLight;

  /// Welcome page 2 headline, line 2 of 2, bold.
  ///
  /// In az, this message translates to:
  /// **'rəqəmlə gör.'**
  String get welcomeDiaryBold;

  /// Welcome page 2: nutrition per serving.
  ///
  /// In az, this message translates to:
  /// **'Hər porsiyanın kalorisi, zülalı, yağı və karbohidratı.'**
  String get welcomeDiaryNutrition;

  /// Welcome page 2: the diary.
  ///
  /// In az, this message translates to:
  /// **'Yediyini bir toxunuşla gündəliyə yaz.'**
  String get welcomeDiaryLog;

  /// Welcome page 2: the weekly planner.
  ///
  /// In az, this message translates to:
  /// **'Həftənin yeməklərini əvvəlcədən planla.'**
  String get welcomeDiaryPlan;

  /// Welcome page 3 headline, line 1 of 2.
  ///
  /// In az, this message translates to:
  /// **'Nə lazımdırsa,'**
  String get welcomeBasketLight;

  /// Welcome page 3 headline, line 2 of 2, bold.
  ///
  /// In az, this message translates to:
  /// **'səbətdədir.'**
  String get welcomeBasketBold;

  /// Welcome page 3: the shopping list.
  ///
  /// In az, this message translates to:
  /// **'Çatmayan məhsullar bir siyahıya yığılır.'**
  String get welcomeBasketList;

  /// Welcome page 3: My pantry.
  ///
  /// In az, this message translates to:
  /// **'Evdə olanları seç, onlarla nə bişəcəyini gör.'**
  String get welcomeBasketPantry;

  /// Welcome page 3: sharing the shopping list.
  ///
  /// In az, this message translates to:
  /// **'Siyahını WhatsApp-da evdəkilərə göndər.'**
  String get welcomeBasketShare;

  /// Welcome page 4 headline, line 1 of 2.
  ///
  /// In az, this message translates to:
  /// **'Daha çoxu'**
  String get welcomePlusLight;

  /// Welcome page 4 headline, line 2 of 2, bold. Don't translate "Nush Plus".
  ///
  /// In az, this message translates to:
  /// **'Nush Plus-da.'**
  String get welcomePlusBold;

  /// Welcome page 4: the automatic week menu of Nush Plus.
  ///
  /// In az, this message translates to:
  /// **'Hədəfinə uyğun həftəlik menyu özü qurulsun.'**
  String get welcomePlusWeekMenu;

  /// Welcome page 4: calories from a photo of a plate.
  ///
  /// In az, this message translates to:
  /// **'Boşqabın şəklini çək, kalorisini gör.'**
  String get welcomePlusPlate;

  /// Welcome page 4: My pantry from a photo of the fridge, and an idea from it.
  ///
  /// In az, this message translates to:
  /// **'Soyuducunun şəklini çək, AI yemək fikri versin.'**
  String get welcomePlusFridge;

  /// Main button on Welcome. Opens its next page.
  ///
  /// In az, this message translates to:
  /// **'Növbəti'**
  String get welcomeNext;

  /// Main button on the last page of Welcome. Opens Discover.
  ///
  /// In az, this message translates to:
  /// **'Başla'**
  String get welcomeStart;

  /// What screen readers say for the page dots on Welcome.
  ///
  /// In az, this message translates to:
  /// **'Səhifə {page} / {count}'**
  String welcomePage(int page, int count);

  /// Greeting at the top of Discover. Shown when nobody is signed in.
  ///
  /// In az, this message translates to:
  /// **'Salam!'**
  String get discoverGreeting;

  /// Greeting at the top of Discover for a signed-in user. The name follows it in bold, with an exclamation mark: Salam, Anar!
  ///
  /// In az, this message translates to:
  /// **'Salam,'**
  String get discoverGreetingTo;

  /// Discover headline, line 1 of 2, in a light weight. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Hər istəyə'**
  String get discoverHeadlineLight;

  /// Discover headline, line 2 of 2, in bold. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'dadlı reseptlər'**
  String get discoverHeadlineBold;

  /// Screen reader name of the button that opens every section.
  ///
  /// In az, this message translates to:
  /// **'Nə istəyirsən?'**
  String get discoverCategories;

  /// First choice in the category row: what can be cooked with the ingredients at home.
  ///
  /// In az, this message translates to:
  /// **'Evdəkilərdən'**
  String get categoryPantry;

  /// Meal category: bowls.
  ///
  /// In az, this message translates to:
  /// **'Kasalar'**
  String get categoryBowl;

  /// Meal category: at most 500 kcal and at least 15 g of protein per serving.
  ///
  /// In az, this message translates to:
  /// **'Fit'**
  String get categoryFit;

  /// Meal category: breakfast.
  ///
  /// In az, this message translates to:
  /// **'Səhər'**
  String get categoryBreakfast;

  /// Meal category: filling dishes.
  ///
  /// In az, this message translates to:
  /// **'Doyumlu'**
  String get categoryHearty;

  /// Meal category: burgers, pizza, wraps and other fast food made at home.
  ///
  /// In az, this message translates to:
  /// **'Fast food'**
  String get categoryFastFood;

  /// Meal category: pastries and other sweets.
  ///
  /// In az, this message translates to:
  /// **'Şirniyyat'**
  String get categorySweets;

  /// Last choice in the category row. Opens the row of world kitchens.
  ///
  /// In az, this message translates to:
  /// **'Mətbəxlər'**
  String get categoryKitchens;

  /// Screen reader name of the world kitchen row.
  ///
  /// In az, this message translates to:
  /// **'Dünya mətbəxləri'**
  String get discoverWorldKitchens;

  /// Line under the dish name on a photo card. {kitchen} is the kitchen's name, such as Azərbaycan, and is not declined.
  ///
  /// In az, this message translates to:
  /// **'{kitchen} mətbəxi'**
  String discoverCardKitchen(String kitchen);

  /// Calories, cooking time and protein per serving on a photo card.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal · {minutes} dəq · {protein} q zülal'**
  String discoverCardMeta(int kcal, int minutes, int protein);

  /// Shown instead of the cards when a category or kitchen has no recipes.
  ///
  /// In az, this message translates to:
  /// **'Burada hələ resept yoxdur.'**
  String get discoverNoRecipes;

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

  /// Under the logo at app start, while the first photos can't be loaded
  ///
  /// In az, this message translates to:
  /// **'İnternet yoxdur və ya çox zəifdir.'**
  String get openingOffline;

  /// Shown instead of the recipes when the server can't be reached
  ///
  /// In az, this message translates to:
  /// **'Reseptləri yükləmək üçün internet lazımdır.'**
  String get discoverOffline;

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

  /// An amount with a fraction. {kind} is part (below one) or mixed; only English needs it.
  ///
  /// In az, this message translates to:
  /// **'{amount} ədəd'**
  String amountFractionPieces(String kind, String amount);

  /// An amount with a fraction. {kind} is part (below one) or mixed; only English needs it.
  ///
  /// In az, this message translates to:
  /// **'{amount} vərəq'**
  String amountFractionSheets(String kind, String amount);

  /// An ingredient amount. {amount} is already written, as 3/4 or 1 1/2.
  ///
  /// In az, this message translates to:
  /// **'{amount} xörək qaşığı'**
  String amountFractionTablespoons(String amount);

  /// An amount with a fraction. {kind} is part (below one) or mixed; only English needs it.
  ///
  /// In az, this message translates to:
  /// **'{amount} diş'**
  String amountFractionCloves(String kind, String amount);

  /// An ingredient amount. {amount} is already written, as 3/4 or 1 1/2.
  ///
  /// In az, this message translates to:
  /// **'{amount} çay qaşığı'**
  String amountTeaspoons(String amount);

  /// Too little to measure, such as salt or saffron.
  ///
  /// In az, this message translates to:
  /// **'bir çimdik'**
  String get amountPinch;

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

  /// Button under the nutrition card on Recipe detail. Writes one serving into the diary.
  ///
  /// In az, this message translates to:
  /// **'Gündəliyə yaz · 1 porsiya'**
  String get recipeLogMeal;

  /// The same button after the meal was logged. Opens the Diary.
  ///
  /// In az, this message translates to:
  /// **'Gündəlikdədir · Bax'**
  String get recipeInDiary;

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

  /// No description provided for @recipeSourceBoth.
  ///
  /// In az, this message translates to:
  /// **'Resept və şəkil: {name}'**
  String recipeSourceBoth(String name);

  /// No description provided for @recipeSourceRecipe.
  ///
  /// In az, this message translates to:
  /// **'Resept: {name}'**
  String recipeSourceRecipe(String name);

  /// No description provided for @recipeSourcePhoto.
  ///
  /// In az, this message translates to:
  /// **'Şəkil: {name}'**
  String recipeSourcePhoto(String name);

  /// Recipe detail button under the ingredients. Opens the feedback sheet.
  ///
  /// In az, this message translates to:
  /// **'Rəy bildir'**
  String get feedbackButton;

  /// Title of the feedback sheet, above the name of the dish.
  ///
  /// In az, this message translates to:
  /// **'Bu resept haqqında rəyin'**
  String get feedbackTitle;

  /// Feedback choice.
  ///
  /// In az, this message translates to:
  /// **'Bəyəndim'**
  String get feedbackLiked;

  /// Feedback choice: the amount of an ingredient is wrong.
  ///
  /// In az, this message translates to:
  /// **'Miqdar səhvdir'**
  String get feedbackWrongAmount;

  /// Feedback choice: a cooking step is hard to follow.
  ///
  /// In az, this message translates to:
  /// **'Addım aydın deyil'**
  String get feedbackUnclearStep;

  /// Feedback choice: a mistake in the words.
  ///
  /// In az, this message translates to:
  /// **'Mətndə səhv var'**
  String get feedbackTextMistake;

  /// Feedback choice: the photo shows another dish.
  ///
  /// In az, this message translates to:
  /// **'Şəkil uyğun deyil'**
  String get feedbackWrongPhoto;

  /// Feedback choice: anything else.
  ///
  /// In az, this message translates to:
  /// **'Başqa fikir'**
  String get feedbackOther;

  /// Label of the optional text field on the feedback sheet.
  ///
  /// In az, this message translates to:
  /// **'Qeyd (istəyə bağlı)'**
  String get feedbackNote;

  /// Example in the empty text field on the feedback sheet.
  ///
  /// In az, this message translates to:
  /// **'Məsələn: 2-ci addımda duz yazılmayıb'**
  String get feedbackNoteHint;

  /// Button of the feedback sheet.
  ///
  /// In az, this message translates to:
  /// **'Göndər'**
  String get feedbackSend;

  /// Bold title of the toast after feedback was sent.
  ///
  /// In az, this message translates to:
  /// **'Təşəkkür edirik!'**
  String get feedbackThanks;

  /// Second line of the toast after feedback was sent.
  ///
  /// In az, this message translates to:
  /// **'Rəyin bizə çatdı.'**
  String get feedbackThanksMore;

  /// Bold title of the toast when feedback was not sent.
  ///
  /// In az, this message translates to:
  /// **'Rəy göndərilmədi'**
  String get feedbackFailed;

  /// Second line of the toast when feedback was not sent.
  ///
  /// In az, this message translates to:
  /// **'İnterneti yoxla və yenidən cəhd et.'**
  String get feedbackFailedMore;

  /// Shown on Recipe detail when no recipe has the id in the link.
  ///
  /// In az, this message translates to:
  /// **'Bu resept tapılmadı.'**
  String get recipeNotFound;

  /// No description provided for @cookOffline.
  ///
  /// In az, this message translates to:
  /// **'Bu reseptin addımlarını yükləmək üçün internet lazımdır.'**
  String get cookOffline;

  /// Screen reader name of the X button on How to make.
  ///
  /// In az, this message translates to:
  /// **'Bişirməni bağla'**
  String get cookClose;

  /// Screen reader text of the progress bar on How to make.
  ///
  /// In az, this message translates to:
  /// **'Addım {step} / {total}'**
  String cookStepOf(int step, int total);

  /// Small counter at the top right of How to make.
  ///
  /// In az, this message translates to:
  /// **'{step} / {total}'**
  String cookStepCount(int step, int total);

  /// How long a step takes, in the list of all steps on a tablet. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'{minutes} dəq'**
  String cookMinutes(int minutes);

  /// Label above the step title: the step number and a one-word name of the step.
  ///
  /// In az, this message translates to:
  /// **'Addım {step} · {tag}'**
  String cookStepTag(int step, String tag);

  /// Above the clock, before the step timer starts and while it is paused.
  ///
  /// In az, this message translates to:
  /// **'Taymer'**
  String get cookTimerReady;

  /// Above the clock while the step timer runs.
  ///
  /// In az, this message translates to:
  /// **'Bişir'**
  String get cookTimerRunning;

  /// Above the clock when the step timer reaches zero.
  ///
  /// In az, this message translates to:
  /// **'Vaxt bitdi'**
  String get cookTimerDone;

  /// Button that starts the step timer.
  ///
  /// In az, this message translates to:
  /// **'Başla'**
  String get cookTimerStart;

  /// Button that pauses the step timer.
  ///
  /// In az, this message translates to:
  /// **'Fasilə'**
  String get cookTimerPause;

  /// Button that continues a paused step timer.
  ///
  /// In az, this message translates to:
  /// **'Davam'**
  String get cookTimerResume;

  /// Button that restarts a finished step timer.
  ///
  /// In az, this message translates to:
  /// **'Yenidən'**
  String get cookTimerRestart;

  /// Name of the countdown notifications in the phone's settings.
  ///
  /// In az, this message translates to:
  /// **'Bişirmə taymeri'**
  String get cookNoticeTimerChannel;

  /// Name of the "time is up" notifications in the phone's settings.
  ///
  /// In az, this message translates to:
  /// **'Taymer siqnalı'**
  String get cookNoticeAlarmChannel;

  /// Notification title when a step's time is up.
  ///
  /// In az, this message translates to:
  /// **'Vaxt bitdi: {step}'**
  String cookNoticeDone(String step);

  /// Title of the sheet that asks for the exact alarm permission.
  ///
  /// In az, this message translates to:
  /// **'Taymer vaxtında çalsın?'**
  String get cookExactTitle;

  /// Why the exact alarm permission is needed. The phone's settings page opens next.
  ///
  /// In az, this message translates to:
  /// **'Telefon kilidli olanda siqnal gecikə bilər. Növbəti səhifədə Nush üçün icazəni yandır.'**
  String get cookExactText;

  /// Button that opens the phone's settings page.
  ///
  /// In az, this message translates to:
  /// **'İcazə ver'**
  String get cookExactAllow;

  /// Button that closes the sheet without allowing.
  ///
  /// In az, this message translates to:
  /// **'İndi yox'**
  String get cookExactLater;

  /// Screen reader name of the round back arrow on How to make.
  ///
  /// In az, this message translates to:
  /// **'Əvvəlki addım'**
  String get cookPrevious;

  /// Main button on How to make.
  ///
  /// In az, this message translates to:
  /// **'Növbəti addım'**
  String get cookNext;

  /// Main button on the last step. Writes the meal into the diary and opens it.
  ///
  /// In az, this message translates to:
  /// **'Hazırdır · gündəliyə yaz'**
  String get cookDone;

  /// Title of the Diary screen: what you ate on the picked day.
  ///
  /// In az, this message translates to:
  /// **'Boşqabın'**
  String get diaryTitle;

  /// Button at the top of the Diary. Opens a sheet: from recipes or my own meal.
  ///
  /// In az, this message translates to:
  /// **'Əlavə et'**
  String get diaryAdd;

  /// Screen reader name of the row of days.
  ///
  /// In az, this message translates to:
  /// **'Həftənin günləri'**
  String get diaryWeek;

  /// Tiny text under the day's calories, inside the smallest ring. Keep it very short.
  ///
  /// In az, this message translates to:
  /// **'kkal yeyildi'**
  String get diaryEaten;

  /// Calories of a meal in the Diary, and the screen reader text of the day's total.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal'**
  String diaryKcal(int kcal);

  /// Name of the outer ring: calories as a share of the day's goal.
  ///
  /// In az, this message translates to:
  /// **'Enerji'**
  String get diaryEnergy;

  /// Nutrient name of the inner ring.
  ///
  /// In az, this message translates to:
  /// **'Lif'**
  String get diaryFiber;

  /// Follows an amount, such as 55 q / 50. The goal is the user's own, or the standard one.
  ///
  /// In az, this message translates to:
  /// **'/ {goal}'**
  String diaryOfGoal(int goal);

  /// Screen reader text for one ring. {amount} already has its unit.
  ///
  /// In az, this message translates to:
  /// **'{name}: {amount}, gündəlik hədəf {goal}'**
  String diaryGoalLabel(String name, String amount, int goal);

  /// Section title above the day's meals.
  ///
  /// In az, this message translates to:
  /// **'Yeməklər'**
  String get diaryMeals;

  /// How many meals are logged on the picked day.
  ///
  /// In az, this message translates to:
  /// **'{count} qeyd'**
  String diaryMealCount(int count);

  /// Shown instead of the list on a day without meals.
  ///
  /// In az, this message translates to:
  /// **'Hələ yemək yazılmayıb.'**
  String get diaryNoMeals;

  /// Screen reader text of the cross on a meal in the Diary.
  ///
  /// In az, this message translates to:
  /// **'{dish}: gündəlikdən sil'**
  String diaryRemoveMeal(String dish);

  /// Meal of the day, above a dish name.
  ///
  /// In az, this message translates to:
  /// **'Səhər yeməyi'**
  String get mealBreakfast;

  /// Meal of the day, above a dish name.
  ///
  /// In az, this message translates to:
  /// **'Nahar'**
  String get mealLunch;

  /// Meal of the day, above a dish name.
  ///
  /// In az, this message translates to:
  /// **'Şam yeməyi'**
  String get mealDinner;

  /// Meal of the day, above a dish name.
  ///
  /// In az, this message translates to:
  /// **'Qəlyanaltı'**
  String get mealSnack;

  /// Screen reader text while the Diary loads.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik yüklənir'**
  String get diaryLoading;

  /// Shown on the Diary when the meals can't be read.
  ///
  /// In az, this message translates to:
  /// **'Gündəliyi yükləmək alınmadı.'**
  String get diaryLoadError;

  /// Under the Basket title. Follows the number of items left, which is drawn separately in front, so start with the word it counts.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{məhsul alınacaq}}{recipes, plural, =0{} other{ · {recipes} resept}}'**
  String basketSummary(int count, int recipes);

  /// The bin next to the Basket title, and the button that confirms emptying the basket.
  ///
  /// In az, this message translates to:
  /// **'Səbəti təmizlə'**
  String get basketClear;

  /// Title of the sheet that asks before the whole basket is emptied.
  ///
  /// In az, this message translates to:
  /// **'Səbət təmizlənsin?'**
  String get basketClearTitle;

  /// What emptying the basket removes.
  ///
  /// In az, this message translates to:
  /// **'Siyahıdakı bütün məhsullar silinəcək, özün yazdıqların da. Evdə olanlar qalacaq.'**
  String get basketClearText;

  /// Title of the shopping list on the Basket.
  ///
  /// In az, this message translates to:
  /// **'Alınacaqlar'**
  String get basketToBuy;

  /// Hint next to the title of the shopping list: a tap ticks something as bought.
  ///
  /// In az, this message translates to:
  /// **'Aldıqlarına toxun'**
  String get basketBoughtHint;

  /// Under the title of the shopping list. Keep the sign ≈: it stands before every estimated amount.
  ///
  /// In az, this message translates to:
  /// **'≈ işarəli miqdarlar təxminidir. Marketdə qablaşdırma fərqli ola bilər.'**
  String get basketEstimates;

  /// Small button that replaces the hint after something is bought. Puts the bought things into the pantry.
  ///
  /// In az, this message translates to:
  /// **'İndi evdədir · {count}'**
  String basketKeepAtHome(int count);

  /// Small text under what to buy: how much the recipes really need. {amount} already has its unit.
  ///
  /// In az, this message translates to:
  /// **'{amount} lazımdır'**
  String basketNeeded(String amount);

  /// What to buy: packs of one size. {size} already has its unit.
  ///
  /// In az, this message translates to:
  /// **'{count} paket · {size}'**
  String buyPacks(int count, String size);

  /// What to buy: jars or tins of one size.
  ///
  /// In az, this message translates to:
  /// **'{count} banka · {size}'**
  String buyJars(int count, String size);

  /// What to buy: bottles of one size.
  ///
  /// In az, this message translates to:
  /// **'{count} şüşə · {size}'**
  String buyBottles(int count, String size);

  /// What to buy: fresh herbs, which are sold in bunches without a weight.
  ///
  /// In az, this message translates to:
  /// **'Dəstə ilə'**
  String get buyBunches;

  /// A weight of 1 kg or more.
  ///
  /// In az, this message translates to:
  /// **'{amount} kq'**
  String amountKilograms(num amount);

  /// The size of a bottle.
  ///
  /// In az, this message translates to:
  /// **'{amount} ml'**
  String amountMillilitres(num amount);

  /// The size of a bottle of 1 litre or more.
  ///
  /// In az, this message translates to:
  /// **'{amount} l'**
  String amountLitres(num amount);

  /// Shown when the basket has no recipes.
  ///
  /// In az, this message translates to:
  /// **'Səbətin hələ boşdur.'**
  String get basketEmpty;

  /// Button on the empty Basket. Opens Discover.
  ///
  /// In az, this message translates to:
  /// **'Resept seç'**
  String get basketFindRecipe;

  /// Screen reader text while the Basket loads.
  ///
  /// In az, this message translates to:
  /// **'Səbət yüklənir'**
  String get basketLoading;

  /// Shown when the basket can't be read.
  ///
  /// In az, this message translates to:
  /// **'Səbəti yükləmək alınmadı.'**
  String get basketLoadError;

  /// Screen reader name of the basket buttons when something is in the basket. The number is also drawn on the icon.
  ///
  /// In az, this message translates to:
  /// **'Səbət, {count, plural, other{{count} məhsul}}'**
  String basketWithCount(int count);

  /// Small link at the bottom of Profile, and the title of the screen that lists who took the dish photos.
  ///
  /// In az, this message translates to:
  /// **'Foto müəllifləri'**
  String get profileCredits;

  /// Under the title of Photo credits. The licenses ask us to say that the photos were changed.
  ///
  /// In az, this message translates to:
  /// **'Yemək fotoları Wikimedia Commons saytındandır. Hamısı tətbiq üçün kiçildilib.'**
  String get creditsIntro;

  /// Who took the photo. The name is written as on Wikimedia Commons.
  ///
  /// In az, this message translates to:
  /// **'Müəllif: {author}'**
  String creditsAuthor(String author);

  /// Small button that opens the original photo on Wikimedia Commons.
  ///
  /// In az, this message translates to:
  /// **'Orijinal'**
  String get creditsOriginal;

  /// Screen reader name of the button that opens the original photo. {photo} is the dish's name.
  ///
  /// In az, this message translates to:
  /// **'{photo}: orijinal foto'**
  String creditsOriginalLabel(String photo);

  /// Screen reader name of the button that opens the license, such as CC BY-SA 4.0.
  ///
  /// In az, this message translates to:
  /// **'{photo}: {license} lisenziyası'**
  String creditsLicenseLabel(String photo, String license);

  /// Screen reader text while the photo credits load.
  ///
  /// In az, this message translates to:
  /// **'Foto müəllifləri yüklənir'**
  String get creditsLoading;

  /// Shown when the photo credits can't be read.
  ///
  /// In az, this message translates to:
  /// **'Foto müəlliflərini yükləmək alınmadı.'**
  String get creditsLoadError;

  /// Bold first sentence of the message when a web link can't be opened.
  ///
  /// In az, this message translates to:
  /// **'Link açılmadı.'**
  String get linkOpenError;

  /// Second sentence of the message when a web link can't be opened.
  ///
  /// In az, this message translates to:
  /// **'Telefonda brauzer olduğunu yoxla.'**
  String get linkOpenErrorMore;

  /// Title of the sheet with every section of Discover.
  ///
  /// In az, this message translates to:
  /// **'Nə bişirək?'**
  String get sectionsTitle;

  /// Group of the sections about the user, in that sheet.
  ///
  /// In az, this message translates to:
  /// **'Sənin üçün'**
  String get sectionsForYou;

  /// Group of the kinds of dish, in that sheet.
  ///
  /// In az, this message translates to:
  /// **'Növ'**
  String get sectionsTypes;

  /// Group of the world kitchens, in that sheet.
  ///
  /// In az, this message translates to:
  /// **'Mətbəx'**
  String get sectionsKitchens;

  /// The last circle of the world kitchens in that sheet, which opens the list of all of them.
  ///
  /// In az, this message translates to:
  /// **'Hamısı'**
  String get sectionsAllKitchens;

  /// Title of the list of all world kitchens.
  ///
  /// In az, this message translates to:
  /// **'Bütün mətbəxlər'**
  String get sectionsAllKitchensTitle;

  /// Mode of the kitchen choices: show only the picked ones.
  ///
  /// In az, this message translates to:
  /// **'Yalnız bunlar'**
  String get kitchensOnly;

  /// Mode of the kitchen choices: leave the picked ones out.
  ///
  /// In az, this message translates to:
  /// **'Bunlar olmasın'**
  String get kitchensWithout;

  /// Note under the kitchen choices.
  ///
  /// In az, this message translates to:
  /// **'Heç nə seçməsən, bütün mətbəxlər göstərilir.'**
  String get kitchensNoneHint;

  /// Button next to a category's name on Discover. Opens all its recipes.
  ///
  /// In az, this message translates to:
  /// **'Hamısına bax'**
  String get seeAll;

  /// Title over more recipes of the picked category, next to the deck on a tablet or an open foldable.
  ///
  /// In az, this message translates to:
  /// **'Bu bölmədən'**
  String get discoverMore;

  /// Stamp on the card while it is dragged to the right. Letting go adds it to the favorites.
  ///
  /// In az, this message translates to:
  /// **'Sevimli'**
  String get swipeSave;

  /// Stamp on the card while it is dragged to the left. Letting go shows the next recipe.
  ///
  /// In az, this message translates to:
  /// **'Keç'**
  String get swipeSkip;

  /// Screen reader name of the X button under the recipe card.
  ///
  /// In az, this message translates to:
  /// **'Növbəti resept'**
  String get nextRecipe;

  /// Screen reader name of a heart button. The screen reader adds whether it is on or off.
  ///
  /// In az, this message translates to:
  /// **'Sevimlilərdə'**
  String get favoriteButton;

  /// Row on Profile and the title of the screen with the saved recipes.
  ///
  /// In az, this message translates to:
  /// **'Sevimlilər'**
  String get favorites;

  /// How many recipes are saved, under the Favorites row on Profile.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =0{Hələ boşdur} other{{count} resept}}'**
  String favoritesCount(int count);

  /// Shown on Favorites when nothing is saved.
  ///
  /// In az, this message translates to:
  /// **'Hələ sevimli resept yoxdur. Kəşf bölməsində kartı sağa sürüşdür.'**
  String get favoritesEmpty;

  /// Row on Profile and the title of the screen with the ingredients the user has at home.
  ///
  /// In az, this message translates to:
  /// **'Evdə olanlar'**
  String get pantry;

  /// How many ingredients are at home, on the Profile row.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =0{Hələ boşdur} other{{count} məhsul}}'**
  String pantryCount(int count);

  /// Under the title of the pantry screen.
  ///
  /// In az, this message translates to:
  /// **'Evdə olanlar reseptlərdə hazır işarələnir və səbətə düşmür.'**
  String get pantryIntro;

  /// Hint in the search field of the pantry.
  ///
  /// In az, this message translates to:
  /// **'Məhsul axtar'**
  String get pantrySearch;

  /// Screen reader name of the X in the search field.
  ///
  /// In az, this message translates to:
  /// **'Axtarışı təmizlə'**
  String get pantrySearchClear;

  /// Shown when the pantry search finds nothing.
  ///
  /// In az, this message translates to:
  /// **'Belə məhsul tapılmadı.'**
  String get pantryNotFound;

  /// Screen reader text while the ingredients load.
  ///
  /// In az, this message translates to:
  /// **'Məhsullar yüklənir'**
  String get pantryLoading;

  /// Shown when the ingredients can't be read.
  ///
  /// In az, this message translates to:
  /// **'Məhsulları yükləmək alınmadı.'**
  String get pantryLoadError;

  /// On a recipe card: how many of its ingredients are not at home.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =0{Hamısı evdədir} other{{count} məhsul çatmır}}'**
  String pantryMissing(int count);

  /// On Discover, in place of the recipes, while the pantry is empty.
  ///
  /// In az, this message translates to:
  /// **'Evdə olanları seç, nə bişirə biləcəyini göstərək.'**
  String get pantryNotPicked;

  /// On Discover, in place of the recipes, when every recipe misses too much.
  ///
  /// In az, this message translates to:
  /// **'Evdəkilərə yaxın resept tapılmadı. Siyahıya başqa məhsullar da əlavə et.'**
  String get pantryNoMatch;

  /// On Discover, in place of the recipes, when none can be cooked now but some miss one or two ingredients. Name the See all button as it is written there.
  ///
  /// In az, this message translates to:
  /// **'Evdəkilərlə tam bişən resept hələ yoxdur. 1–2 məhsulu çatmayanlar “Hamısına bax” səhifəsindədir.'**
  String get pantryNoneReady;

  /// On See all of the pantry category, above the recipes that miss one or two ingredients.
  ///
  /// In az, this message translates to:
  /// **'Evdəkilərlə tam bişən resept hələ yoxdur.'**
  String get pantryNothingReady;

  /// Title above the recipes that miss one or two ingredients.
  ///
  /// In az, this message translates to:
  /// **'1–2 məhsul çatmır'**
  String get pantryAlmostReady;

  /// On a recipe card: basics such as salt or sugar that are not at home. The recipe is shown anyway.
  ///
  /// In az, this message translates to:
  /// **'{names} yoxdur'**
  String pantryNoBasics(String names);

  /// Button under both notes. Opens the pantry.
  ///
  /// In az, this message translates to:
  /// **'Evdə olanları seç'**
  String get pantryChoose;

  /// Small button next to the Ingredients title, after the user ticks something at home. Keeps the ticked ingredients in the pantry.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxla · {count}'**
  String recipeKeepAtHome(int count);

  /// Screen reader name of the same button.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} məhsulu evdə olanlara əlavə et}}'**
  String recipeKeepAtHomeLabel(int count);

  /// Bold first sentence of the message after the ticked ingredients are kept.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxlanıldı.'**
  String get recipeKeptAtHome;

  /// Second sentence of the same message.
  ///
  /// In az, this message translates to:
  /// **'Digər reseptlərdə də hazır işarələnəcək. Siyahı Profildədir.'**
  String get recipeKeptAtHomeMore;

  /// Screen reader name of the round button next to it. It opens the phone's share sheet, for every other app.
  ///
  /// In az, this message translates to:
  /// **'Siyahını paylaş'**
  String get shareList;

  /// Main button at the bottom of the Basket. It opens WhatsApp with the shopping list written out. WhatsApp is a brand, not translated.
  ///
  /// In az, this message translates to:
  /// **'WhatsApp-da paylaş'**
  String get shareListWhatsApp;

  /// Near the end of the shared shopping list, when an amount has the sign ≈. Keep the sign.
  ///
  /// In az, this message translates to:
  /// **'≈ təxmini miqdar'**
  String get shareListEstimates;

  /// Bold first sentence of the message when the share sheet could not open.
  ///
  /// In az, this message translates to:
  /// **'Siyahını paylaşmaq alınmadı.'**
  String get shareListError;

  /// Second sentence of the same message.
  ///
  /// In az, this message translates to:
  /// **'Bir az sonra yenidən cəhd et.'**
  String get shareListErrorMore;

  /// Hint in the text field at the top of the shopping list, where the user types their own things. The example shows that an amount can be typed too. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Məsələn: 2 çörək'**
  String get ownItemHint;

  /// An amount the user typed for their own item, such as 2 packs of napkins.
  ///
  /// In az, this message translates to:
  /// **'{amount} paket'**
  String amountPacks(num amount);

  /// Screen reader name of the check button that adds what was typed to the shopping list.
  ///
  /// In az, this message translates to:
  /// **'Siyahıya əlavə et'**
  String get ownItemAdd;

  /// Screen reader action that removes a row of the shopping list.
  ///
  /// In az, this message translates to:
  /// **'{item}: siyahıdan sil'**
  String ownItemRemove(String item);

  /// Over the cards in search: how many recipes were found.
  ///
  /// In az, this message translates to:
  /// **'{count} resept'**
  String searchResults(int count);

  /// In search, in place of the cards.
  ///
  /// In az, this message translates to:
  /// **'Uyğun resept tapılmadı.'**
  String get searchNothingFound;

  /// Button in search that removes every picked filter.
  ///
  /// In az, this message translates to:
  /// **'Filtrləri sil'**
  String get searchClearFilters;

  /// Filter in search: bowls, fit, breakfast or hearty. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Kateqoriya'**
  String get searchFilterCategory;

  /// Filter in search: a world kitchen. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Mətbəx'**
  String get searchFilterKitchen;

  /// Filter in search: the most calories in a serving. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Kalori'**
  String get searchFilterCalories;

  /// Filter in search: halal, vegetarian or gluten-free. Keep it short.
  ///
  /// In az, this message translates to:
  /// **'Pəhriz'**
  String get searchFilterDiet;

  /// A choice in the calorie filter: at most this many per serving.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal-a qədər'**
  String searchMaxCalories(int kcal);

  /// A diet a recipe fits.
  ///
  /// In az, this message translates to:
  /// **'Halal'**
  String get dietHalal;

  /// A diet a recipe fits: no meat or fish.
  ///
  /// In az, this message translates to:
  /// **'Vegetarian'**
  String get dietVegetarian;

  /// A diet a recipe fits.
  ///
  /// In az, this message translates to:
  /// **'Qlütensiz'**
  String get dietGlutenFree;

  /// Title of the account page and the row on Profile that opens it.
  ///
  /// In az, this message translates to:
  /// **'Hesab'**
  String get account;

  /// On the account row and the sign-in page: title and button for logging in.
  ///
  /// In az, this message translates to:
  /// **'Daxil ol'**
  String get accountLogIn;

  /// On the account row, when the user has no @name yet.
  ///
  /// In az, this message translates to:
  /// **'Ad seç'**
  String get accountPickName;

  /// Small text under the title of the sign-in page.
  ///
  /// In az, this message translates to:
  /// **'Hesabla sevimlilər, səbət, gündəlik və evdəki ərzaqlar bütün telefonlarında olur. Nush hesabsız da işləyir.'**
  String get signInIntro;

  /// Button that signs in with a Google account.
  ///
  /// In az, this message translates to:
  /// **'Google ilə davam et'**
  String get signInGoogle;

  /// Button that signs in with an Apple account.
  ///
  /// In az, this message translates to:
  /// **'Apple ilə davam et'**
  String get signInApple;

  /// Between the Google and Apple buttons and the email field.
  ///
  /// In az, this message translates to:
  /// **'və ya e-poçtla'**
  String get signInOr;

  /// Title of the sign-in page when making an account.
  ///
  /// In az, this message translates to:
  /// **'Qeydiyyat'**
  String get signUpTitle;

  /// Button that makes an account.
  ///
  /// In az, this message translates to:
  /// **'Hesab yarat'**
  String get signUpButton;

  /// Link from logging in to signing up.
  ///
  /// In az, this message translates to:
  /// **'Hesabın yoxdur? Qeydiyyatdan keç'**
  String get signInToSignUp;

  /// Link back to logging in.
  ///
  /// In az, this message translates to:
  /// **'Hesabın var? Daxil ol'**
  String get signInToLogIn;

  /// Link that opens the form for a new password.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni unutmusan?'**
  String get signInForgot;

  /// Title of the sign-in page when the password is forgotten.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni yenilə'**
  String get forgotTitle;

  /// Under the title Reset password.
  ///
  /// In az, this message translates to:
  /// **'E-poçtunu yaz, yeni şifrə üçün link göndərək.'**
  String get forgotIntro;

  /// Button that sends the email for a new password.
  ///
  /// In az, this message translates to:
  /// **'Link göndər'**
  String get forgotButton;

  /// Placeholder of the email field.
  ///
  /// In az, this message translates to:
  /// **'E-poçt'**
  String get fieldEmail;

  /// Placeholder of the password field when logging in.
  ///
  /// In az, this message translates to:
  /// **'Şifrə'**
  String get fieldPassword;

  /// Placeholder of the field for a new password.
  ///
  /// In az, this message translates to:
  /// **'Şifrə, ən azı 8 simvol'**
  String get fieldNewPassword;

  /// Screen reader name of the eye in the password field.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni göstər'**
  String get passwordShow;

  /// Screen reader name of the crossed eye in the password field.
  ///
  /// In az, this message translates to:
  /// **'Şifrəni gizlət'**
  String get passwordHide;

  /// Title after an email with a link was sent.
  ///
  /// In az, this message translates to:
  /// **'Poçtunu yoxla'**
  String get emailSentTitle;

  /// After an email with a link was sent.
  ///
  /// In az, this message translates to:
  /// **'{email} ünvanına link göndərdik. Onu bu telefonda aç.'**
  String emailSentText(String email);

  /// Title of the page where the user picks their @name.
  ///
  /// In az, this message translates to:
  /// **'Adını seç'**
  String get handleTitle;

  /// The rules of the @name.
  ///
  /// In az, this message translates to:
  /// **'Bu ad yalnız sənin olacaq: 3–20 kiçik latın hərfi, rəqəm və ya _. Hərflə başlasın.'**
  String get handleIntro;

  /// Placeholder after the @ in the name field.
  ///
  /// In az, this message translates to:
  /// **'adın'**
  String get handleHint;

  /// Button that saves the @name or the new password.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxla'**
  String get handleSave;

  /// Second line of the message after the @name was saved.
  ///
  /// In az, this message translates to:
  /// **'Hesabın hazırdır.'**
  String get handleSavedMore;

  /// Title of the page for a new password.
  ///
  /// In az, this message translates to:
  /// **'Yeni şifrə'**
  String get newPasswordTitle;

  /// Button on the account page.
  ///
  /// In az, this message translates to:
  /// **'Hesabdan çıx'**
  String get accountLogOut;

  /// Link on the account page, and the button that confirms it.
  ///
  /// In az, this message translates to:
  /// **'Hesabı sil'**
  String get accountDelete;

  /// Title of the sheet before an account is deleted.
  ///
  /// In az, this message translates to:
  /// **'Hesab silinsin?'**
  String get accountDeleteTitle;

  /// What deleting the account does.
  ///
  /// In az, this message translates to:
  /// **'Hesabın və orada saxlanan hər şey həmişəlik silinəcək. Bu telefondakı sevimlilər, səbət, gündəlik və evdəki ərzaqlar qalacaq.'**
  String get accountDeleteText;

  /// First line of the message after deleting.
  ///
  /// In az, this message translates to:
  /// **'Hesab silindi.'**
  String get accountDeleted;

  /// Second line of the message after deleting.
  ///
  /// In az, this message translates to:
  /// **'Nush hesabsız da işləyir.'**
  String get accountDeletedMore;

  /// Closes a question without doing anything.
  ///
  /// In az, this message translates to:
  /// **'Ləğv et'**
  String get cancel;

  /// First line of the message when deleting the account failed.
  ///
  /// In az, this message translates to:
  /// **'Alınmadı.'**
  String get accountError;

  /// The typed email has a mistake.
  ///
  /// In az, this message translates to:
  /// **'E-poçt ünvanını yoxla.'**
  String get problemBadEmail;

  /// The new password is too short.
  ///
  /// In az, this message translates to:
  /// **'Şifrə ən azı 8 simvol olmalıdır.'**
  String get problemShortPassword;

  /// Logging in was refused.
  ///
  /// In az, this message translates to:
  /// **'E-poçt və ya şifrə səhvdir.'**
  String get problemWrongLogin;

  /// The email isn't confirmed yet.
  ///
  /// In az, this message translates to:
  /// **'Əvvəlcə poçtuna göndərdiyimiz linki aç.'**
  String get problemNotConfirmed;

  /// Signing up with an email that has an account.
  ///
  /// In az, this message translates to:
  /// **'Bu e-poçtla hesab var. Daxil ol.'**
  String get problemEmailTaken;

  /// The server may not send to this email.
  ///
  /// In az, this message translates to:
  /// **'Bu ünvana hələ məktub göndərə bilmirik.'**
  String get problemEmailNotAllowed;

  /// The server calls the password weak.
  ///
  /// In az, this message translates to:
  /// **'Bu şifrəni tapmaq asandır. Başqasını yaz.'**
  String get problemWeakPassword;

  /// The new password is the old one.
  ///
  /// In az, this message translates to:
  /// **'Bu, köhnə şifrəndir. Yenisini yaz.'**
  String get problemSamePassword;

  /// The @name breaks the rules.
  ///
  /// In az, this message translates to:
  /// **'3–20 simvol yaz və hərflə başla.'**
  String get problemBadHandle;

  /// Somebody has the @name.
  ///
  /// In az, this message translates to:
  /// **'Bu ad tutulub. Başqasını seç.'**
  String get problemHandleTaken;

  /// The server asks to wait.
  ///
  /// In az, this message translates to:
  /// **'Çox cəhd oldu. Bir az sonra yenə yoxla.'**
  String get problemTooMany;

  /// A link from an email no longer works.
  ///
  /// In az, this message translates to:
  /// **'Link köhnəlib. Yenisini istə.'**
  String get problemLinkExpired;

  /// The server wasn't reached.
  ///
  /// In az, this message translates to:
  /// **'İnternet yoxdur. Yenidən cəhd et.'**
  String get problemOffline;

  /// Any other problem with the account.
  ///
  /// In az, this message translates to:
  /// **'Nəsə alınmadı. Yenidən cəhd et.'**
  String get problemUnknown;

  /// Row on Profile, and the title of the page with the user's goals for a day.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik hədəflər'**
  String get goals;

  /// Under the title of the daily goals page.
  ///
  /// In az, this message translates to:
  /// **'Gündə nə qədər yemək istədiyin. Boy və çəkinə görə hesabla, ya da özün dəyiş.'**
  String get goalsIntro;

  /// Button on the daily goals page. Opens the questions about the body.
  ///
  /// In az, this message translates to:
  /// **'Mənə uyğun hesabla'**
  String get goalsCalculate;

  /// Link under the goals, shown when they aren't standard.
  ///
  /// In az, this message translates to:
  /// **'Standart hədəflərə qayıt'**
  String get goalsReset;

  /// Name of the calorie goal.
  ///
  /// In az, this message translates to:
  /// **'Kalori'**
  String get goalCalories;

  /// Tiny text under a goal's number: grams. As short as a symbol.
  ///
  /// In az, this message translates to:
  /// **'q'**
  String get gramsUnit;

  /// Screen reader text of the minus button of a goal.
  ///
  /// In az, this message translates to:
  /// **'{name}: azalt'**
  String goalLess(String name);

  /// Screen reader text of the plus button of a goal.
  ///
  /// In az, this message translates to:
  /// **'{name}: artır'**
  String goalMore(String name);

  /// Title of the page that asks about the user's body.
  ///
  /// In az, this message translates to:
  /// **'İstəsən, özünə uyğunlaşdır'**
  String get bodyTitle;

  /// Under the title of the body page.
  ///
  /// In az, this message translates to:
  /// **'Bu, məcburi deyil: Nush-da hər zövqə yemək var. İstəsən, gündə neçə kalori lazım olduğunu hesablayaq. Cavabların yalnız bu telefonda qalır.'**
  String get bodyIntro;

  /// Question on the body page.
  ///
  /// In az, this message translates to:
  /// **'Cins'**
  String get bodySex;

  /// Answer to the question about sex.
  ///
  /// In az, this message translates to:
  /// **'Qadın'**
  String get bodyFemale;

  /// Answer to the question about sex.
  ///
  /// In az, this message translates to:
  /// **'Kişi'**
  String get bodyMale;

  /// Name of a number field.
  ///
  /// In az, this message translates to:
  /// **'Yaş'**
  String get bodyAge;

  /// Unit after the age. Keep it very short.
  ///
  /// In az, this message translates to:
  /// **'yaş'**
  String get bodyYears;

  /// Name of a number field.
  ///
  /// In az, this message translates to:
  /// **'Boy'**
  String get bodyHeight;

  /// Unit after the height: centimeters.
  ///
  /// In az, this message translates to:
  /// **'sm'**
  String get bodyCm;

  /// Name of a number field.
  ///
  /// In az, this message translates to:
  /// **'Çəki'**
  String get bodyWeight;

  /// Unit after the weight: kilograms.
  ///
  /// In az, this message translates to:
  /// **'kq'**
  String get bodyKg;

  /// Question on the body page: how much the user moves.
  ///
  /// In az, this message translates to:
  /// **'Nə qədər idman edirsən?'**
  String get bodyActivity;

  /// Answer 1 of 5: how often the user does sport.
  ///
  /// In az, this message translates to:
  /// **'İdman etmirəm'**
  String get activityNone;

  /// Explains answer 1.
  ///
  /// In az, this message translates to:
  /// **'Günüm əsasən oturaq keçir'**
  String get activityNoneMore;

  /// Answer 2 of 5.
  ///
  /// In az, this message translates to:
  /// **'Həftədə 1–2 dəfə'**
  String get activitySome;

  /// Explains answer 2: what counts as once.
  ///
  /// In az, this message translates to:
  /// **'Zal, qaçış, futbol: təxminən 1 saat'**
  String get activitySomeMore;

  /// Answer 3 of 5.
  ///
  /// In az, this message translates to:
  /// **'Həftədə 3–4 dəfə'**
  String get activityRegular;

  /// Answer 4 of 5.
  ///
  /// In az, this message translates to:
  /// **'Həftədə 5–7 dəfə'**
  String get activityDaily;

  /// Answer 5 of 5.
  ///
  /// In az, this message translates to:
  /// **'Ağır fiziki iş'**
  String get activityHard;

  /// Explains answer 5.
  ///
  /// In az, this message translates to:
  /// **'Və ya gündə 2 dəfə məşq'**
  String get activityHardMore;

  /// Switch on Profile and after Welcome. Healthy is not the same as low in calories.
  ///
  /// In az, this message translates to:
  /// **'Yalnız sağlam yeməklər'**
  String get healthyOnly;

  /// Under the switch: what counts as healthy.
  ///
  /// In az, this message translates to:
  /// **'Tərəvəzi bol yeməklər. Duzu, şəkəri və ya yağı çoxdursa, reseptdə yazılır. Özün atdığın duz hesaba girmir'**
  String get healthyOnlyMore;

  /// Question on the body page: lose, keep or gain weight.
  ///
  /// In az, this message translates to:
  /// **'Məqsəd'**
  String get bodyAim;

  /// Answer to the question about the aim.
  ///
  /// In az, this message translates to:
  /// **'Arıqlamaq'**
  String get aimLose;

  /// Explains losing weight.
  ///
  /// In az, this message translates to:
  /// **'Defisit: gündə {kcal} kkal-a qədər az'**
  String aimLoseMore(int kcal);

  /// Answer to the question about the aim.
  ///
  /// In az, this message translates to:
  /// **'Çəkini saxlamaq'**
  String get aimKeep;

  /// Explains keeping the weight.
  ///
  /// In az, this message translates to:
  /// **'Nə qədər xərcləyirsənsə, o qədər'**
  String get aimKeepMore;

  /// Answer to the question about the aim.
  ///
  /// In az, this message translates to:
  /// **'Çəki artırmaq'**
  String get aimGain;

  /// Explains gaining weight.
  ///
  /// In az, this message translates to:
  /// **'Profisit: gündə {kcal} kkal çox'**
  String aimGainMore(int kcal);

  /// The calorie goal worked out from the answers.
  ///
  /// In az, this message translates to:
  /// **'≈ {kcal} kkal gündə'**
  String bodyResult(int kcal);

  /// Under the calorie goal: what keeps the weight as it is.
  ///
  /// In az, this message translates to:
  /// **'Çəkini saxlamaq üçün ≈ {kcal} kkal'**
  String bodyMaintenance(int kcal);

  /// Shown when someone underweight picks losing weight.
  ///
  /// In az, this message translates to:
  /// **'Çəkin boyuna görə normadan azdır, ona görə defisit təklif etmirik.'**
  String get bodyUnderweight;

  /// Shown after the button was tapped with missing or impossible answers.
  ///
  /// In az, this message translates to:
  /// **'Bütün sualları cavabla. Yaş 18–80, boy 120–230 sm, çəki 35–250 kq arasında olmalıdır.'**
  String get bodyProblem;

  /// Main button of the body page.
  ///
  /// In az, this message translates to:
  /// **'Hədəflərimi qur'**
  String get bodySave;

  /// Link that skips the questions after Welcome. They stay in Profile.
  ///
  /// In az, this message translates to:
  /// **'İndi yox'**
  String get bodySkip;

  /// Small text at the bottom of the body page.
  ///
  /// In az, this message translates to:
  /// **'Bu, Mifflin–St Jeor düsturu ilə təxmini hesabdır, həkim məsləhəti deyil. Hamiləsənsə, əmizdirirsənsə və ya xəstəliyin varsa, əvvəlcə həkimlə danış.'**
  String get bodyNote;

  /// Switch on the daily goals page.
  ///
  /// In az, this message translates to:
  /// **'Hədəf bildirişləri'**
  String get goalNotices;

  /// Explains the switch.
  ///
  /// In az, this message translates to:
  /// **'Hədəfi keçəndə və ya axşam ona çatmayanda'**
  String get goalNoticesMore;

  /// Notification after a meal.
  ///
  /// In az, this message translates to:
  /// **'Günlük hədəfi keçdin'**
  String get goalPassedTitle;

  /// Notification after a meal. Kind, without blame.
  ///
  /// In az, this message translates to:
  /// **'Bu gün {eaten} kkal, hədəfin {goal} kkal. Bir gün heç nəyi pozmur.'**
  String goalPassedBody(int eaten, int goal);

  /// Notification in the evening.
  ///
  /// In az, this message translates to:
  /// **'Hədəfinə {left} kkal qalıb'**
  String goalShortTitle(int left);

  /// Notification in the evening.
  ///
  /// In az, this message translates to:
  /// **'Yediyin bir şeyi yazmamısansa, gündəliyə əlavə et.'**
  String get goalShortBody;

  /// Notification in the evening when the diary is empty.
  ///
  /// In az, this message translates to:
  /// **'Bu gün nə yedin?'**
  String get goalEmptyTitle;

  /// Notification in the evening when the diary is empty.
  ///
  /// In az, this message translates to:
  /// **'Gündəliyə yaz, hədəfinə nə qədər qaldığını görəsən.'**
  String get goalEmptyBody;

  /// First line of a short message in a notification and in the Diary, when a dish has processed meat (sausage, ham, bacon). Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Kolbasa, hə? 👀'**
  String get jokeMeatTitle1;

  /// Second line of a short message in a notification and in the Diary, when a dish has processed meat (sausage, ham, bacon). Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Yaxşı, görmədim say.'**
  String get jokeMeatBody1;

  /// First line of a short message in a notification and in the Diary, when a dish has processed meat (sausage, ham, bacon). Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Kolbasanı tutduq 😄'**
  String get jokeMeatTitle2;

  /// Second line of a short message in a notification and in the Diary, when a dish has processed meat (sausage, ham, bacon). Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Növbəti dəfə toyuq, danışdıq?'**
  String get jokeMeatBody2;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much salt. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Nə duzludur!'**
  String get jokeSaltTitle1;

  /// Second line of a short message in a notification and in the Diary, when a dish has far too much salt. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Su içməyi unutma 💧'**
  String get jokeSaltBody1;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much salt. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Duzu kim tökdü bura? 😅'**
  String get jokeSaltTitle2;

  /// Second line of a short message in a notification and in the Diary, when a dish has far too much salt. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Bir stəkan su iç.'**
  String get jokeSaltBody2;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much salt. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Duz bir az çox oldu.'**
  String get jokeSaltTitle3;

  /// Second line of a short message in a notification and in the Diary, when a dish has far too much salt. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Suyu yaxına qoy 💧'**
  String get jokeSaltBody3;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much saturated fat. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Dadlı idi, hə? 😋'**
  String get jokeFatTitle1;

  /// Second line of a short message in a notification and in the Diary, when a dish has far too much saturated fat. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'İndi bir az yüngül gedək.'**
  String get jokeFatBody1;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much saturated fat. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'{dish} 1 : 0 Salat ⚽'**
  String jokeFatTitle2(String dish);

  /// Second line of a short message in a notification and in the Diary, when a dish has far too much saturated fat. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Növbəti yeməkdə hesabı bərabərləşdir.'**
  String get jokeFatBody2;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much added sugar. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Şirin şirin yedin 🍰'**
  String get jokeSugarTitle1;

  /// Second line of a short message in a notification and in the Diary, when a dish has far too much added sugar. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Sonrakı meyvə olsun, danışdıq?'**
  String get jokeSugarBody1;

  /// First line of a short message in a notification and in the Diary, when a dish has far too much added sugar. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Bu qədər şəkərlə çaya qənd lazım deyil 😄'**
  String get jokeSugarTitle2;

  /// First line of a short message in a notification and in the Diary, when a dish has few vegetables. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Bəs salat hanı? 🥗'**
  String get jokeGreensTitle1;

  /// First line of a short message in a notification and in the Diary, when a dish has few vegetables. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Dadlıdır, sözüm yox.'**
  String get jokeGreensTitle2;

  /// Second line of a short message in a notification and in the Diary, when a dish has few vegetables. Sounds like a friend, not like an ad. Never about the person's body.
  ///
  /// In az, this message translates to:
  /// **'Amma bir xiyar da doğra 🥒'**
  String get jokeGreensBody2;

  /// Small badge: how many weeks the calorie goal was reached every day.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} həftə hədəfdə}}'**
  String goalWeeks(int count);

  /// Screen reader, after a date in the Diary.
  ///
  /// In az, this message translates to:
  /// **'hədəfə çatılıb'**
  String get dayReached;

  /// Screen reader, after a date in the Diary.
  ///
  /// In az, this message translates to:
  /// **'hədəfdən kənar'**
  String get dayMissed;

  /// Line under the week in the Diary: the picked day's calories were within a tenth of the goal.
  ///
  /// In az, this message translates to:
  /// **'Hədəfə çatmısan: {eaten} / {goal} kkal'**
  String dayNoteReached(int eaten, int goal);

  /// The same line when more than the goal was eaten.
  ///
  /// In az, this message translates to:
  /// **'Hədəfi keçmisən: {eaten} / {goal} kkal'**
  String dayNoteOver(int eaten, int goal);

  /// The same line when less than the goal was eaten.
  ///
  /// In az, this message translates to:
  /// **'Hədəfə çatmamısan: {eaten} / {goal} kkal'**
  String dayNoteUnder(int eaten, int goal);

  /// Under the week, next to the green check: what the mark on a date means.
  ///
  /// In az, this message translates to:
  /// **'hədəfə çatılan gün'**
  String get dayLegendReached;

  /// Under the week, next to the red line: what the mark on a date means.
  ///
  /// In az, this message translates to:
  /// **'hədəfdən kənar gün'**
  String get dayLegendMissed;

  /// Small note on Recipe detail.
  ///
  /// In az, this message translates to:
  /// **'Duzu çoxdur: porsiyada {grams} q'**
  String noteSalt(String grams);

  /// Small note on Recipe detail.
  ///
  /// In az, this message translates to:
  /// **'Doymuş yağı çoxdur: porsiyada {grams} q'**
  String noteSaturates(String grams);

  /// Last line of the note on a healthy dish. what is one or more ingredients, such as: Soy sauce, Feta.
  ///
  /// In az, this message translates to:
  /// **'Daha sağlam olması üçün azalda bilərsən: {what}'**
  String noteLess(String what);

  /// Small note on Recipe detail.
  ///
  /// In az, this message translates to:
  /// **'Şəkəri çoxdur: porsiyada {grams} q'**
  String noteSugar(String grams);

  /// Title of the sheet the Diary's Add button opens.
  ///
  /// In az, this message translates to:
  /// **'Nə əlavə edək?'**
  String get diaryAddTitle;

  /// Choice on the Add sheet: pick a dish on Discover.
  ///
  /// In az, this message translates to:
  /// **'Reseptlərdən'**
  String get diaryAddRecipes;

  /// Line under diaryAddRecipes.
  ///
  /// In az, this message translates to:
  /// **'Kəşf et bölməsindən yemək seç'**
  String get diaryAddRecipesText;

  /// No description provided for @diaryAddSnack.
  ///
  /// In az, this message translates to:
  /// **'Qəlyanaltı'**
  String get diaryAddSnack;

  /// No description provided for @diaryAddSnackText.
  ///
  /// In az, this message translates to:
  /// **'Qoz, meyvə, quru meyvə və başqa ərzaq'**
  String get diaryAddSnackText;

  /// Choice on the Add sheet: put a meal together from ingredients.
  ///
  /// In az, this message translates to:
  /// **'Öz yeməyim'**
  String get diaryAddOwn;

  /// Line under diaryAddOwn.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyentlərdən özün qur'**
  String get diaryAddOwnText;

  /// Heading of the saved own meals on the Add sheet.
  ///
  /// In az, this message translates to:
  /// **'Mənim yeməklərim'**
  String get ownMealsTitle;

  /// Screen reader text of the swipe that takes an own meal off the list. The diary keeps it.
  ///
  /// In az, this message translates to:
  /// **'{meal}: siyahıdan götür'**
  String ownMealHide(String meal);

  /// Calories of one serving of an own meal on the Add sheet.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal · 1 porsiya'**
  String ownMealPerServing(int kcal);

  /// Like ownMealPerServing, for a meal with an approximate ingredient. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'≈{kcal} kkal · 1 porsiya'**
  String ownMealPerServingApprox(int kcal);

  /// Screen reader name of the + on a saved own meal.
  ///
  /// In az, this message translates to:
  /// **'{meal}: 1 porsiyanı gündəliyə yaz'**
  String ownMealLogOne(String meal);

  /// Calories of a meal in the Diary made with an approximate ingredient. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'≈{kcal} kkal'**
  String diaryKcalApprox(int kcal);

  /// Above an own meal's name in the Diary. slot is Breakfast, Lunch, Dinner or Snack.
  ///
  /// In az, this message translates to:
  /// **'{slot} · Öz yeməyim'**
  String diaryOwnSlot(String slot);

  /// First, light line of the own meal page's headline.
  ///
  /// In az, this message translates to:
  /// **'Öz'**
  String get ownMealTitleLight;

  /// Second, bold line of the own meal page's headline.
  ///
  /// In az, this message translates to:
  /// **'yeməyim'**
  String get ownMealTitleBold;

  /// Label of the name field on the own meal page.
  ///
  /// In az, this message translates to:
  /// **'Yeməyin adı'**
  String get ownMealName;

  /// Hint in the empty name field.
  ///
  /// In az, this message translates to:
  /// **'Məsələn, səhər yulafı'**
  String get ownMealNameHint;

  /// The sign before an approximate number. Keep it.
  ///
  /// In az, this message translates to:
  /// **'≈'**
  String get approxSign;

  /// An approximate line of numbers. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'≈ {text}'**
  String approxBefore(String text);

  /// Under the big calorie number on the own meal page.
  ///
  /// In az, this message translates to:
  /// **'kkal · 1 porsiyada'**
  String get ownMealKcalServing;

  /// Grams of protein, carbs or fat on the own meal page.
  ///
  /// In az, this message translates to:
  /// **'{grams} q'**
  String ownMealGrams(int grams);

  /// Label next to the servings stepper.
  ///
  /// In az, this message translates to:
  /// **'Neçə porsiya alınır'**
  String get ownMealServings;

  /// Calories of all servings together, under ownMealServings.
  ///
  /// In az, this message translates to:
  /// **'Hamısı {kcal} kkal'**
  String ownMealTotal(int kcal);

  /// Like ownMealTotal, with an approximate ingredient. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'Hamısı ≈{kcal} kkal'**
  String ownMealTotalApprox(int kcal);

  /// Small word under the number of servings.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{porsiya}}'**
  String ownMealServingsUnit(int count);

  /// Screen reader name of − on the servings stepper.
  ///
  /// In az, this message translates to:
  /// **'Bir porsiya az'**
  String get ownMealServingsLess;

  /// Screen reader name of + on the servings stepper.
  ///
  /// In az, this message translates to:
  /// **'Bir porsiya çox'**
  String get ownMealServingsMore;

  /// Heading of the ingredient list on the own meal page.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyentlər'**
  String get ownMealIngredients;

  /// Screen reader text of an ingredient row on the own meal page.
  ///
  /// In az, this message translates to:
  /// **'{ingredient}, {amount}. Miqdarı dəyiş'**
  String ownMealChangeAmount(String ingredient, String amount);

  /// An approximate ingredient's name in the list. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'{ingredient} ≈'**
  String ownMealApproxName(String ingredient);

  /// Screen reader text of the swipe that removes an ingredient.
  ///
  /// In az, this message translates to:
  /// **'{ingredient}: yeməkdən çıxar'**
  String ownMealRemoveIngredient(String ingredient);

  /// Note under the ingredient list. ingredients is a comma-separated list of names. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'≈ {ingredients}: USDA-da dəyər yoxdur, oxşar məhsulun dəyəri götürülüb.'**
  String ownMealApproxNote(String ingredients);

  /// Button under the ingredient list. Opens the search.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyent əlavə et'**
  String get ownMealAddIngredient;

  /// Calories in 100 g, under an ingredient in the search.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal / 100 q'**
  String ownMealPer100g(int kcal);

  /// Like ownMealPer100g, for an approximate ingredient. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'≈{kcal} kkal / 100 q'**
  String ownMealPer100gApprox(int kcal);

  /// Hint in the search field of the ingredient sheet.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyent axtar'**
  String get ownMealSearch;

  /// Shown when the ingredient search finds nothing.
  ///
  /// In az, this message translates to:
  /// **'Belə inqrediyent tapılmadı.'**
  String get ownMealNotFound;

  /// Quiet link under the ingredient search. Opens the sheet to send us the name of a missing ingredient.
  ///
  /// In az, this message translates to:
  /// **'Siyahıda yoxdur?'**
  String get ingredientMissing;

  /// Title of the sheet where the user sends the name of a missing ingredient.
  ///
  /// In az, this message translates to:
  /// **'Hansı məhsul yoxdur?'**
  String get ingredientRequestTitle;

  /// Label of the text field on that sheet.
  ///
  /// In az, this message translates to:
  /// **'Məhsulun adı'**
  String get ingredientRequestName;

  /// Second line of the toast after the name was sent.
  ///
  /// In az, this message translates to:
  /// **'Siyahıya əlavə etməyə baxacağıq.'**
  String get ingredientRequestSent;

  /// Bold title of the toast when sending the name failed.
  ///
  /// In az, this message translates to:
  /// **'Ad göndərilmədi'**
  String get ingredientRequestFailed;

  /// Screen reader name of − on the amount sheet.
  ///
  /// In az, this message translates to:
  /// **'Azalt'**
  String get ownMealAmountLess;

  /// Screen reader name of + on the amount sheet.
  ///
  /// In az, this message translates to:
  /// **'Artır'**
  String get ownMealAmountMore;

  /// Button of the amount sheet.
  ///
  /// In az, this message translates to:
  /// **'Hazırdır'**
  String get ownMealAmountDone;

  /// How much one piece, spoon or clove weighs, on the amount sheet. Keep the sign ≈.
  ///
  /// In az, this message translates to:
  /// **'1 {unit} ≈ {grams} q'**
  String ownMealUnitWeighs(String unit, int grams);

  /// What the chosen amount of an ingredient has, on the amount sheet.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal · zülal {protein} q · karb. {carbs} q · yağ {fat} q'**
  String ownMealAmountNumbers(int kcal, int protein, int carbs, int fat);

  /// Short unit word under a number: grams.
  ///
  /// In az, this message translates to:
  /// **'q'**
  String get unitShortGram;

  /// Short unit word under a number: pieces.
  ///
  /// In az, this message translates to:
  /// **'ədəd'**
  String get unitShortPiece;

  /// Short unit word under a number: sheets, such as lavash.
  ///
  /// In az, this message translates to:
  /// **'vərəq'**
  String get unitShortSheet;

  /// Short unit word under a number: tablespoons.
  ///
  /// In az, this message translates to:
  /// **'x.q.'**
  String get unitShortTablespoon;

  /// Short unit word under a number: garlic cloves.
  ///
  /// In az, this message translates to:
  /// **'diş'**
  String get unitShortClove;

  /// Shown when saving an own meal without a name or ingredients.
  ///
  /// In az, this message translates to:
  /// **'Yeməyə ad ver və ən azı bir inqrediyent əlavə et.'**
  String get ownMealProblem;

  /// Main button on the page of a new own meal: saves it and logs one serving.
  ///
  /// In az, this message translates to:
  /// **'Gündəliyə əlavə et'**
  String get ownMealLog;

  /// Main button on the page of a saved own meal.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxla'**
  String get ownMealSave;

  /// Shown on the own meal page when the ingredients can't be read.
  ///
  /// In az, this message translates to:
  /// **'İnqrediyentlər yüklənmədi. İnternetə qoşul və yenidən aç.'**
  String get ownMealLoadFailed;

  /// Above a planned meal's name.
  ///
  /// In az, this message translates to:
  /// **'{slot} · Plan'**
  String diaryPlanSlot(String slot);

  /// Read after a week day that has planned meals.
  ///
  /// In az, this message translates to:
  /// **'planı var'**
  String get diaryHasPlan;

  /// The ‹ button above the week strip.
  ///
  /// In az, this message translates to:
  /// **'Əvvəlki həftə'**
  String get diaryWeekBack;

  /// The › button above the week strip.
  ///
  /// In az, this message translates to:
  /// **'Növbəti həftə'**
  String get diaryWeekAhead;

  /// Over the planned calories on a coming day.
  ///
  /// In az, this message translates to:
  /// **'Günün planı'**
  String get diaryPlanTotal;

  /// After the planned calories: the day's calorie goal.
  ///
  /// In az, this message translates to:
  /// **'/ {goal} kkal'**
  String diaryPlanGoal(int goal);

  /// The Diary's Add button on a coming day.
  ///
  /// In az, this message translates to:
  /// **'Plana'**
  String get diaryAddPlan;

  /// Title of the Add sheet on a coming day. day is the weekday name.
  ///
  /// In az, this message translates to:
  /// **'{day} üçün plan'**
  String diaryAddPlanTitle(String day);

  /// Title of the picked day's planned meals.
  ///
  /// In az, this message translates to:
  /// **'Plan'**
  String get diaryPlans;

  /// How many meals are planned on the picked day.
  ///
  /// In az, this message translates to:
  /// **'{count} yemək'**
  String diaryPlanCount(int count);

  /// Shown on a coming day with nothing planned.
  ///
  /// In az, this message translates to:
  /// **'Hələ plan yoxdur. \"Plana\" ilə yemək əlavə et.'**
  String get diaryNoPlans;

  /// Button on today's planned meal: writes it into the diary.
  ///
  /// In az, this message translates to:
  /// **'Yedim'**
  String get diaryAteIt;

  /// Screen reader label of the Ate it button.
  ///
  /// In az, this message translates to:
  /// **'{dish} yedim, gündəliyə yaz'**
  String diaryAteItLabel(String dish);

  /// Screen reader action that removes a planned meal.
  ///
  /// In az, this message translates to:
  /// **'{dish} plandan sil'**
  String diaryRemovePlan(String dish);

  /// Title of the sheet that plans a dish.
  ///
  /// In az, this message translates to:
  /// **'Plana əlavə et'**
  String get planSheetTitle;

  /// The button at the bottom of the plan sheet.
  ///
  /// In az, this message translates to:
  /// **'Plana əlavə et'**
  String get planSheetButton;

  /// The first day on the plan sheet.
  ///
  /// In az, this message translates to:
  /// **'Bu gün'**
  String get planToday;

  /// Recipe detail button that plans the dish for a day.
  ///
  /// In az, this message translates to:
  /// **'Plana əlavə et'**
  String get recipePlan;

  /// Toast title after a dish was planned.
  ///
  /// In az, this message translates to:
  /// **'Plana əlavə olundu'**
  String get planAdded;

  /// Toast text after a dish was planned: the weekday and meal of the day.
  ///
  /// In az, this message translates to:
  /// **'{day}, {slot}'**
  String planAddedWhen(String day, String slot);

  /// Category chip: dishes that fit what is left of today's goals.
  ///
  /// In az, this message translates to:
  /// **'Hədəfimə uyğun'**
  String get categoryGoals;

  /// Above the For my goals deck: what is left of today's goals.
  ///
  /// In az, this message translates to:
  /// **'Bu gün qalıb: {kcal} kkal · {protein} q protein'**
  String goalsLeft(int kcal, int protein);

  /// For my goals when almost no calories are left today.
  ///
  /// In az, this message translates to:
  /// **'Bugünkü kalori hədəfinə çatmısan. Sabah yeni təkliflər olacaq.'**
  String get goalsDayDone;

  /// For my goals when every dish has more calories than are left.
  ///
  /// In az, this message translates to:
  /// **'Qalan {kcal} kkal-a sığan yemək yoxdur.'**
  String goalsNoneFit(int kcal);

  /// Title of the Basket card that adds what the meal plan needs.
  ///
  /// In az, this message translates to:
  /// **'Planındakı yeməklər üçün'**
  String get planToBasketTitle;

  /// How many planned dishes and things to buy, not counting what is at home or already in the basket.
  ///
  /// In az, this message translates to:
  /// **'{dishes} yemək · {items} məhsul lazımdır'**
  String planToBasketText(int dishes, int items);

  /// Button on the plan card in the Basket.
  ///
  /// In az, this message translates to:
  /// **'Səbətə at'**
  String get planToBasketAdd;

  /// The label next to the Nush logo on the "I cooked it" Instagram story card.
  ///
  /// In az, this message translates to:
  /// **'Bişirdim'**
  String get storyCooked;

  /// The line above the dish on the story card. {date} is the day and month, such as 18 dekabr.
  ///
  /// In az, this message translates to:
  /// **'Bu gün evdə bişirdim · {date}'**
  String storyCookedDate(String date);

  /// Under the cooking time on the story card, such as 120.
  ///
  /// In az, this message translates to:
  /// **'dəqiqə'**
  String get storyMinutes;

  /// Under the calories of one serving on the story card.
  ///
  /// In az, this message translates to:
  /// **'kkal / porsiya'**
  String get storyKcalPerServing;

  /// Under the grams of protein on the story card.
  ///
  /// In az, this message translates to:
  /// **'zülal'**
  String get storyProtein;

  /// The big title after the last step of How to make, above the share sheet.
  ///
  /// In az, this message translates to:
  /// **'Nuş olsun!'**
  String get shareDoneTitle;

  /// The small line above "Enjoy your meal!": how many steps the recipe had.
  ///
  /// In az, this message translates to:
  /// **'Bitdi · {count} addım'**
  String shareDoneSteps(int count);

  /// The light first part of the share sheet's title. The bold part follows it.
  ///
  /// In az, this message translates to:
  /// **'Story-də '**
  String get shareTitleStart;

  /// The bold second part of the share sheet's title.
  ///
  /// In az, this message translates to:
  /// **'paylaş'**
  String get shareTitleEnd;

  /// The main button: opens Instagram's story editor with the card.
  ///
  /// In az, this message translates to:
  /// **'Instagram Story'**
  String get shareInstagram;

  /// Opens the phone's share sheet with the card picture.
  ///
  /// In az, this message translates to:
  /// **'Başqa tətbiq'**
  String get shareOtherApp;

  /// Saves the card picture in the phone's photos.
  ///
  /// In az, this message translates to:
  /// **'Şəkli saxla'**
  String get shareSave;

  /// Toast title after the card was saved.
  ///
  /// In az, this message translates to:
  /// **'Şəkil saxlandı'**
  String get shareSavedTitle;

  /// Toast text after the card was saved.
  ///
  /// In az, this message translates to:
  /// **'Qalereyada tapa bilərsən.'**
  String get shareSavedText;

  /// Toast title when sharing or saving the card failed.
  ///
  /// In az, this message translates to:
  /// **'Alınmadı'**
  String get shareFailedTitle;

  /// Toast text when sharing or saving the card failed.
  ///
  /// In az, this message translates to:
  /// **'Bir az sonra yenidən cəhd et.'**
  String get shareFailedText;

  /// What a screen reader says for the share page's close button.
  ///
  /// In az, this message translates to:
  /// **'Bağla'**
  String get shareClose;

  /// What a screen reader says for the card preview.
  ///
  /// In az, this message translates to:
  /// **'Story kartı: {dish}'**
  String sharePreview(String dish);

  /// Opens the camera, to put the user's own photo on the story card.
  ///
  /// In az, this message translates to:
  /// **'Öz şəklimi çək'**
  String get shareOwnPhoto;

  /// Drops the user's own photo from the story card.
  ///
  /// In az, this message translates to:
  /// **'Reseptin şəklini qaytar'**
  String get shareRecipePhoto;

  /// Toast title when the camera can't be used.
  ///
  /// In az, this message translates to:
  /// **'Kamera açılmadı'**
  String get shareCameraTitle;

  /// Toast text when the camera can't be used.
  ///
  /// In az, this message translates to:
  /// **'Telefonun ayarlarında Nush üçün kameraya icazə ver.'**
  String get shareCameraText;

  /// The button on the Diary's ring card. It opens the page with the "today's result" story card.
  ///
  /// In az, this message translates to:
  /// **'Nəticəni paylaş'**
  String get shareDay;

  /// Screen reader name of the share button over a recipe's photo.
  ///
  /// In az, this message translates to:
  /// **'Resepti paylaş'**
  String get shareRecipe;

  /// A switch under the "today's result" story card.
  ///
  /// In az, this message translates to:
  /// **'Kalorini göstər'**
  String get shareShowCalories;

  /// The small line under "Show calories".
  ///
  /// In az, this message translates to:
  /// **'Söndürsən, kartda yalnız zülal qalır.'**
  String get shareShowCaloriesMore;

  /// The light first line of the "today's result" card, above the grams of protein.
  ///
  /// In az, this message translates to:
  /// **'Bu gün'**
  String get storyToday;

  /// The same line when the card is about a past day, and what a screen reader calls the card.
  ///
  /// In az, this message translates to:
  /// **'Günün nəticəsi'**
  String get storyDayResult;

  /// Name of the calorie ring on the "today's result" card.
  ///
  /// In az, this message translates to:
  /// **'Kalori'**
  String get storyCalories;

  /// Name of the protein ring on the "today's result" card.
  ///
  /// In az, this message translates to:
  /// **'Zülal'**
  String get storyProteinName;

  /// After the bold calories eaten, such as 1 435 / 2 000 kkal. Keep the space at the start.
  ///
  /// In az, this message translates to:
  /// **' / {goal} kkal'**
  String storyCaloriesGoal(String goal);

  /// After the bold grams of protein eaten, such as 40 q / 50 q. Keep the space at the start.
  ///
  /// In az, this message translates to:
  /// **' / {goal} q'**
  String storyProteinGoal(int goal);

  /// The same when the day's protein goal is reached. Keep the space at the start.
  ///
  /// In az, this message translates to:
  /// **' / {goal} q, hədəf keçildi'**
  String storyProteinReached(int goal);

  /// Under a meal on the "today's result" card: the meal of the day and its protein, such as Nahar · 40 q.
  ///
  /// In az, this message translates to:
  /// **'{slot} · {grams} q'**
  String storyMeal(String slot, int grams);

  /// The light first line of the recipe story card. The bold second line follows it.
  ///
  /// In az, this message translates to:
  /// **'Bunu'**
  String get storyTryStart;

  /// The bold second line of the recipe story card.
  ///
  /// In az, this message translates to:
  /// **'sınamalısan'**
  String get storyTryEnd;

  /// On the photo of the recipe story card, for one serving.
  ///
  /// In az, this message translates to:
  /// **'{kcal} kkal · {protein} q zülal'**
  String storyRecipeNumbers(int kcal, int protein);

  /// Under the recipe story card, above the empty place for Instagram's link sticker.
  ///
  /// In az, this message translates to:
  /// **'Resepti Nush-da aç'**
  String get storyOpenRecipe;

  /// After the large grams of protein on the "today's result" card, as in 70 q zülal.
  ///
  /// In az, this message translates to:
  /// **'zülal'**
  String get storyProteinEaten;

  /// The small pill next to a feature of Nush Plus. Don't translate it.
  ///
  /// In az, this message translates to:
  /// **'Plus'**
  String get plusMark;

  /// Third way on the Add sheet: a photo of the plate.
  ///
  /// In az, this message translates to:
  /// **'Şəkil çək'**
  String get diaryAddPhoto;

  /// Under Take a photo on the Add sheet.
  ///
  /// In az, this message translates to:
  /// **'Boşqabı AI tanıyır, kalorini Nush hesablayır'**
  String get diaryAddPhotoText;

  /// Button that opens the camera.
  ///
  /// In az, this message translates to:
  /// **'Şəkil çək'**
  String get aiPhotoTake;

  /// Under the hints, before the camera opens.
  ///
  /// In az, this message translates to:
  /// **'Şəkil tanınmaq üçün Google-un AI xidmətinə göndərilir, Google ondan öz məhsullarını yaxşılaşdırmaq üçün istifadə edə bilər. Nush şəkli saxlamır. Şəkildə insan və sənəd olmasın.'**
  String get aiPhotoPrivacy;

  /// First, light line of the plate photo page: Photo of / your plate.
  ///
  /// In az, this message translates to:
  /// **'Boşqabın'**
  String get platePhotoLight;

  /// Second, bold line of the plate photo page.
  ///
  /// In az, this message translates to:
  /// **'şəkli'**
  String get platePhotoBold;

  /// First hint before the photo.
  ///
  /// In az, this message translates to:
  /// **'Boşqabı bir az yuxarıdan, bütöv çək.'**
  String get platePhotoHintWhole;

  /// Second hint before the photo.
  ///
  /// In az, this message translates to:
  /// **'AI yeməyi və qramları təxmin edir. Sən düzəldib təsdiqləyirsən.'**
  String get platePhotoHintGuess;

  /// Third hint before the photo.
  ///
  /// In az, this message translates to:
  /// **'Kalori həmişə Nush-un öz cədvəlindən hesablanır.'**
  String get platePhotoHintKcal;

  /// While the AI looks at the photo of the plate.
  ///
  /// In az, this message translates to:
  /// **'Boşqaba baxıram'**
  String get platePhotoLooking;

  /// Button when the AI gave no answer. Opens the own meal page.
  ///
  /// In az, this message translates to:
  /// **'Əl ilə əlavə et'**
  String get platePhotoManual;

  /// First, light line of the own meal page for a meal from a photo: Found in / the photo.
  ///
  /// In az, this message translates to:
  /// **'Şəkildən'**
  String get platePhotoFoundLight;

  /// Second, bold line of the own meal page for a meal from a photo.
  ///
  /// In az, this message translates to:
  /// **'tapdıqlarım'**
  String get platePhotoFoundBold;

  /// No description provided for @ourPortion.
  ///
  /// In az, this message translates to:
  /// **'Bizim 1 porsiya'**
  String get ourPortion;

  /// No description provided for @fixResult.
  ///
  /// In az, this message translates to:
  /// **'Nəticəni düzəlt'**
  String get fixResult;

  /// No description provided for @fixResultTitle.
  ///
  /// In az, this message translates to:
  /// **'Nə səhvdir?'**
  String get fixResultTitle;

  /// No description provided for @fixResultHint.
  ///
  /// In az, this message translates to:
  /// **'Məsələn: sous yoxdur, qatıq var.'**
  String get fixResultHint;

  /// No description provided for @fixResultSend.
  ///
  /// In az, this message translates to:
  /// **'Göndər'**
  String get fixResultSend;

  /// No description provided for @fixResultLooking.
  ///
  /// In az, this message translates to:
  /// **'Düzəldirəm…'**
  String get fixResultLooking;

  /// Next to the portion stepper.
  ///
  /// In az, this message translates to:
  /// **'Nə qədər yedin'**
  String get platePortion;

  /// Under How much you ate.
  ///
  /// In az, this message translates to:
  /// **'Porsiya şəkildən təxmin edilib'**
  String get platePortionNote;

  /// Screen reader text of the minus button.
  ///
  /// In az, this message translates to:
  /// **'Yarım porsiya az'**
  String get platePortionLess;

  /// Screen reader text of the plus button.
  ///
  /// In az, this message translates to:
  /// **'Yarım porsiya çox'**
  String get platePortionMore;

  /// Heading over foods on a photographed plate that the app has no data for.
  ///
  /// In az, this message translates to:
  /// **'Bunlar siyahımızda yoxdur'**
  String get plateMissingTitle;

  /// Under those names.
  ///
  /// In az, this message translates to:
  /// **'Kaloriyə daxil deyil. Əvəzini özün seçib əlavə edə bilərsən.'**
  String get plateMissingNote;

  /// Button that opens the own meal page.
  ///
  /// In az, this message translates to:
  /// **'Davam et'**
  String get plateMissingContinue;

  /// Row on Discover that opens the three dishes of the day.
  ///
  /// In az, this message translates to:
  /// **'Bu gün sənə uyğun'**
  String get todayRow;

  /// Under that title.
  ///
  /// In az, this message translates to:
  /// **'Hədəfinə və evdəkilərə görə 3 yemək'**
  String get todayRowText;

  /// First line of the page title.
  ///
  /// In az, this message translates to:
  /// **'Bu gün'**
  String get todayLight;

  /// Second line of the page title.
  ///
  /// In az, this message translates to:
  /// **'sənə uyğun'**
  String get todayBold;

  /// Why these dishes.
  ///
  /// In az, this message translates to:
  /// **'Gündəlik hədəfinə, tez işlədilməli ərzağa və son günlər yediyinə görə seçilib.'**
  String get todayNote;

  /// For users without Plus.
  ///
  /// In az, this message translates to:
  /// **'Gündə 1 təklif pulsuzdur. Nush Plus-da daha çoxdur.'**
  String get todayFreeNote;

  /// Plus button that shows other dishes.
  ///
  /// In az, this message translates to:
  /// **'Başqa 3 yemək'**
  String get todayAnother;

  /// When no recipe is safe to suggest.
  ///
  /// In az, this message translates to:
  /// **'Sənə uyğun resept tapmadıq.'**
  String get todayEmpty;

  /// Button that asks us to add a dish.
  ///
  /// In az, this message translates to:
  /// **'Bu yeməyi istəyirəm'**
  String get todayWant;

  /// When the recipes could not be loaded.
  ///
  /// In az, this message translates to:
  /// **'Reseptlər yüklənmədi.'**
  String get todayFailed;

  /// Button under that.
  ///
  /// In az, this message translates to:
  /// **'Yenidən yoxla'**
  String get todayRetry;

  /// Heading of the sheet.
  ///
  /// In az, this message translates to:
  /// **'Hansı yeməyi istəyirsən?'**
  String get dishRequestTitle;

  /// Label of the field.
  ///
  /// In az, this message translates to:
  /// **'Yeməyin adı'**
  String get dishRequestName;

  /// Title of the message after sending.
  ///
  /// In az, this message translates to:
  /// **'Göndərildi'**
  String get dishRequestSentTitle;

  /// Under that title.
  ///
  /// In az, this message translates to:
  /// **'İstəyini aldıq, yoxlayacağıq.'**
  String get dishRequestSentText;

  /// Row on My pantry.
  ///
  /// In az, this message translates to:
  /// **'Soyuducunun şəkli'**
  String get fridgePhoto;

  /// Under Photo of the fridge.
  ///
  /// In az, this message translates to:
  /// **'AI məhsulları tanıyır, sən təsdiqləyirsən'**
  String get fridgePhotoText;

  /// First, light line of the fridge photo page.
  ///
  /// In az, this message translates to:
  /// **'Soyuducunun'**
  String get fridgePhotoLight;

  /// Second, bold line of the fridge photo page.
  ///
  /// In az, this message translates to:
  /// **'şəkli'**
  String get fridgePhotoBold;

  /// First hint before the photo.
  ///
  /// In az, this message translates to:
  /// **'Rəfləri yaxından və işıqlı çək.'**
  String get fridgePhotoHintNear;

  /// Second hint before the photo.
  ///
  /// In az, this message translates to:
  /// **'AI gördüyü məhsulları yazır. Sən səhv olanı çıxarırsan.'**
  String get fridgePhotoHintGuess;

  /// While the AI looks at the photo of the fridge.
  ///
  /// In az, this message translates to:
  /// **'Rəflərə baxıram'**
  String get fridgePhotoLooking;

  /// First, light line over the foods found.
  ///
  /// In az, this message translates to:
  /// **'Soyuducuda'**
  String get fridgeFoundLight;

  /// Second, bold line over the foods found.
  ///
  /// In az, this message translates to:
  /// **'bunlar var'**
  String get fridgeFoundBold;

  /// Over the foods found.
  ///
  /// In az, this message translates to:
  /// **'Şəkildə görünməyənlər silinmir. Rəfləri və qapını ayrıca çəkə bilərsən.'**
  String get fridgeFoundNote;

  /// Button that puts the foods into My pantry.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} məhsulu əlavə et}}'**
  String fridgeAdd(int count);

  /// Toast title after the foods went into My pantry.
  ///
  /// In az, this message translates to:
  /// **'Əlavə olundu'**
  String get fridgeAddedTitle;

  /// Toast text after the foods went into My pantry.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} məhsul evdəkilərə yazıldı.}}'**
  String fridgeAddedText(int count);

  /// Title when the daily AI limit is reached.
  ///
  /// In az, this message translates to:
  /// **'Bugünkü limit bitdi'**
  String get aiLimitTitle;

  /// Text when the daily AI limit is reached.
  ///
  /// In az, this message translates to:
  /// **'AI sabah yenidən cavab verəcək. Qalan hər şey işləyir.'**
  String get aiLimitText;

  /// Title when the photo shows no food.
  ///
  /// In az, this message translates to:
  /// **'Yemək görmədim'**
  String get aiNotFoundTitle;

  /// Text when the photo shows no food.
  ///
  /// In az, this message translates to:
  /// **'Daha işıqlı yerdə, bir az yaxından çək.'**
  String get aiNotFoundText;

  /// Title when the AI is overloaded.
  ///
  /// In az, this message translates to:
  /// **'AI indi cavab vermir'**
  String get aiBusyTitle;

  /// Text when the AI is overloaded.
  ///
  /// In az, this message translates to:
  /// **'Bir azdan yenidən cəhd et.'**
  String get aiBusyText;

  /// Title when the feature was just switched off.
  ///
  /// In az, this message translates to:
  /// **'Bu hələ açıq deyil'**
  String get aiNotAllowedTitle;

  /// Text when the feature was just switched off.
  ///
  /// In az, this message translates to:
  /// **'Bu funksiya hesabında hələ açılmayıb.'**
  String get aiNotAllowedText;

  /// Title when the AI needs internet.
  ///
  /// In az, this message translates to:
  /// **'İnternet yoxdur'**
  String get aiOfflineTitle;

  /// Text when the AI needs internet.
  ///
  /// In az, this message translates to:
  /// **'İnternetə qoşul və yenidən cəhd et.'**
  String get aiOfflineText;

  /// Carbs where there is little room, on the dark card with a meal's numbers.
  ///
  /// In az, this message translates to:
  /// **'Karb.'**
  String get macroCarbsShort;

  /// Title of the automatic week menu, on the Diary and on its sheet.
  ///
  /// In az, this message translates to:
  /// **'Həftəlik menyu'**
  String get weekMenuTitle;

  /// What the automatic week menu does, on the Diary.
  ///
  /// In az, this message translates to:
  /// **'Hədəfinə uyğun 7 günün yeməklərini seçək, alınacaqları səbətə yığaq.'**
  String get weekMenuText;

  /// Button on the Diary that opens the week menu's choices.
  ///
  /// In az, this message translates to:
  /// **'Menyu qur'**
  String get weekMenuStart;

  /// The menu's days and the calorie goal of one day.
  ///
  /// In az, this message translates to:
  /// **'{days} · gündə {kcal} kkal'**
  String weekMenuFor(String days, String kcal);

  /// The choice of no diet, next to Vegetarian and Gluten-free.
  ///
  /// In az, this message translates to:
  /// **'Hər şey'**
  String get weekMenuAllDishes;

  /// Switch: a dinner is also the next day's lunch.
  ///
  /// In az, this message translates to:
  /// **'Bir dəfə bişir, iki gün ye'**
  String get weekMenuCookAhead;

  /// Explains the switch "Cook once, eat twice".
  ///
  /// In az, this message translates to:
  /// **'Şam yeməyi sabahın naharı olur'**
  String get weekMenuCookAheadMore;

  /// Week menu switch: no dish twice in a week.
  ///
  /// In az, this message translates to:
  /// **'Yeməklər təkrarlanmasın'**
  String get weekMenuNoRepeats;

  /// Under weekMenuNoRepeats.
  ///
  /// In az, this message translates to:
  /// **'Hər yemək bir dəfə seçilir, çatmasa təkrar olunur'**
  String get weekMenuNoRepeatsMore;

  /// Switch: the week menu prefers dishes made with what is at home.
  ///
  /// In az, this message translates to:
  /// **'Evdəkilərdən qur'**
  String get weekMenuPantry;

  /// Under the switch "Use what's at home": how many ingredients are at home.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{Evdəki {count} məhsulla bişənlər önə keçir}}'**
  String weekMenuPantryMore(int count);

  /// Under the same switch while nothing is marked as being at home. A tap opens that list.
  ///
  /// In az, this message translates to:
  /// **'Əvvəlcə evdə olanları seç'**
  String get weekMenuPantryEmpty;

  /// Under the choices of the week menu.
  ///
  /// In az, this message translates to:
  /// **'Artıq planladığın yeməklər yerində qalır, yalnız boş yerlər dolur.'**
  String get weekMenuKeeps;

  /// The button that puts the week menu together.
  ///
  /// In az, this message translates to:
  /// **'Menyunu qur'**
  String get weekMenuBuild;

  /// The light first line of the week menu page. The bold second line follows it.
  ///
  /// In az, this message translates to:
  /// **'Həftəlik'**
  String get weekMenuHeadlineStart;

  /// The bold second line of the week menu page.
  ///
  /// In az, this message translates to:
  /// **'menyun'**
  String get weekMenuHeadlineEnd;

  /// Button that makes another week menu.
  ///
  /// In az, this message translates to:
  /// **'Başqa variant'**
  String get weekMenuOther;

  /// Under the average calories of one day.
  ///
  /// In az, this message translates to:
  /// **'kkal gündə'**
  String get weekMenuKcal;

  /// The average protein of one day.
  ///
  /// In az, this message translates to:
  /// **'{grams} q'**
  String weekMenuGrams(int grams);

  /// Under the average protein of one day.
  ///
  /// In az, this message translates to:
  /// **'zülal gündə'**
  String get weekMenuProtein;

  /// Under the number of different dishes in the week menu.
  ///
  /// In az, this message translates to:
  /// **'fərqli yemək'**
  String get weekMenuDishes;

  /// Above a lunch that was cooked for the dinner before.
  ///
  /// In az, this message translates to:
  /// **'{slot} · dünəndən hazır'**
  String weekMenuReady(String slot);

  /// How many servings of a planned dish are eaten. Count chooses the word, servings is the number as it is shown.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{servings} porsiya}}'**
  String mealServings(num count, String servings);

  /// Screen reader label of the button that swaps one dish of the week menu.
  ///
  /// In az, this message translates to:
  /// **'{dish}: başqası ilə dəyiş'**
  String weekMenuSwap(String dish);

  /// Button that plans the week menu and puts what it needs into the basket.
  ///
  /// In az, this message translates to:
  /// **'Plana və səbətə əlavə et'**
  String get weekMenuSave;

  /// Button that only plans the week menu.
  ///
  /// In az, this message translates to:
  /// **'Yalnız plana əlavə et'**
  String get weekMenuSavePlan;

  /// Toast title after the week menu was planned.
  ///
  /// In az, this message translates to:
  /// **'Menyu plandadır'**
  String get weekMenuSaved;

  /// Toast text: how many things the week menu put into the basket.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =0{Yeni heç nə almaq lazım deyil} other{{count} məhsul səbətə əlavə olundu}}'**
  String weekMenuSavedBasket(int count);

  /// Toast text after the week menu was planned without the basket.
  ///
  /// In az, this message translates to:
  /// **'Yeməklər Gündəlikdə, öz günlərindədir'**
  String get weekMenuSavedPlan;

  /// On the week menu page when no dish fits the choices.
  ///
  /// In az, this message translates to:
  /// **'Bu seçimlərə uyğun yemək tapılmadı. Geri qayıdıb seçimləri dəyiş.'**
  String get weekMenuNothing;

  /// On the week menu page when the recipes could not be loaded.
  ///
  /// In az, this message translates to:
  /// **'Menyunu qurmaq alınmadı.'**
  String get weekMenuError;

  /// Row on Profile that opens the recipes the user wrote.
  ///
  /// In az, this message translates to:
  /// **'Reseptlərim'**
  String get ownRecipes;

  /// The light first line of the page with the user's recipes.
  ///
  /// In az, this message translates to:
  /// **'Mənim'**
  String get ownRecipesLight;

  /// The bold second line, after ownRecipesLight.
  ///
  /// In az, this message translates to:
  /// **'reseptlərim'**
  String get ownRecipesBold;

  /// Under the title of the user's recipes, next to a lock.
  ///
  /// In az, this message translates to:
  /// **'Bunları yalnız sən görürsən'**
  String get ownRecipesPrivate;

  /// On the page with the user's recipes while there are none.
  ///
  /// In az, this message translates to:
  /// **'Hələ öz reseptin yoxdur. Evdə bişirdiyin bir yeməklə başla.'**
  String get ownRecipesEmpty;

  /// The + button that starts a recipe, for screen readers, and the button on the empty page.
  ///
  /// In az, this message translates to:
  /// **'Yeni resept'**
  String get ownRecipeNew;

  /// On the card of a recipe that isn't finished.
  ///
  /// In az, this message translates to:
  /// **'Qaralama'**
  String get ownRecipeDraft;

  /// In place of the name of a draft without one.
  ///
  /// In az, this message translates to:
  /// **'Adsız resept'**
  String get ownRecipeNoName;

  /// The light first line of the page where a recipe is written.
  ///
  /// In az, this message translates to:
  /// **'Yeni'**
  String get ownRecipeNewLight;

  /// The bold second line, after ownRecipeNewLight.
  ///
  /// In az, this message translates to:
  /// **'resept'**
  String get ownRecipeNewBold;

  /// The light first line when a saved recipe is changed.
  ///
  /// In az, this message translates to:
  /// **'Resepti'**
  String get ownRecipeEditLight;

  /// The bold second line, after ownRecipeEditLight.
  ///
  /// In az, this message translates to:
  /// **'dəyiş'**
  String get ownRecipeEditBold;

  /// The pencil button on the user's own recipe, for screen readers.
  ///
  /// In az, this message translates to:
  /// **'Resepti dəyiş'**
  String get ownRecipeEdit;

  /// On the empty place for the dish's photo.
  ///
  /// In az, this message translates to:
  /// **'Şəkil əlavə et'**
  String get ownRecipePhotoAdd;

  /// The pill on the dish's photo.
  ///
  /// In az, this message translates to:
  /// **'Dəyiş'**
  String get ownRecipePhotoChange;

  /// What a screen reader says for the dish's photo.
  ///
  /// In az, this message translates to:
  /// **'Şəkli dəyiş'**
  String get ownRecipePhotoChangeLabel;

  /// Title of the sheet that asks where the photo comes from.
  ///
  /// In az, this message translates to:
  /// **'Yeməyin şəkli'**
  String get ownRecipePhotoTitle;

  /// Choice that opens the camera.
  ///
  /// In az, this message translates to:
  /// **'Şəkil çək'**
  String get ownRecipePhotoCamera;

  /// Under ownRecipePhotoCamera.
  ///
  /// In az, this message translates to:
  /// **'Kamera ilə, indi'**
  String get ownRecipePhotoCameraMore;

  /// Choice that opens the phone's photos.
  ///
  /// In az, this message translates to:
  /// **'Qalereyadan seç'**
  String get ownRecipePhotoGallery;

  /// Under ownRecipePhotoGallery.
  ///
  /// In az, this message translates to:
  /// **'Hazır şəkillərindən'**
  String get ownRecipePhotoGalleryMore;

  /// Toast title when the camera or a photo can't be opened.
  ///
  /// In az, this message translates to:
  /// **'Şəkil açılmadı'**
  String get ownRecipePhotoFailed;

  /// Toast text, after ownRecipePhotoFailed.
  ///
  /// In az, this message translates to:
  /// **'Telefonun ayarlarında Nush üçün icazəni yoxla və ya başqa şəkil seç.'**
  String get ownRecipePhotoFailedMore;

  /// Label of the name field.
  ///
  /// In az, this message translates to:
  /// **'Reseptin adı'**
  String get ownRecipeName;

  /// Hint in the name field.
  ///
  /// In az, this message translates to:
  /// **'Məsələn, nənəmin qutabı'**
  String get ownRecipeNameHint;

  /// Title over the kitchens to pick from.
  ///
  /// In az, this message translates to:
  /// **'Mətbəx'**
  String get ownRecipeKitchen;

  /// The choice when none of the kitchens fits.
  ///
  /// In az, this message translates to:
  /// **'Başqa'**
  String get ownRecipeKitchenOther;

  /// Title over the kinds of dish to pick from.
  ///
  /// In az, this message translates to:
  /// **'Növü'**
  String get ownRecipeCategory;

  /// Next to a title: this may be left out.
  ///
  /// In az, this message translates to:
  /// **'istəyə görə'**
  String get ownRecipeOptional;

  /// A kind of dish.
  ///
  /// In az, this message translates to:
  /// **'Şorba'**
  String get ownRecipeCategorySoup;

  /// Title over easy, medium and hard.
  ///
  /// In az, this message translates to:
  /// **'Çətinlik'**
  String get ownRecipeDifficulty;

  /// Next to the stepper for the minutes.
  ///
  /// In az, this message translates to:
  /// **'Hazırlama vaxtı'**
  String get ownRecipeTime;

  /// The small word under a number of minutes.
  ///
  /// In az, this message translates to:
  /// **'dəq'**
  String get ownRecipeMinutes;

  /// The − button, for screen readers.
  ///
  /// In az, this message translates to:
  /// **'Vaxtı azalt'**
  String get ownRecipeTimeLess;

  /// The + button, for screen readers.
  ///
  /// In az, this message translates to:
  /// **'Vaxtı artır'**
  String get ownRecipeTimeMore;

  /// Title over the steps of the recipe.
  ///
  /// In az, this message translates to:
  /// **'Hazırlanması'**
  String get ownRecipeSteps;

  /// Button under the steps.
  ///
  /// In az, this message translates to:
  /// **'Addım əlavə et'**
  String get ownRecipeAddStep;

  /// The handle that drags a step, for screen readers.
  ///
  /// In az, this message translates to:
  /// **'Addımın yerini dəyiş'**
  String get ownRecipeMoveStep;

  /// Hint in the field for a step's text.
  ///
  /// In az, this message translates to:
  /// **'Nə etmək lazımdır?'**
  String get ownRecipeStepText;

  /// Next to the stepper for a step's timer.
  ///
  /// In az, this message translates to:
  /// **'Taymer'**
  String get ownRecipeTimer;

  /// Under ownRecipeTimer.
  ///
  /// In az, this message translates to:
  /// **'Bişirəndə vaxtı özü sayacaq'**
  String get ownRecipeTimerMore;

  /// Under the dash when a step has no timer.
  ///
  /// In az, this message translates to:
  /// **'yoxdur'**
  String get ownRecipeTimerNone;

  /// Over the save button when something is missing.
  ///
  /// In az, this message translates to:
  /// **'Reseptə ad ver, ən azı bir inqrediyent və bir addım əlavə et.'**
  String get ownRecipeProblem;

  /// Toast title after leaving an unfinished recipe.
  ///
  /// In az, this message translates to:
  /// **'Qaralama saxlandı'**
  String get ownRecipeDraftSaved;

  /// Toast text, after ownRecipeDraftSaved.
  ///
  /// In az, this message translates to:
  /// **'Reseptlərim bölməsindən davam edə bilərsən.'**
  String get ownRecipeDraftSavedMore;

  /// Toast title when the phone couldn't save the photo.
  ///
  /// In az, this message translates to:
  /// **'Resept saxlanmadı'**
  String get ownRecipeSaveFailed;

  /// Title of the sheet shown when leaving a changed recipe.
  ///
  /// In az, this message translates to:
  /// **'Dəyişikliklər saxlanmayıb'**
  String get ownRecipeLeaveTitle;

  /// Text of that sheet.
  ///
  /// In az, this message translates to:
  /// **'Çıxsan, resept əvvəlki kimi qalacaq.'**
  String get ownRecipeLeaveText;

  /// Main button of that sheet: stay on the page.
  ///
  /// In az, this message translates to:
  /// **'Davam et'**
  String get ownRecipeStay;

  /// Quiet button of that sheet.
  ///
  /// In az, this message translates to:
  /// **'Saxlamadan çıx'**
  String get ownRecipeLeave;

  /// Link at the end of the form, and the button that confirms it.
  ///
  /// In az, this message translates to:
  /// **'Resepti sil'**
  String get ownRecipeDelete;

  /// Title of the sheet that asks before deleting.
  ///
  /// In az, this message translates to:
  /// **'Resept silinsin?'**
  String get ownRecipeDeleteTitle;

  /// Text of that sheet.
  ///
  /// In az, this message translates to:
  /// **'Resept və şəkli silinəcək. Gündəlikdəki keçmiş yeməklərin qalır.'**
  String get ownRecipeDeleteText;

  /// The number of a step.
  ///
  /// In az, this message translates to:
  /// **'Addım {step}'**
  String ownRecipeStepNumber(int step);

  /// The timer of a step, next to a clock.
  ///
  /// In az, this message translates to:
  /// **'{minutes} dəq'**
  String ownRecipeStepTimer(int minutes);

  /// What a screen reader offers for a step.
  ///
  /// In az, this message translates to:
  /// **'Addım {step}: sil'**
  String ownRecipeRemoveStep(int step);

  /// A category on Discover: recipes of the people the user follows.
  ///
  /// In az, this message translates to:
  /// **'Dostlardan'**
  String get categoryFriends;

  /// The row on Profile and the page with the people the user follows.
  ///
  /// In az, this message translates to:
  /// **'Dostlar'**
  String get friends;

  /// Next to the Friends row on Profile.
  ///
  /// In az, this message translates to:
  /// **'İzlə və paylaş'**
  String get friendsDetail;

  /// The light half of the title on the friends page.
  ///
  /// In az, this message translates to:
  /// **'Dostlarını'**
  String get friendsLight;

  /// The bold half of the title on the friends page.
  ///
  /// In az, this message translates to:
  /// **'tap'**
  String get friendsBold;

  /// In the field that searches for people.
  ///
  /// In az, this message translates to:
  /// **'Ad və ya @ad ilə axtar'**
  String get friendsSearch;

  /// The people the user follows.
  ///
  /// In az, this message translates to:
  /// **'İzlədiklərin'**
  String get friendsFollowing;

  /// The people who follow the user.
  ///
  /// In az, this message translates to:
  /// **'İzləyicilərin'**
  String get friendsFollowers;

  /// The people the user has blocked.
  ///
  /// In az, this message translates to:
  /// **'Blokladıqların'**
  String get friendsBlocked;

  /// The empty list of followed people.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç kimi izləmirsən. Dostunu yuxarıda adı ilə axtar.'**
  String get friendsNobodyFollowing;

  /// The empty list of followers.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç kim səni izləmir. Dostlarına @adını de.'**
  String get friendsNobodyFollowers;

  /// The empty list of blocked people.
  ///
  /// In az, this message translates to:
  /// **'Heç kimi bloklamamısan.'**
  String get friendsNobodyBlocked;

  /// When a search for people finds no one.
  ///
  /// In az, this message translates to:
  /// **'Belə adam tapılmadı.'**
  String get friendsNobodyFound;

  /// When people or a profile couldn't be loaded.
  ///
  /// In az, this message translates to:
  /// **'Yüklənmədi. İnternetə qoşul və yenidən yoxla.'**
  String get friendsLoadFailed;

  /// Under the user's own name; opens their public profile.
  ///
  /// In az, this message translates to:
  /// **'Profilim'**
  String get friendsMyProfile;

  /// On the friends page and in the friends deck without an account.
  ///
  /// In az, this message translates to:
  /// **'Dostlarını izləmək üçün hesabın və @adın olmalıdır.'**
  String get friendsNeedAccount;

  /// A button that opens the friends page.
  ///
  /// In az, this message translates to:
  /// **'Dost tap'**
  String get friendsFind;

  /// In place of the friends deck when the user follows no one.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç kimi izləmirsən. İzlədiyin adamların reseptləri burada görünəcək.'**
  String get friendsDeckNobody;

  /// In place of the friends deck when nothing is shared.
  ///
  /// In az, this message translates to:
  /// **'İzlədiyin adamlar hələ resept paylaşmayıb.'**
  String get friendsDeckEmpty;

  /// A button on a profile and in lists of people.
  ///
  /// In az, this message translates to:
  /// **'İzlə'**
  String get follow;

  /// The follow button once the user follows them.
  ///
  /// In az, this message translates to:
  /// **'İzləyirsən'**
  String get following;

  /// What a screen reader says for the follow button.
  ///
  /// In az, this message translates to:
  /// **'{name}: izlə'**
  String followLabel(String name);

  /// A toast's first sentence when following and so on failed.
  ///
  /// In az, this message translates to:
  /// **'Alınmadı.'**
  String get communityFailed;

  /// A toast's second sentence.
  ///
  /// In az, this message translates to:
  /// **'İnternetə qoşul və yenidən yoxla.'**
  String get communityFailedMore;

  /// Under the number of recipes on a profile.
  ///
  /// In az, this message translates to:
  /// **'Resept'**
  String get authorRecipes;

  /// Under the number of followers on a profile.
  ///
  /// In az, this message translates to:
  /// **'İzləyici'**
  String get authorFollowers;

  /// Above the recipes on a profile.
  ///
  /// In az, this message translates to:
  /// **'Reseptlər'**
  String get authorRecipesTitle;

  /// On the profile of somebody the user doesn't follow.
  ///
  /// In az, this message translates to:
  /// **'Reseptlərini görmək üçün izlə.'**
  String get authorFollowToSee;

  /// On a profile without recipes.
  ///
  /// In az, this message translates to:
  /// **'Hələ resept paylaşmayıb.'**
  String get authorNoRecipes;

  /// On the user's own public profile without recipes.
  ///
  /// In az, this message translates to:
  /// **'Hələ resept paylaşmamısan. Reseptini açıb \"Kim görür\" bölməsində İzləyicilər seç.'**
  String get authorNoOwnRecipes;

  /// When a profile doesn't exist.
  ///
  /// In az, this message translates to:
  /// **'Bu profil tapılmadı.'**
  String get authorNotFound;

  /// A round button on a profile that opens a menu.
  ///
  /// In az, this message translates to:
  /// **'Daha çox'**
  String get authorMore;

  /// Blocks a user.
  ///
  /// In az, this message translates to:
  /// **'Blokla'**
  String get authorBlock;

  /// Takes a block away.
  ///
  /// In az, this message translates to:
  /// **'Blokdan çıxar'**
  String get authorUnblock;

  /// What blocking does.
  ///
  /// In az, this message translates to:
  /// **'Bir-birinizi izləməyəcək və reseptlərinizi görməyəcəksiniz. Blokladığını ona demirik.'**
  String get authorBlockText;

  /// A toast's first sentence after blocking.
  ///
  /// In az, this message translates to:
  /// **'Bloklandı.'**
  String get authorBlocked;

  /// A toast's second sentence after blocking.
  ///
  /// In az, this message translates to:
  /// **'Dostlar səhifəsində blokdan çıxara bilərsən.'**
  String get authorBlockedMore;

  /// Opens the sheet with the name and the few words about the user.
  ///
  /// In az, this message translates to:
  /// **'Profili dəyiş'**
  String get profileEdit;

  /// The label of the name field.
  ///
  /// In az, this message translates to:
  /// **'Adın'**
  String get profileName;

  /// In the empty name field.
  ///
  /// In az, this message translates to:
  /// **'Dostların səni necə tanıyır?'**
  String get profileNameHint;

  /// The label of the field for a few words.
  ///
  /// In az, this message translates to:
  /// **'Özün haqqında'**
  String get profileBio;

  /// In the empty field for a few words.
  ///
  /// In az, this message translates to:
  /// **'Məsələn, nənəmin reseptlərini bişirirəm'**
  String get profileBioHint;

  /// In the sheet that changes the public profile.
  ///
  /// In az, this message translates to:
  /// **'Adını, şəklini və bu sözləri Nush-da hamı görə bilər.'**
  String get profilePublicNote;

  /// Saves the public profile.
  ///
  /// In az, this message translates to:
  /// **'Yadda saxla'**
  String get profileSave;

  /// The title of the sheet that asks for a photo.
  ///
  /// In az, this message translates to:
  /// **'Profil şəkli'**
  String get avatarTitle;

  /// What a screen reader says for the avatar without a photo.
  ///
  /// In az, this message translates to:
  /// **'Profil şəkli əlavə et'**
  String get avatarAdd;

  /// What a screen reader says for the avatar with a photo.
  ///
  /// In az, this message translates to:
  /// **'Profil şəklini dəyiş'**
  String get avatarChange;

  /// Takes the profile photo away.
  ///
  /// In az, this message translates to:
  /// **'Şəkli sil'**
  String get avatarRemove;

  /// Under the choice that removes the photo.
  ///
  /// In az, this message translates to:
  /// **'Yerində adının ilk hərfi qalacaq'**
  String get avatarRemoveMore;

  /// A toast's first sentence.
  ///
  /// In az, this message translates to:
  /// **'Şəkil saxlanmadı.'**
  String get avatarFailed;

  /// The title over the choice of who sees an own recipe.
  ///
  /// In az, this message translates to:
  /// **'Kim görür'**
  String get ownRecipeAudience;

  /// Only the author sees the recipe.
  ///
  /// In az, this message translates to:
  /// **'Yalnız mən'**
  String get ownRecipeOnlyMe;

  /// The author's followers see the recipe.
  ///
  /// In az, this message translates to:
  /// **'İzləyicilər'**
  String get ownRecipeFollowers;

  /// Under the choice Followers.
  ///
  /// In az, this message translates to:
  /// **'Səni izləyən hər kəs görür. Səni istənilən adam izləyə bilər.'**
  String get ownRecipeFollowersNote;

  /// Over the save button when a shared recipe has no photo.
  ///
  /// In az, this message translates to:
  /// **'Paylaşmaq üçün yeməyin şəklini əlavə et.'**
  String get ownRecipeNeedsPhoto;

  /// Under the title of the user's recipes when some are shared.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} reseptini başqaları da görür}}'**
  String ownRecipesShared(int count);

  /// When a friend shared a recipe less than a minute ago.
  ///
  /// In az, this message translates to:
  /// **'indicə'**
  String get sharedJustNow;

  /// When a friend shared a recipe.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} dəqiqə əvvəl}}'**
  String sharedMinutes(int count);

  /// When a friend shared a recipe.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} saat əvvəl}}'**
  String sharedHours(int count);

  /// When a friend shared a recipe.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, =1{dünən} other{{count} gün əvvəl}}'**
  String sharedDays(int count);

  /// Under a friend's recipe on a photo card.
  ///
  /// In az, this message translates to:
  /// **'@{handle} · {when}'**
  String friendCardLine(String handle, String when);

  /// The button that reports a friend's recipe or a profile.
  ///
  /// In az, this message translates to:
  /// **'Şikayət et'**
  String get report;

  /// Title of the report sheet.
  ///
  /// In az, this message translates to:
  /// **'Nə problemdir?'**
  String get reportTitle;

  /// A reason to report a recipe.
  ///
  /// In az, this message translates to:
  /// **'Yemək deyil'**
  String get reportNotFood;

  /// A reason to report something.
  ///
  /// In az, this message translates to:
  /// **'Təhqiredici və ya ədəbsiz'**
  String get reportOffensive;

  /// A reason to report something.
  ///
  /// In az, this message translates to:
  /// **'Spam və ya reklam'**
  String get reportSpam;

  /// A reason to report something.
  ///
  /// In az, this message translates to:
  /// **'Oğurlanmış şəkil'**
  String get reportStolenPhoto;

  /// Hint in the optional note of a report.
  ///
  /// In az, this message translates to:
  /// **'İstəsən, bir az izah et'**
  String get reportNoteHint;

  /// Toast after a report was sent.
  ///
  /// In az, this message translates to:
  /// **'Təşəkkürlər, baxacağıq.'**
  String get reportThanks;

  /// Under the thanks for reporting a recipe.
  ///
  /// In az, this message translates to:
  /// **'Bu resepti daha görməyəcəksən.'**
  String get reportThanksMore;

  /// Under the thanks for reporting a profile.
  ///
  /// In az, this message translates to:
  /// **'Onu həm də blokladıq.'**
  String get reportProfileThanksMore;

  /// Under Report in the menu of a profile.
  ///
  /// In az, this message translates to:
  /// **'Bizə yazırsan və onu bloklayırsan. Kimin şikayət etdiyini demirik.'**
  String get reportProfileText;

  /// On the card of the user's own recipe that others don't see.
  ///
  /// In az, this message translates to:
  /// **'Gizlədilib: uyğunsuz söz var'**
  String get hiddenWords;

  /// On the card of the user's own recipe that others don't see.
  ///
  /// In az, this message translates to:
  /// **'Gizlədilib: şikayətlərə baxırıq'**
  String get hiddenReports;

  /// On the card of the user's own recipe that others don't see.
  ///
  /// In az, this message translates to:
  /// **'Gizlədilib: qaydalara uyğun deyil'**
  String get hiddenRemoved;

  /// Tells an author why others don't see something.
  ///
  /// In az, this message translates to:
  /// **'Bunu başqaları görmür, çünki uyğunsuz söz var. Sözü dəyişsən, yenə görünəcək.'**
  String get hiddenWordsMore;

  /// Tells an author why others don't see something.
  ///
  /// In az, this message translates to:
  /// **'Bir neçə nəfər şikayət edib. Biz baxana qədər bunu başqaları görmür.'**
  String get hiddenReportsMore;

  /// Tells an author why others don't see something.
  ///
  /// In az, this message translates to:
  /// **'Baxdıq: bu, qaydalara uyğun deyil və başqalarına görünmür.'**
  String get hiddenRemovedMore;

  /// When the public name or bio has a blocked word.
  ///
  /// In az, this message translates to:
  /// **'Burada uyğunsuz söz var. Onu dəyiş.'**
  String get profileBadWords;

  /// Over the save button when the phone sees no food in the photo of a shared recipe.
  ///
  /// In az, this message translates to:
  /// **'Şəkildə yemək görünmür. Başqa şəkil seç və ya \"Yalnız mən\" seç.'**
  String get ownRecipeNoFood;

  /// Under how often others cooked somebody's recipes, on their profile.
  ///
  /// In az, this message translates to:
  /// **'Bişirilib'**
  String get authorCooked;

  /// Over the strip on a recipe that nobody has cooked yet.
  ///
  /// In az, this message translates to:
  /// **'Bunu bişirmisən?'**
  String get cookedTitle;

  /// How many people cooked a recipe.
  ///
  /// In az, this message translates to:
  /// **'{count, plural, other{{count} nəfər bişirib}}'**
  String cookedCount(int count);

  /// The first tile of the strip: adds the user's photo of the dish.
  ///
  /// In az, this message translates to:
  /// **'Mən də bişirdim'**
  String get cookedMe;

  /// The user's own photo of a cooked dish.
  ///
  /// In az, this message translates to:
  /// **'Sənin şəklin'**
  String get cookedPhotoMine;

  /// For screen readers: a photo in the strip.
  ///
  /// In az, this message translates to:
  /// **'@{handle} bişirib'**
  String cookedPhotoBy(String handle);

  /// On the page with all photos, when more people cooked it than the user sees.
  ///
  /// In az, this message translates to:
  /// **'Yalnız izlədiyin insanların şəkillərini görürsən.'**
  String get cookedOnlyFriends;

  /// Button and title: shows the user's photo under the recipe.
  ///
  /// In az, this message translates to:
  /// **'Nush-da paylaş'**
  String get cookedShare;

  /// The same button once it is done, and the title of the toast.
  ///
  /// In az, this message translates to:
  /// **'Nush-da paylaşıldı'**
  String get cookedShared;

  /// The toast after sharing.
  ///
  /// In az, this message translates to:
  /// **'Şəklin reseptin altında görünür.'**
  String get cookedSharedMore;

  /// Under the photo before it is shared.
  ///
  /// In az, this message translates to:
  /// **'Şəkli yalnız səni izləyənlər görür. Neçə nəfərin bişirdiyini hamı görür.'**
  String get cookedWhoSees;

  /// The share button while the photo is checked and sent.
  ///
  /// In az, this message translates to:
  /// **'Paylaşılır…'**
  String get cookedSending;

  /// When the phone sees no food in the photo.
  ///
  /// In az, this message translates to:
  /// **'Şəkildə yemək görünmür. Başqa şəkil seç.'**
  String get cookedNoFood;

  /// Asked before sharing a photo without an account or a @name.
  ///
  /// In az, this message translates to:
  /// **'Hesabın lazımdır'**
  String get cookedNeedAccountTitle;

  /// Under cookedNeedAccountTitle.
  ///
  /// In az, this message translates to:
  /// **'Şəklini paylaşmaq üçün hesabın və @adın olmalıdır.'**
  String get cookedNeedAccount;

  /// Closes the question about an account.
  ///
  /// In az, this message translates to:
  /// **'İndi yox'**
  String get cookedNotNow;

  /// In the menu of the user's own photo.
  ///
  /// In az, this message translates to:
  /// **'Şəkli sil'**
  String get cookedRemove;

  /// Under cookedRemove.
  ///
  /// In az, this message translates to:
  /// **'Şəkil reseptin altından silinir'**
  String get cookedRemoveMore;

  /// Under 'change the photo' in the menu of the user's own photo.
  ///
  /// In az, this message translates to:
  /// **'Köhnə şəklin yerinə yenisi görünür'**
  String get cookedChangeMore;

  /// The toast after reporting a photo.
  ///
  /// In az, this message translates to:
  /// **'Bu şəkli daha görməyəcəksən.'**
  String get cookedReportThanks;

  /// The row on Profile and the page of the user's family.
  ///
  /// In az, this message translates to:
  /// **'Ailə'**
  String get family;

  /// Next to Family on Profile.
  ///
  /// In az, this message translates to:
  /// **'Yalnız ailə görür'**
  String get familyDetail;

  /// The thin first line of the page's title, before the user has a family. The next line is familyBold.
  ///
  /// In az, this message translates to:
  /// **'Ailənin'**
  String get familyLight;

  /// The bold second line, after familyLight.
  ///
  /// In az, this message translates to:
  /// **'reseptləri'**
  String get familyBold;

  /// The thin first line of the title. The family's name is under it.
  ///
  /// In az, this message translates to:
  /// **'Ailəmiz'**
  String get familyOurs;

  /// What a family is for, on the page without one.
  ///
  /// In az, this message translates to:
  /// **'Nənənin dolması ailədə qalsın. Ailə qur və yaxınlarını dəvət et: \"Ailə\" seçdiyin reseptləri yalnız onlar görür.'**
  String get familyAbout;

  /// On the family page without an account.
  ///
  /// In az, this message translates to:
  /// **'Ailə üçün hesabın və @adın olmalıdır. Dəvət linki ilə gəlmisənsə, sonra linkə yenidən toxun.'**
  String get familyNeedAccount;

  /// The label of the field.
  ///
  /// In az, this message translates to:
  /// **'Ailənin adı'**
  String get familyName;

  /// The hint in the field for the family's name.
  ///
  /// In az, this message translates to:
  /// **'Məsələn, Nənəgil'**
  String get familyNameHint;

  /// Over the button when the name is empty.
  ///
  /// In az, this message translates to:
  /// **'Ailəyə ad ver.'**
  String get familyNameMissing;

  /// The button that starts a family.
  ///
  /// In az, this message translates to:
  /// **'Ailə qur'**
  String get familyCreate;

  /// The title over the field for an invite code.
  ///
  /// In az, this message translates to:
  /// **'Səni dəvət ediblər?'**
  String get familyCodeTitle;

  /// The label of the field.
  ///
  /// In az, this message translates to:
  /// **'Dəvət kodu'**
  String get familyCodeLabel;

  /// The hint in the field for the code.
  ///
  /// In az, this message translates to:
  /// **'10 hərf və rəqəm'**
  String get familyCodeHint;

  /// Under the field when the text can't be a code.
  ///
  /// In az, this message translates to:
  /// **'Kodda 10 hərf və rəqəm olmalıdır.'**
  String get familyCodeMissing;

  /// The button that joins a family.
  ///
  /// In az, this message translates to:
  /// **'Qoşul'**
  String get familyJoin;

  /// Asks before the user joins.
  ///
  /// In az, this message translates to:
  /// **'\"{name}\" ailəsinə qoşulursan?'**
  String familyJoinTitle(String name);

  /// Under familyJoinTitle.
  ///
  /// In az, this message translates to:
  /// **'Dəvət edən: @{handle}. {count, plural, other{İndi {count} nəfərdir.}} \"Ailə\" seçdiyin reseptləri onlar görəcək.'**
  String familyJoinText(String handle, int count);

  /// Closes the question without joining.
  ///
  /// In az, this message translates to:
  /// **'İndi yox'**
  String get familyNotNow;

  /// A toast's first sentence.
  ///
  /// In az, this message translates to:
  /// **'Bu kod işləmir.'**
  String get familyCodeFailed;

  /// The rest of the toast.
  ///
  /// In az, this message translates to:
  /// **'Səhvdir və ya vaxtı keçib. Ailəndən yenisini istə.'**
  String get familyCodeFailedMore;

  /// A toast's first sentence.
  ///
  /// In az, this message translates to:
  /// **'Bu ailədə yer yoxdur.'**
  String get familyFull;

  /// The rest of the toast.
  ///
  /// In az, this message translates to:
  /// **'Bir ailədə ən çoxu {count} nəfər ola bilər.'**
  String familyFullMore(int count);

  /// A toast's first sentence, after an invite link.
  ///
  /// In az, this message translates to:
  /// **'Artıq ailən var.'**
  String get familyAlready;

  /// The rest of the toast.
  ///
  /// In az, this message translates to:
  /// **'Başqasına qoşulmaq üçün əvvəl bu ailədən çıx.'**
  String get familyAlreadyMore;

  /// The owner's button that shares the invite code.
  ///
  /// In az, this message translates to:
  /// **'Ailəni dəvət et'**
  String get familyInvite;

  /// Under the invite button.
  ///
  /// In az, this message translates to:
  /// **'Kod 7 gün işləyir. Onu yalnız yaxınlarına göndər.'**
  String get familyInviteNote;

  /// The message the owner sends to their family.
  ///
  /// In az, this message translates to:
  /// **'Nush-da \"{name}\" ailəsinə qoşul, reseptlərimiz bir yerdə olsun. Tətbiqdə Profil, sonra Ailə bölməsini aç və bu kodu yaz: {code}'**
  String familyInviteText(String name, String code);

  /// Under the name of who started the family.
  ///
  /// In az, this message translates to:
  /// **'Qurucu'**
  String get familyOwner;

  /// The user themselves among the members.
  ///
  /// In az, this message translates to:
  /// **'Sən'**
  String get familyMe;

  /// In place of the family's recipes.
  ///
  /// In az, this message translates to:
  /// **'Hələ resept yoxdur. Öz reseptini açıb \"Kim görür\" bölməsində \"Ailə\" seç.'**
  String get familyNoRecipes;

  /// The button that leaves.
  ///
  /// In az, this message translates to:
  /// **'Ailədən çıx'**
  String get familyLeave;

  /// Asks before leaving.
  ///
  /// In az, this message translates to:
  /// **'Ailədən çıxırsan?'**
  String get familyLeaveTitle;

  /// Under familyLeaveTitle.
  ///
  /// In az, this message translates to:
  /// **'Ailənin reseptlərini daha görməyəcəksən. Ailəyə açdığın reseptləri də yalnız sən görəcəksən.'**
  String get familyLeaveText;

  /// The owner's choice for a member.
  ///
  /// In az, this message translates to:
  /// **'Ailədən çıxar'**
  String get familyRemove;

  /// Under familyRemove.
  ///
  /// In az, this message translates to:
  /// **'Ailənin reseptlərini daha görməyəcək. Köhnə dəvət kodu da işləməyəcək.'**
  String get familyRemoveText;

  /// The owner's other choice for a member.
  ///
  /// In az, this message translates to:
  /// **'Profilə bax'**
  String get familySeeProfile;

  /// Under familySeeProfile.
  ///
  /// In az, this message translates to:
  /// **'Adı, sözləri və paylaşdıqları'**
  String get familySeeProfileText;

  /// The user's family sees the recipe.
  ///
  /// In az, this message translates to:
  /// **'Ailə'**
  String get ownRecipeFamily;

  /// Under the choice Family.
  ///
  /// In az, this message translates to:
  /// **'Yalnız ailənin üzvləri görür.'**
  String get ownRecipeFamilyNote;

  /// The card on Discover with the dish of the week.
  ///
  /// In az, this message translates to:
  /// **'Bu həftə: {dish}'**
  String dishOfWeek(String dish);

  /// Under the dish of the week while nobody cooked it.
  ///
  /// In az, this message translates to:
  /// **'İlk sən bişir'**
  String get dishOfWeekFirst;

  /// A badge on a profile.
  ///
  /// In az, this message translates to:
  /// **'İlk bişirmə'**
  String get badgeFirstCook;

  /// A badge: cooked ten dishes.
  ///
  /// In az, this message translates to:
  /// **'10 bişirmə'**
  String get badgeTenCooks;

  /// A badge: shared a recipe.
  ///
  /// In az, this message translates to:
  /// **'İlk resept'**
  String get badgeFirstRecipe;

  /// A badge: others cooked this person's recipes ten times.
  ///
  /// In az, this message translates to:
  /// **'10 dəfə bişirilib'**
  String get badgePopular;

  /// First line of an invitation page, above the friend's @name, while nobody is signed in.
  ///
  /// In az, this message translates to:
  /// **'İzlə:'**
  String get authorFollowThem;

  /// Row on the Friends page that shares the user's personal invitation link.
  ///
  /// In az, this message translates to:
  /// **'Dostunu dəvət et'**
  String get inviteFriend;

  /// Small text on the row that invites a friend.
  ///
  /// In az, this message translates to:
  /// **'Linkini göndər'**
  String get inviteFriendDetail;

  /// The message that goes with the invitation link.
  ///
  /// In az, this message translates to:
  /// **'Nush-da məni izlə, reseptlərimi gör: {link}'**
  String inviteText(String link);

  /// Button on the share page of a recipe: opens the share sheet with the link to its web page.
  ///
  /// In az, this message translates to:
  /// **'Linki göndər'**
  String get linkShare;

  /// The message with a link to a recipe's web page.
  ///
  /// In az, this message translates to:
  /// **'{dish}: {link}'**
  String linkShareText(String dish, String link);

  /// Toast after a recipe card went to Instagram.
  ///
  /// In az, this message translates to:
  /// **'Link kopyalandı'**
  String get linkCopiedTitle;

  /// Second sentence of the toast after a recipe card went to Instagram.
  ///
  /// In az, this message translates to:
  /// **'Instagram-da Link stikerinə yapışdır.'**
  String get linkCopiedText;

  /// Toast when the share sheet or the browser can't open.
  ///
  /// In az, this message translates to:
  /// **'Link açılmadı'**
  String get linkFailedTitle;

  /// Small link at the bottom of Profile to the privacy policy.
  ///
  /// In az, this message translates to:
  /// **'Məxfilik'**
  String get privacyPolicy;

  /// Small link at the bottom of Profile to the terms of use.
  ///
  /// In az, this message translates to:
  /// **'Qaydalar'**
  String get termsOfUse;

  /// In the menu of a recipe: make an own version of it.
  ///
  /// In az, this message translates to:
  /// **'Remiks et'**
  String get remix;

  /// Under remix.
  ///
  /// In az, this message translates to:
  /// **'Resepti istədiyin kimi dəyiş və özünə saxla'**
  String get remixText;

  /// The light first line over the form of a new remix.
  ///
  /// In az, this message translates to:
  /// **'Sənin'**
  String get remixNewLight;

  /// The bold second line, after remixNewLight.
  ///
  /// In az, this message translates to:
  /// **'remiksin'**
  String get remixNewBold;

  /// Whose recipe a remix was made from.
  ///
  /// In az, this message translates to:
  /// **'Remiks: @{handle}'**
  String remixOfPerson(String handle);

  /// Under the title of a remix of one of the app's recipes.
  ///
  /// In az, this message translates to:
  /// **'Nush reseptinin remiksi'**
  String get remixOfNush;

  /// Under the title of a remix whose author can't be named any more.
  ///
  /// In az, this message translates to:
  /// **'Başqa reseptin remiksi'**
  String get remixOfOther;

  /// A toast's first sentence.
  ///
  /// In az, this message translates to:
  /// **'Remiks saxlandı.'**
  String get remixSaved;

  /// A toast's second sentence, after remixSaved.
  ///
  /// In az, this message translates to:
  /// **'Reseptlərim bölməsində tapa bilərsən.'**
  String get remixSavedMore;

  /// Under shareRecipe in the menu of a recipe.
  ///
  /// In az, this message translates to:
  /// **'Story və ya mesaj üçün hazır kart'**
  String get shareRecipeText;

  /// Under report in the menu of a friend's recipe.
  ///
  /// In az, this message translates to:
  /// **'Bizə yazırsan və resepti daha görmürsən. Kimin şikayət etdiyini demirik.'**
  String get reportRecipeText;

  /// At home (pantry): To buy
  ///
  /// In az, this message translates to:
  /// **'Alınacaqlar'**
  String get pantryTabToBuy;

  /// At home (pantry): At home
  ///
  /// In az, this message translates to:
  /// **'Evdə'**
  String get pantryTabHome;

  /// At home (pantry): Fridge
  ///
  /// In az, this message translates to:
  /// **'Soyuducu'**
  String get placeFridge;

  /// At home (pantry): Freezer
  ///
  /// In az, this message translates to:
  /// **'Dondurucu'**
  String get placeFreezer;

  /// At home (pantry): Shelf
  ///
  /// In az, this message translates to:
  /// **'Rəf'**
  String get placeShelf;

  /// At home (pantry): Have
  ///
  /// In az, this message translates to:
  /// **'Var'**
  String get levelHave;

  /// At home (pantry): Low
  ///
  /// In az, this message translates to:
  /// **'Az qalıb'**
  String get levelLow;

  /// At home (pantry): Used up
  ///
  /// In az, this message translates to:
  /// **'Bitdi'**
  String get levelOut;

  /// At home (pantry): Use soon
  ///
  /// In az, this message translates to:
  /// **'Tez işlət'**
  String get pantryUseSoon;

  /// At home (pantry): What to cook?
  ///
  /// In az, this message translates to:
  /// **'Nə bişirim?'**
  String get pantryWhatCook;

  /// At home (pantry): Add
  ///
  /// In az, this message translates to:
  /// **'Əlavə et'**
  String get pantryAdd;

  /// At home (pantry): What is at home?
  ///
  /// In az, this message translates to:
  /// **'Evdə nə var?'**
  String get pantryAddTitle;

  /// At home (pantry): Often at home
  ///
  /// In az, this message translates to:
  /// **'Tez-tez evdə olanlar'**
  String get pantryCommon;

  /// At home (pantry): {count, plural, one{Add {count} item} other{Add {count} items}}
  ///
  /// In az, this message translates to:
  /// **'{count} məhsul əlavə et'**
  String pantryAddCount(int count);

  /// At home (pantry): Nothing here yet. Add what you have, so recipes know about it.
  ///
  /// In az, this message translates to:
  /// **'Hələ heç nə yoxdur. Evdə olanları əlavə et: reseptlər onları bilsin.'**
  String get pantryEmpty;

  /// At home (pantry): {days, plural, =0{today} =1{yesterday} other{{days} days ago}}
  ///
  /// In az, this message translates to:
  /// **'{days, plural, =0{bu gün} =1{dünən} other{{days} gün əvvəl}}'**
  String pantryDaysAgo(int days);

  /// At home (pantry): {days, plural, one{{days} day} other{{days} days}} · use soon
  ///
  /// In az, this message translates to:
  /// **'{days} gündür · tez işlət'**
  String pantrySoonDays(int days);

  /// At home (pantry): Where is it kept?
  ///
  /// In az, this message translates to:
  /// **'Harada saxlanır?'**
  String get pantryWhere;

  /// At home (pantry): Not at home
  ///
  /// In az, this message translates to:
  /// **'Evdə yoxdur'**
  String get pantryRemove;

  /// At home (pantry): Did anything run out?
  ///
  /// In az, this message translates to:
  /// **'Nəsə qurtardı?'**
  String get usedUpTitle;

  /// At home (pantry): One tap: running low. Two: used up.
  ///
  /// In az, this message translates to:
  /// **'Bir toxunuş: az qalıb. İki toxunuş: bitdi.'**
  String get usedUpHint;

  /// At home (pantry): Add to basket
  ///
  /// In az, this message translates to:
  /// **'Səbətə əlavə et'**
  String get usedUpToBasket;

  /// At home (pantry): What is low or used up
  ///
  /// In az, this message translates to:
  /// **'Az qalan və bitənlər'**
  String get usedUpToBasketDetail;

  /// At home (pantry): Another photo
  ///
  /// In az, this message translates to:
  /// **'Daha bir şəkil'**
  String get fridgeAnotherPhoto;

  /// At home (pantry): Add by hand
  ///
  /// In az, this message translates to:
  /// **'Əllə əlavə et'**
  String get fridgeAddByHand;

  /// At home (pantry): Not sure about these. Tap what you have.
  ///
  /// In az, this message translates to:
  /// **'Bunlara əmin deyiləm. Evdə varsa, toxun.'**
  String get fridgeUnsure;

  /// At home (pantry): Nothing new
  ///
  /// In az, this message translates to:
  /// **'Yeni heç nə tapılmadı'**
  String get fridgeNothingMoreTitle;

  /// At home (pantry): Your list is still here
  ///
  /// In az, this message translates to:
  /// **'Əvvəlki siyahı qalır'**
  String get fridgeNothingMoreText;

  /// Profile row and page title
  ///
  /// In az, this message translates to:
  /// **'Qida seçimlərim'**
  String get allergyTitle;

  /// Profile row detail
  ///
  /// In az, this message translates to:
  /// **'Seçilməyib'**
  String get allergyNone;

  /// Top of the page
  ///
  /// In az, this message translates to:
  /// **'Seçdiyin ərzaq olan reseptlər təklif edilmir. Hesablama reseptin ərzaq siyahısına görədir. Hazır məhsulun etiketini həmişə yoxla.'**
  String get allergyIntro;

  /// Switch
  ///
  /// In az, this message translates to:
  /// **'Şübhəli reseptləri gizlət'**
  String get allergyHideUncertain;

  /// Under the switch
  ///
  /// In az, this message translates to:
  /// **'Allergen bəzi markalarda olan məhsullar və istifadəçilərin yazdığı reseptlər'**
  String get allergyHideUncertainMore;

  /// Section title
  ///
  /// In az, this message translates to:
  /// **'Allergenlər'**
  String get allergyAllergens;

  /// Section title
  ///
  /// In az, this message translates to:
  /// **'İstəmədiyim ərzaqlar'**
  String get allergyOthers;

  /// Button
  ///
  /// In az, this message translates to:
  /// **'Ərzaq əlavə et'**
  String get allergyAdd;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Qlüten'**
  String get allergyGluten;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Süd məhsulları'**
  String get allergyMilk;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Yumurta'**
  String get allergyEggs;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Balıq'**
  String get allergyFish;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Xərçəngkimilər'**
  String get allergyCrustaceans;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Molyusklar'**
  String get allergyMolluscs;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Yerfıstığı'**
  String get allergyPeanuts;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Qoz-fındıq'**
  String get allergyTreeNuts;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Soya'**
  String get allergySoy;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Küncüt'**
  String get allergySesame;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Kərəviz'**
  String get allergyCelery;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Xardal'**
  String get allergyMustard;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Sulfitlər'**
  String get allergySulphites;

  /// Allergen
  ///
  /// In az, this message translates to:
  /// **'Lüpin'**
  String get allergyLupin;

  /// Warning on a recipe
  ///
  /// In az, this message translates to:
  /// **'Tərkibində var: {names}'**
  String allergyContains(String names);

  /// Warning on a recipe
  ///
  /// In az, this message translates to:
  /// **'Etiketi yoxla, ola bilər: {names}'**
  String allergyMay(String names);

  /// Warning on a recipe
  ///
  /// In az, this message translates to:
  /// **'Allergen məlumatı tam deyil'**
  String get allergyUnknown;

  /// Warning on a user or AI recipe
  ///
  /// In az, this message translates to:
  /// **'Mətni özün yoxla: bu resept yoxlanmayıb'**
  String get allergyUnchecked;

  /// On a recipe card
  ///
  /// In az, this message translates to:
  /// **'Bunsuz hazırla: {name}'**
  String allergyCookWithout(String name);

  /// On Recipe detail, under the warning
  ///
  /// In az, this message translates to:
  /// **'Bunsuz hazırlasan olar: {name}. Qalan ərzaqların etiketini yoxla və təmiz qabda hazırla.'**
  String allergyCookWithoutMore(String name);

  /// No description provided for @draftTotalGrams.
  ///
  /// In az, this message translates to:
  /// **'≈{grams} q'**
  String draftTotalGrams(int grams);

  /// No description provided for @ownMealSimilarTo.
  ///
  /// In az, this message translates to:
  /// **'{name} ilə oxşar'**
  String ownMealSimilarTo(String name);

  /// No description provided for @ownMealSwapIngredient.
  ///
  /// In az, this message translates to:
  /// **'{name}: əvəz et'**
  String ownMealSwapIngredient(String name);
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
