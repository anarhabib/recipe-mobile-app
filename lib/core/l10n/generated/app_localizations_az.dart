// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Nush';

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
  String get logoWordmark => 'nush';

  @override
  String get languageSwitchLabel => 'Dil';

  @override
  String get welcomeSkip => 'Keç';

  @override
  String get welcomeRecipesLight => 'Hər istəyə';

  @override
  String get welcomeRecipesBold => 'bir resept.';

  @override
  String get welcomeRecipesFind =>
      'Dünya mətbəxlərindən reseptləri sürüşdürərək seç.';

  @override
  String get welcomeRecipesCook =>
      'Addım-addım bişir, taymer vaxtı özü saysın.';

  @override
  String get welcomeRecipesOwn => 'Öz reseptini yaz, dostlarınla paylaş.';

  @override
  String get welcomeDiaryLight => 'Nə yediyini';

  @override
  String get welcomeDiaryBold => 'rəqəmlə gör.';

  @override
  String get welcomeDiaryNutrition =>
      'Hər porsiyanın kalorisi, zülalı, yağı və karbohidratı.';

  @override
  String get welcomeDiaryLog => 'Yediyini bir toxunuşla gündəliyə yaz.';

  @override
  String get welcomeDiaryPlan => 'Həftənin yeməklərini əvvəlcədən planla.';

  @override
  String get welcomeBasketLight => 'Nə lazımdırsa,';

  @override
  String get welcomeBasketBold => 'səbətdədir.';

  @override
  String get welcomeBasketList => 'Çatmayan məhsullar bir siyahıya yığılır.';

  @override
  String get welcomeBasketPantry =>
      'Evdə olanları seç, onlarla nə bişəcəyini gör.';

  @override
  String get welcomeBasketShare => 'Siyahını WhatsApp-da evdəkilərə göndər.';

  @override
  String get welcomePlusLight => 'Daha çoxu';

  @override
  String get welcomePlusBold => 'Nush Plus-da.';

  @override
  String get welcomePlusWeekMenu =>
      'Hədəfinə uyğun həftəlik menyu özü qurulsun.';

  @override
  String get welcomePlusPlate => 'Boşqabın şəklini çək, kalorisini gör.';

  @override
  String get welcomePlusFridge =>
      'Soyuducunun şəklini çək, AI yemək fikri versin.';

  @override
  String get welcomeNext => 'Növbəti';

  @override
  String get welcomeStart => 'Başla';

  @override
  String welcomePage(int page, int count) {
    return 'Səhifə $page / $count';
  }

  @override
  String get discoverGreeting => 'Salam!';

  @override
  String get discoverGreetingTo => 'Salam,';

  @override
  String get discoverHeadlineLight => 'Hər istəyə';

  @override
  String get discoverHeadlineBold => 'dadlı reseptlər';

  @override
  String get discoverCategories => 'Nə istəyirsən?';

  @override
  String get categoryPantry => 'Evdəkilərdən';

  @override
  String get categoryBowl => 'Kasalar';

  @override
  String get categoryFit => 'Fit';

  @override
  String get categoryBreakfast => 'Səhər';

  @override
  String get categoryHearty => 'Doyumlu';

  @override
  String get categoryFastFood => 'Fast food';

  @override
  String get categorySweets => 'Şirniyyat';

  @override
  String get categoryKitchens => 'Mətbəxlər';

  @override
  String get discoverWorldKitchens => 'Dünya mətbəxləri';

  @override
  String discoverCardKitchen(String kitchen) {
    return '$kitchen mətbəxi';
  }

  @override
  String discoverCardMeta(int kcal, int minutes, int protein) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);
    final intl.NumberFormat proteinNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String proteinString = proteinNumberFormat.format(protein);

    return '$kcalString kkal · $minutesString dəq · $proteinString q zülal';
  }

  @override
  String get discoverNoRecipes => 'Burada hələ resept yoxdur.';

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
  String get discoverLoading => 'Reseptlər yüklənir';

  @override
  String get discoverLoadError => 'Reseptləri yükləmək alınmadı.';

  @override
  String get openingOffline => 'İnternet yoxdur və ya çox zəifdir.';

  @override
  String get discoverOffline => 'Reseptləri yükləmək üçün internet lazımdır.';

  @override
  String get retry => 'Yenidən cəhd et';

  @override
  String get back => 'Geri';

  @override
  String recipeMeta(String kitchen, int minutes, String difficulty) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$kitchen · $minutesString dəq · $difficulty';
  }

  @override
  String get difficultyEasy => 'Asan';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Çətin';

  @override
  String recipeServingsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'porsiya',
    );
    return '$_temp0';
  }

  @override
  String get recipeServingsLess => 'Porsiyanı azalt';

  @override
  String get recipeServingsMore => 'Porsiyanı artır';

  @override
  String get kcalUnit => 'kkal';

  @override
  String get macroFat => 'Yağ';

  @override
  String get recipeIngredients => 'İnqrediyentlər';

  @override
  String get recipeIngredientsHint => 'Evdə olanlara toxun';

  @override
  String amountGrams(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString q';
  }

  @override
  String amountPieces(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString ədəd';
  }

  @override
  String amountSheets(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString vərəq';
  }

  @override
  String amountTablespoons(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString xörək qaşığı';
  }

  @override
  String amountCloves(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString diş';
  }

  @override
  String amountFractionPieces(String kind, String amount) {
    return '$amount ədəd';
  }

  @override
  String amountFractionSheets(String kind, String amount) {
    return '$amount vərəq';
  }

  @override
  String amountFractionTablespoons(String amount) {
    return '$amount xörək qaşığı';
  }

  @override
  String amountFractionCloves(String kind, String amount) {
    return '$amount diş';
  }

  @override
  String amountTeaspoons(String amount) {
    return '$amount çay qaşığı';
  }

  @override
  String get amountPinch => 'bir çimdik';

  @override
  String get recipeHowToMake => 'Necə bişirilir';

  @override
  String recipeAddMissing(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString məhsulu səbətə at';
  }

  @override
  String get recipeAllAtHome => 'Hamısı evdə var';

  @override
  String get recipeInBasket => 'Səbətdədir · Bax';

  @override
  String get recipeLogMeal => 'Gündəliyə yaz · 1 porsiya';

  @override
  String get recipeInDiary => 'Gündəlikdədir · Bax';

  @override
  String get recipeLoading => 'Resept yüklənir';

  @override
  String get recipeLoadError => 'Resepti yükləmək alınmadı.';

  @override
  String recipeSourceBoth(String name) {
    return 'Resept və şəkil: $name';
  }

  @override
  String recipeSourceRecipe(String name) {
    return 'Resept: $name';
  }

  @override
  String recipeSourcePhoto(String name) {
    return 'Şəkil: $name';
  }

  @override
  String get feedbackButton => 'Rəy bildir';

  @override
  String get feedbackTitle => 'Bu resept haqqında rəyin';

  @override
  String get feedbackLiked => 'Bəyəndim';

  @override
  String get feedbackWrongAmount => 'Miqdar səhvdir';

  @override
  String get feedbackUnclearStep => 'Addım aydın deyil';

  @override
  String get feedbackTextMistake => 'Mətndə səhv var';

  @override
  String get feedbackWrongPhoto => 'Şəkil uyğun deyil';

  @override
  String get feedbackOther => 'Başqa fikir';

  @override
  String get feedbackNote => 'Qeyd (istəyə bağlı)';

  @override
  String get feedbackNoteHint => 'Məsələn: 2-ci addımda duz yazılmayıb';

  @override
  String get feedbackSend => 'Göndər';

  @override
  String get feedbackThanks => 'Təşəkkür edirik!';

  @override
  String get feedbackThanksMore => 'Rəyin bizə çatdı.';

  @override
  String get feedbackFailed => 'Rəy göndərilmədi';

  @override
  String get feedbackFailedMore => 'İnterneti yoxla və yenidən cəhd et.';

  @override
  String get recipeNotFound => 'Bu resept tapılmadı.';

  @override
  String get cookOffline =>
      'Bu reseptin addımlarını yükləmək üçün internet lazımdır.';

  @override
  String get cookClose => 'Bişirməni bağla';

  @override
  String cookStepOf(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Addım $stepString / $totalString';
  }

  @override
  String cookStepCount(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$stepString / $totalString';
  }

  @override
  String cookMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$minutesString dəq';
  }

  @override
  String cookStepTag(int step, String tag) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);

    return 'Addım $stepString · $tag';
  }

  @override
  String get cookTimerReady => 'Taymer';

  @override
  String get cookTimerRunning => 'Bişir';

  @override
  String get cookTimerDone => 'Vaxt bitdi';

  @override
  String get cookTimerStart => 'Başla';

  @override
  String get cookTimerPause => 'Fasilə';

  @override
  String get cookTimerResume => 'Davam';

  @override
  String get cookTimerRestart => 'Yenidən';

  @override
  String get cookNoticeTimerChannel => 'Bişirmə taymeri';

  @override
  String get cookNoticeAlarmChannel => 'Taymer siqnalı';

  @override
  String cookNoticeDone(String step) {
    return 'Vaxt bitdi: $step';
  }

  @override
  String get cookExactTitle => 'Taymer vaxtında çalsın?';

  @override
  String get cookExactText =>
      'Telefon kilidli olanda siqnal gecikə bilər. Növbəti səhifədə Nush üçün icazəni yandır.';

  @override
  String get cookExactAllow => 'İcazə ver';

  @override
  String get cookExactLater => 'İndi yox';

  @override
  String get cookPrevious => 'Əvvəlki addım';

  @override
  String get cookNext => 'Növbəti addım';

  @override
  String get cookDone => 'Hazırdır · gündəliyə yaz';

  @override
  String get diaryTitle => 'Boşqabın';

  @override
  String get diaryAdd => 'Əlavə et';

  @override
  String get diaryWeek => 'Həftənin günləri';

  @override
  String get diaryEaten => 'kkal yeyildi';

  @override
  String diaryKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kkal';
  }

  @override
  String get diaryEnergy => 'Enerji';

  @override
  String get diaryFiber => 'Lif';

  @override
  String diaryOfGoal(int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '/ $goalString';
  }

  @override
  String diaryGoalLabel(String name, String amount, int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '$name: $amount, gündəlik hədəf $goalString';
  }

  @override
  String get diaryMeals => 'Yeməklər';

  @override
  String diaryMealCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString qeyd';
  }

  @override
  String get diaryNoMeals => 'Hələ yemək yazılmayıb.';

  @override
  String diaryRemoveMeal(String dish) {
    return '$dish: gündəlikdən sil';
  }

  @override
  String get mealBreakfast => 'Səhər yeməyi';

  @override
  String get mealLunch => 'Nahar';

  @override
  String get mealDinner => 'Şam yeməyi';

  @override
  String get mealSnack => 'Qəlyanaltı';

  @override
  String get diaryLoading => 'Gündəlik yüklənir';

  @override
  String get diaryLoadError => 'Gündəliyi yükləmək alınmadı.';

  @override
  String basketSummary(int count, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'məhsul alınacaq',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: ' · $recipes resept',
      zero: '',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get basketClear => 'Səbəti təmizlə';

  @override
  String get basketClearTitle => 'Səbət təmizlənsin?';

  @override
  String get basketClearText =>
      'Siyahıdakı bütün məhsullar silinəcək, özün yazdıqların da. Evdə olanlar qalacaq.';

  @override
  String get basketToBuy => 'Alınacaqlar';

  @override
  String get basketBoughtHint => 'Aldıqlarına toxun';

  @override
  String get basketEstimates =>
      '≈ işarəli miqdarlar təxminidir. Marketdə qablaşdırma fərqli ola bilər.';

  @override
  String basketKeepAtHome(int count) {
    return 'İndi evdədir · $count';
  }

  @override
  String basketNeeded(String amount) {
    return '$amount lazımdır';
  }

  @override
  String buyPacks(int count, String size) {
    return '$count paket · $size';
  }

  @override
  String buyJars(int count, String size) {
    return '$count banka · $size';
  }

  @override
  String buyBottles(int count, String size) {
    return '$count şüşə · $size';
  }

  @override
  String get buyBunches => 'Dəstə ilə';

  @override
  String amountKilograms(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString kq';
  }

  @override
  String amountMillilitres(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString ml';
  }

  @override
  String amountLitres(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString l';
  }

  @override
  String get basketEmpty => 'Səbətin hələ boşdur.';

  @override
  String get basketFindRecipe => 'Resept seç';

  @override
  String get basketLoading => 'Səbət yüklənir';

  @override
  String get basketLoadError => 'Səbəti yükləmək alınmadı.';

  @override
  String basketWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsul',
    );
    return 'Səbət, $_temp0';
  }

  @override
  String get profileCredits => 'Foto müəllifləri';

  @override
  String get creditsIntro =>
      'Yemək fotoları Wikimedia Commons saytındandır. Hamısı tətbiq üçün kiçildilib.';

  @override
  String creditsAuthor(String author) {
    return 'Müəllif: $author';
  }

  @override
  String get creditsOriginal => 'Orijinal';

  @override
  String creditsOriginalLabel(String photo) {
    return '$photo: orijinal foto';
  }

  @override
  String creditsLicenseLabel(String photo, String license) {
    return '$photo: $license lisenziyası';
  }

  @override
  String get creditsLoading => 'Foto müəllifləri yüklənir';

  @override
  String get creditsLoadError => 'Foto müəlliflərini yükləmək alınmadı.';

  @override
  String get linkOpenError => 'Link açılmadı.';

  @override
  String get linkOpenErrorMore => 'Telefonda brauzer olduğunu yoxla.';

  @override
  String get sectionsTitle => 'Nə bişirək?';

  @override
  String get sectionsForYou => 'Sənin üçün';

  @override
  String get sectionsTypes => 'Növ';

  @override
  String get sectionsKitchens => 'Mətbəx';

  @override
  String get sectionsAllKitchens => 'Hamısı';

  @override
  String get sectionsAllKitchensTitle => 'Bütün mətbəxlər';

  @override
  String get kitchensOnly => 'Yalnız bunlar';

  @override
  String get kitchensWithout => 'Bunlar olmasın';

  @override
  String get kitchensNoneHint => 'Heç nə seçməsən, bütün mətbəxlər göstərilir.';

  @override
  String get seeAll => 'Hamısına bax';

  @override
  String get discoverMore => 'Bu bölmədən';

  @override
  String get swipeSave => 'Sevimli';

  @override
  String get swipeSkip => 'Keç';

  @override
  String get nextRecipe => 'Növbəti resept';

  @override
  String get favoriteButton => 'Sevimlilərdə';

  @override
  String get favorites => 'Sevimlilər';

  @override
  String favoritesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resept',
      zero: 'Hələ boşdur',
    );
    return '$_temp0';
  }

  @override
  String get favoritesEmpty =>
      'Hələ sevimli resept yoxdur. Kəşf bölməsində kartı sağa sürüşdür.';

  @override
  String get pantry => 'Evdə olanlar';

  @override
  String pantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsul',
      zero: 'Hələ boşdur',
    );
    return '$_temp0';
  }

  @override
  String get pantryIntro =>
      'Evdə olanlar reseptlərdə hazır işarələnir və səbətə düşmür.';

  @override
  String get pantrySearch => 'Məhsul axtar';

  @override
  String get pantrySearchClear => 'Axtarışı təmizlə';

  @override
  String get pantryNotFound => 'Belə məhsul tapılmadı.';

  @override
  String get pantryLoading => 'Məhsullar yüklənir';

  @override
  String get pantryLoadError => 'Məhsulları yükləmək alınmadı.';

  @override
  String pantryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsul çatmır',
      zero: 'Hamısı evdədir',
    );
    return '$_temp0';
  }

  @override
  String get pantryNotPicked =>
      'Evdə olanları seç, nə bişirə biləcəyini göstərək.';

  @override
  String get pantryNoMatch =>
      'Evdəkilərə yaxın resept tapılmadı. Siyahıya başqa məhsullar da əlavə et.';

  @override
  String get pantryNoneReady =>
      'Evdəkilərlə tam bişən resept hələ yoxdur. 1–2 məhsulu çatmayanlar “Hamısına bax” səhifəsindədir.';

  @override
  String get pantryNothingReady => 'Evdəkilərlə tam bişən resept hələ yoxdur.';

  @override
  String get pantryAlmostReady => '1–2 məhsul çatmır';

  @override
  String pantryNoBasics(String names) {
    return '$names yoxdur';
  }

  @override
  String get pantryChoose => 'Evdə olanları seç';

  @override
  String recipeKeepAtHome(int count) {
    return 'Yadda saxla · $count';
  }

  @override
  String recipeKeepAtHomeLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsulu evdə olanlara əlavə et',
    );
    return '$_temp0';
  }

  @override
  String get recipeKeptAtHome => 'Yadda saxlanıldı.';

  @override
  String get recipeKeptAtHomeMore =>
      'Digər reseptlərdə də hazır işarələnəcək. Siyahı Profildədir.';

  @override
  String get shareList => 'Siyahını paylaş';

  @override
  String get shareListWhatsApp => 'WhatsApp-da paylaş';

  @override
  String get shareListEstimates => '≈ təxmini miqdar';

  @override
  String get shareListError => 'Siyahını paylaşmaq alınmadı.';

  @override
  String get shareListErrorMore => 'Bir az sonra yenidən cəhd et.';

  @override
  String get ownItemHint => 'Məsələn: 2 çörək';

  @override
  String amountPacks(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString paket';
  }

  @override
  String get ownItemAdd => 'Siyahıya əlavə et';

  @override
  String ownItemRemove(String item) {
    return '$item: siyahıdan sil';
  }

  @override
  String searchResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString resept';
  }

  @override
  String get searchNothingFound => 'Uyğun resept tapılmadı.';

  @override
  String get searchClearFilters => 'Filtrləri sil';

  @override
  String get searchFilterCategory => 'Kateqoriya';

  @override
  String get searchFilterKitchen => 'Mətbəx';

  @override
  String get searchFilterCalories => 'Kalori';

  @override
  String get searchFilterDiet => 'Pəhriz';

  @override
  String searchMaxCalories(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kkal-a qədər';
  }

  @override
  String get dietHalal => 'Halal';

  @override
  String get dietVegetarian => 'Vegetarian';

  @override
  String get dietGlutenFree => 'Qlütensiz';

  @override
  String get account => 'Hesab';

  @override
  String get accountLogIn => 'Daxil ol';

  @override
  String get accountPickName => 'Ad seç';

  @override
  String get signInIntro =>
      'Hesabla sevimlilər, səbət, gündəlik və evdəki ərzaqlar bütün telefonlarında olur. Nush hesabsız da işləyir.';

  @override
  String get signInGoogle => 'Google ilə davam et';

  @override
  String get signInApple => 'Apple ilə davam et';

  @override
  String get signInOr => 'və ya e-poçtla';

  @override
  String get signUpTitle => 'Qeydiyyat';

  @override
  String get signUpButton => 'Hesab yarat';

  @override
  String get signInToSignUp => 'Hesabın yoxdur? Qeydiyyatdan keç';

  @override
  String get signInToLogIn => 'Hesabın var? Daxil ol';

  @override
  String get signInForgot => 'Şifrəni unutmusan?';

  @override
  String get forgotTitle => 'Şifrəni yenilə';

  @override
  String get forgotIntro => 'E-poçtunu yaz, yeni şifrə üçün link göndərək.';

  @override
  String get forgotButton => 'Link göndər';

  @override
  String get fieldEmail => 'E-poçt';

  @override
  String get fieldPassword => 'Şifrə';

  @override
  String get fieldNewPassword => 'Şifrə, ən azı 8 simvol';

  @override
  String get passwordShow => 'Şifrəni göstər';

  @override
  String get passwordHide => 'Şifrəni gizlət';

  @override
  String get emailSentTitle => 'Poçtunu yoxla';

  @override
  String emailSentText(String email) {
    return '$email ünvanına link göndərdik. Onu bu telefonda aç.';
  }

  @override
  String get handleTitle => 'Adını seç';

  @override
  String get handleIntro =>
      'Bu ad yalnız sənin olacaq: 3–20 kiçik latın hərfi, rəqəm və ya _. Hərflə başlasın.';

  @override
  String get handleHint => 'adın';

  @override
  String get handleSave => 'Yadda saxla';

  @override
  String get handleSavedMore => 'Hesabın hazırdır.';

  @override
  String get newPasswordTitle => 'Yeni şifrə';

  @override
  String get accountLogOut => 'Hesabdan çıx';

  @override
  String get accountDelete => 'Hesabı sil';

  @override
  String get accountDeleteTitle => 'Hesab silinsin?';

  @override
  String get accountDeleteText =>
      'Hesabın və orada saxlanan hər şey həmişəlik silinəcək. Bu telefondakı sevimlilər, səbət, gündəlik və evdəki ərzaqlar qalacaq.';

  @override
  String get accountDeleted => 'Hesab silindi.';

  @override
  String get accountDeletedMore => 'Nush hesabsız da işləyir.';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get accountError => 'Alınmadı.';

  @override
  String get problemBadEmail => 'E-poçt ünvanını yoxla.';

  @override
  String get problemShortPassword => 'Şifrə ən azı 8 simvol olmalıdır.';

  @override
  String get problemWrongLogin => 'E-poçt və ya şifrə səhvdir.';

  @override
  String get problemNotConfirmed => 'Əvvəlcə poçtuna göndərdiyimiz linki aç.';

  @override
  String get problemEmailTaken => 'Bu e-poçtla hesab var. Daxil ol.';

  @override
  String get problemEmailNotAllowed =>
      'Bu ünvana hələ məktub göndərə bilmirik.';

  @override
  String get problemWeakPassword => 'Bu şifrəni tapmaq asandır. Başqasını yaz.';

  @override
  String get problemSamePassword => 'Bu, köhnə şifrəndir. Yenisini yaz.';

  @override
  String get problemBadHandle => '3–20 simvol yaz və hərflə başla.';

  @override
  String get problemHandleTaken => 'Bu ad tutulub. Başqasını seç.';

  @override
  String get problemTooMany => 'Çox cəhd oldu. Bir az sonra yenə yoxla.';

  @override
  String get problemLinkExpired => 'Link köhnəlib. Yenisini istə.';

  @override
  String get problemOffline => 'İnternet yoxdur. Yenidən cəhd et.';

  @override
  String get problemUnknown => 'Nəsə alınmadı. Yenidən cəhd et.';

  @override
  String get goals => 'Gündəlik hədəflər';

  @override
  String get goalsIntro =>
      'Gündə nə qədər yemək istədiyin. Boy və çəkinə görə hesabla, ya da özün dəyiş.';

  @override
  String get goalsCalculate => 'Mənə uyğun hesabla';

  @override
  String get goalsReset => 'Standart hədəflərə qayıt';

  @override
  String get goalCalories => 'Kalori';

  @override
  String get gramsUnit => 'q';

  @override
  String goalLess(String name) {
    return '$name: azalt';
  }

  @override
  String goalMore(String name) {
    return '$name: artır';
  }

  @override
  String get bodyTitle => 'İstəsən, özünə uyğunlaşdır';

  @override
  String get bodyIntro =>
      'Bu, məcburi deyil: Nush-da hər zövqə yemək var. İstəsən, gündə neçə kalori lazım olduğunu hesablayaq. Cavabların yalnız bu telefonda qalır.';

  @override
  String get bodySex => 'Cins';

  @override
  String get bodyFemale => 'Qadın';

  @override
  String get bodyMale => 'Kişi';

  @override
  String get bodyAge => 'Yaş';

  @override
  String get bodyYears => 'yaş';

  @override
  String get bodyHeight => 'Boy';

  @override
  String get bodyCm => 'sm';

  @override
  String get bodyWeight => 'Çəki';

  @override
  String get bodyKg => 'kq';

  @override
  String get bodyActivity => 'Nə qədər idman edirsən?';

  @override
  String get activityNone => 'İdman etmirəm';

  @override
  String get activityNoneMore => 'Günüm əsasən oturaq keçir';

  @override
  String get activitySome => 'Həftədə 1–2 dəfə';

  @override
  String get activitySomeMore => 'Zal, qaçış, futbol: təxminən 1 saat';

  @override
  String get activityRegular => 'Həftədə 3–4 dəfə';

  @override
  String get activityDaily => 'Həftədə 5–7 dəfə';

  @override
  String get activityHard => 'Ağır fiziki iş';

  @override
  String get activityHardMore => 'Və ya gündə 2 dəfə məşq';

  @override
  String get healthyOnly => 'Yalnız sağlam yeməklər';

  @override
  String get healthyOnlyMore =>
      'Tərəvəzi bol yeməklər. Duzu, şəkəri və ya yağı çoxdursa, reseptdə yazılır. Özün atdığın duz hesaba girmir';

  @override
  String get bodyAim => 'Məqsəd';

  @override
  String get aimLose => 'Arıqlamaq';

  @override
  String aimLoseMore(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Defisit: gündə $kcalString kkal-a qədər az';
  }

  @override
  String get aimKeep => 'Çəkini saxlamaq';

  @override
  String get aimKeepMore => 'Nə qədər xərcləyirsənsə, o qədər';

  @override
  String get aimGain => 'Çəki artırmaq';

  @override
  String aimGainMore(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Profisit: gündə $kcalString kkal çox';
  }

  @override
  String bodyResult(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈ $kcalString kkal gündə';
  }

  @override
  String bodyMaintenance(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Çəkini saxlamaq üçün ≈ $kcalString kkal';
  }

  @override
  String get bodyUnderweight =>
      'Çəkin boyuna görə normadan azdır, ona görə defisit təklif etmirik.';

  @override
  String get bodyProblem =>
      'Bütün sualları cavabla. Yaş 18–80, boy 120–230 sm, çəki 35–250 kq arasında olmalıdır.';

  @override
  String get bodySave => 'Hədəflərimi qur';

  @override
  String get bodySkip => 'İndi yox';

  @override
  String get bodyNote =>
      'Bu, Mifflin–St Jeor düsturu ilə təxmini hesabdır, həkim məsləhəti deyil. Hamiləsənsə, əmizdirirsənsə və ya xəstəliyin varsa, əvvəlcə həkimlə danış.';

  @override
  String get goalNotices => 'Hədəf bildirişləri';

  @override
  String get goalNoticesMore => 'Hədəfi keçəndə və ya axşam ona çatmayanda';

  @override
  String get goalPassedTitle => 'Günlük hədəfi keçdin';

  @override
  String goalPassedBody(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Bu gün $eatenString kkal, hədəfin $goalString kkal. Bir gün heç nəyi pozmur.';
  }

  @override
  String goalShortTitle(int left) {
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String leftString = leftNumberFormat.format(left);

    return 'Hədəfinə $leftString kkal qalıb';
  }

  @override
  String get goalShortBody =>
      'Yediyin bir şeyi yazmamısansa, gündəliyə əlavə et.';

  @override
  String get goalEmptyTitle => 'Bu gün nə yedin?';

  @override
  String get goalEmptyBody =>
      'Gündəliyə yaz, hədəfinə nə qədər qaldığını görəsən.';

  @override
  String get jokeMeatTitle1 => 'Kolbasa, hə? 👀';

  @override
  String get jokeMeatBody1 => 'Yaxşı, görmədim say.';

  @override
  String get jokeMeatTitle2 => 'Kolbasanı tutduq 😄';

  @override
  String get jokeMeatBody2 => 'Növbəti dəfə toyuq, danışdıq?';

  @override
  String get jokeSaltTitle1 => 'Nə duzludur!';

  @override
  String get jokeSaltBody1 => 'Su içməyi unutma 💧';

  @override
  String get jokeSaltTitle2 => 'Duzu kim tökdü bura? 😅';

  @override
  String get jokeSaltBody2 => 'Bir stəkan su iç.';

  @override
  String get jokeSaltTitle3 => 'Duz bir az çox oldu.';

  @override
  String get jokeSaltBody3 => 'Suyu yaxına qoy 💧';

  @override
  String get jokeFatTitle1 => 'Dadlı idi, hə? 😋';

  @override
  String get jokeFatBody1 => 'İndi bir az yüngül gedək.';

  @override
  String jokeFatTitle2(String dish) {
    return '$dish 1 : 0 Salat ⚽';
  }

  @override
  String get jokeFatBody2 => 'Növbəti yeməkdə hesabı bərabərləşdir.';

  @override
  String get jokeSugarTitle1 => 'Şirin şirin yedin 🍰';

  @override
  String get jokeSugarBody1 => 'Sonrakı meyvə olsun, danışdıq?';

  @override
  String get jokeSugarTitle2 => 'Bu qədər şəkərlə çaya qənd lazım deyil 😄';

  @override
  String get jokeGreensTitle1 => 'Bəs salat hanı? 🥗';

  @override
  String get jokeGreensTitle2 => 'Dadlıdır, sözüm yox.';

  @override
  String get jokeGreensBody2 => 'Amma bir xiyar da doğra 🥒';

  @override
  String goalWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count həftə hədəfdə',
    );
    return '$_temp0';
  }

  @override
  String get dayReached => 'hədəfə çatılıb';

  @override
  String get dayMissed => 'hədəfdən kənar';

  @override
  String dayNoteReached(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Hədəfə çatmısan: $eatenString / $goalString kkal';
  }

  @override
  String dayNoteOver(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Hədəfi keçmisən: $eatenString / $goalString kkal';
  }

  @override
  String dayNoteUnder(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Hədəfə çatmamısan: $eatenString / $goalString kkal';
  }

  @override
  String get dayLegendReached => 'hədəfə çatılan gün';

  @override
  String get dayLegendMissed => 'hədəfdən kənar gün';

  @override
  String noteSalt(String grams) {
    return 'Duzu çoxdur: porsiyada $grams q';
  }

  @override
  String noteSaturates(String grams) {
    return 'Doymuş yağı çoxdur: porsiyada $grams q';
  }

  @override
  String noteLess(String what) {
    return 'Daha sağlam olması üçün azalda bilərsən: $what';
  }

  @override
  String noteSugar(String grams) {
    return 'Şəkəri çoxdur: porsiyada $grams q';
  }

  @override
  String get diaryAddTitle => 'Nə əlavə edək?';

  @override
  String get diaryAddRecipes => 'Reseptlərdən';

  @override
  String get diaryAddRecipesText => 'Kəşf et bölməsindən yemək seç';

  @override
  String get diaryAddSnack => 'Qəlyanaltı';

  @override
  String get diaryAddSnackText => 'Qoz, meyvə, quru meyvə və başqa ərzaq';

  @override
  String get diaryAddOwn => 'Öz yeməyim';

  @override
  String get diaryAddOwnText => 'İnqrediyentlərdən özün qur';

  @override
  String get ownMealsTitle => 'Mənim yeməklərim';

  @override
  String ownMealHide(String meal) {
    return '$meal: siyahıdan götür';
  }

  @override
  String ownMealPerServing(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kkal · 1 porsiya';
  }

  @override
  String ownMealPerServingApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kkal · 1 porsiya';
  }

  @override
  String ownMealLogOne(String meal) {
    return '$meal: 1 porsiyanı gündəliyə yaz';
  }

  @override
  String diaryKcalApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kkal';
  }

  @override
  String diaryOwnSlot(String slot) {
    return '$slot · Öz yeməyim';
  }

  @override
  String get ownMealTitleLight => 'Öz';

  @override
  String get ownMealTitleBold => 'yeməyim';

  @override
  String get ownMealName => 'Yeməyin adı';

  @override
  String get ownMealNameHint => 'Məsələn, səhər yulafı';

  @override
  String get approxSign => '≈';

  @override
  String approxBefore(String text) {
    return '≈ $text';
  }

  @override
  String get ownMealKcalServing => 'kkal · 1 porsiyada';

  @override
  String ownMealGrams(int grams) {
    return '$grams q';
  }

  @override
  String get ownMealServings => 'Neçə porsiya alınır';

  @override
  String ownMealTotal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Hamısı $kcalString kkal';
  }

  @override
  String ownMealTotalApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Hamısı ≈$kcalString kkal';
  }

  @override
  String ownMealServingsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'porsiya',
    );
    return '$_temp0';
  }

  @override
  String get ownMealServingsLess => 'Bir porsiya az';

  @override
  String get ownMealServingsMore => 'Bir porsiya çox';

  @override
  String get ownMealIngredients => 'İnqrediyentlər';

  @override
  String ownMealChangeAmount(String ingredient, String amount) {
    return '$ingredient, $amount. Miqdarı dəyiş';
  }

  @override
  String ownMealApproxName(String ingredient) {
    return '$ingredient ≈';
  }

  @override
  String ownMealRemoveIngredient(String ingredient) {
    return '$ingredient: yeməkdən çıxar';
  }

  @override
  String ownMealApproxNote(String ingredients) {
    return '≈ $ingredients: USDA-da dəyər yoxdur, oxşar məhsulun dəyəri götürülüb.';
  }

  @override
  String get ownMealAddIngredient => 'İnqrediyent əlavə et';

  @override
  String ownMealPer100g(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kkal / 100 q';
  }

  @override
  String ownMealPer100gApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString kkal / 100 q';
  }

  @override
  String get ownMealSearch => 'İnqrediyent axtar';

  @override
  String get ownMealNotFound => 'Belə inqrediyent tapılmadı.';

  @override
  String get ingredientMissing => 'Siyahıda yoxdur?';

  @override
  String get ingredientRequestTitle => 'Hansı məhsul yoxdur?';

  @override
  String get ingredientRequestName => 'Məhsulun adı';

  @override
  String get ingredientRequestSent => 'Siyahıya əlavə etməyə baxacağıq.';

  @override
  String get ingredientRequestFailed => 'Ad göndərilmədi';

  @override
  String get ownMealAmountLess => 'Azalt';

  @override
  String get ownMealAmountMore => 'Artır';

  @override
  String get ownMealAmountDone => 'Hazırdır';

  @override
  String ownMealUnitWeighs(String unit, int grams) {
    return '1 $unit ≈ $grams q';
  }

  @override
  String ownMealAmountNumbers(int kcal, int protein, int carbs, int fat) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString kkal · zülal $protein q · karb. $carbs q · yağ $fat q';
  }

  @override
  String get unitShortGram => 'q';

  @override
  String get unitShortPiece => 'ədəd';

  @override
  String get unitShortSheet => 'vərəq';

  @override
  String get unitShortTablespoon => 'x.q.';

  @override
  String get unitShortClove => 'diş';

  @override
  String get ownMealProblem =>
      'Yeməyə ad ver və ən azı bir inqrediyent əlavə et.';

  @override
  String get ownMealLog => 'Gündəliyə əlavə et';

  @override
  String get ownMealSave => 'Yadda saxla';

  @override
  String get ownMealLoadFailed =>
      'İnqrediyentlər yüklənmədi. İnternetə qoşul və yenidən aç.';

  @override
  String diaryPlanSlot(String slot) {
    return '$slot · Plan';
  }

  @override
  String get diaryHasPlan => 'planı var';

  @override
  String get diaryWeekBack => 'Əvvəlki həftə';

  @override
  String get diaryWeekAhead => 'Növbəti həftə';

  @override
  String get diaryPlanTotal => 'Günün planı';

  @override
  String diaryPlanGoal(int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '/ $goalString kkal';
  }

  @override
  String get diaryAddPlan => 'Plana';

  @override
  String diaryAddPlanTitle(String day) {
    return '$day üçün plan';
  }

  @override
  String get diaryPlans => 'Plan';

  @override
  String diaryPlanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString yemək';
  }

  @override
  String get diaryNoPlans => 'Hələ plan yoxdur. \"Plana\" ilə yemək əlavə et.';

  @override
  String get diaryAteIt => 'Yedim';

  @override
  String diaryAteItLabel(String dish) {
    return '$dish yedim, gündəliyə yaz';
  }

  @override
  String diaryRemovePlan(String dish) {
    return '$dish plandan sil';
  }

  @override
  String get planSheetTitle => 'Plana əlavə et';

  @override
  String get planSheetButton => 'Plana əlavə et';

  @override
  String get planToday => 'Bu gün';

  @override
  String get recipePlan => 'Plana əlavə et';

  @override
  String get planAdded => 'Plana əlavə olundu';

  @override
  String planAddedWhen(String day, String slot) {
    return '$day, $slot';
  }

  @override
  String get categoryGoals => 'Hədəfimə uyğun';

  @override
  String goalsLeft(int kcal, int protein) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat proteinNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String proteinString = proteinNumberFormat.format(protein);

    return 'Bu gün qalıb: $kcalString kkal · $proteinString q protein';
  }

  @override
  String get goalsDayDone =>
      'Bugünkü kalori hədəfinə çatmısan. Sabah yeni təkliflər olacaq.';

  @override
  String goalsNoneFit(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Qalan $kcalString kkal-a sığan yemək yoxdur.';
  }

  @override
  String get planToBasketTitle => 'Planındakı yeməklər üçün';

  @override
  String planToBasketText(int dishes, int items) {
    final intl.NumberFormat dishesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String dishesString = dishesNumberFormat.format(dishes);
    final intl.NumberFormat itemsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String itemsString = itemsNumberFormat.format(items);

    return '$dishesString yemək · $itemsString məhsul lazımdır';
  }

  @override
  String get planToBasketAdd => 'Səbətə at';

  @override
  String get storyCooked => 'Bişirdim';

  @override
  String storyCookedDate(String date) {
    return 'Bu gün evdə bişirdim · $date';
  }

  @override
  String get storyMinutes => 'dəqiqə';

  @override
  String get storyKcalPerServing => 'kkal / porsiya';

  @override
  String get storyProtein => 'zülal';

  @override
  String get shareDoneTitle => 'Nuş olsun!';

  @override
  String shareDoneSteps(int count) {
    return 'Bitdi · $count addım';
  }

  @override
  String get shareTitleStart => 'Story-də ';

  @override
  String get shareTitleEnd => 'paylaş';

  @override
  String get shareInstagram => 'Instagram Story';

  @override
  String get shareOtherApp => 'Başqa tətbiq';

  @override
  String get shareSave => 'Şəkli saxla';

  @override
  String get shareSavedTitle => 'Şəkil saxlandı';

  @override
  String get shareSavedText => 'Qalereyada tapa bilərsən.';

  @override
  String get shareFailedTitle => 'Alınmadı';

  @override
  String get shareFailedText => 'Bir az sonra yenidən cəhd et.';

  @override
  String get shareClose => 'Bağla';

  @override
  String sharePreview(String dish) {
    return 'Story kartı: $dish';
  }

  @override
  String get shareOwnPhoto => 'Öz şəklimi çək';

  @override
  String get shareRecipePhoto => 'Reseptin şəklini qaytar';

  @override
  String get shareCameraTitle => 'Kamera açılmadı';

  @override
  String get shareCameraText =>
      'Telefonun ayarlarında Nush üçün kameraya icazə ver.';

  @override
  String get shareDay => 'Nəticəni paylaş';

  @override
  String get shareRecipe => 'Resepti paylaş';

  @override
  String get shareShowCalories => 'Kalorini göstər';

  @override
  String get shareShowCaloriesMore => 'Söndürsən, kartda yalnız zülal qalır.';

  @override
  String get storyToday => 'Bu gün';

  @override
  String get storyDayResult => 'Günün nəticəsi';

  @override
  String get storyCalories => 'Kalori';

  @override
  String get storyProteinName => 'Zülal';

  @override
  String storyCaloriesGoal(String goal) {
    return ' / $goal kkal';
  }

  @override
  String storyProteinGoal(int goal) {
    return ' / $goal q';
  }

  @override
  String storyProteinReached(int goal) {
    return ' / $goal q, hədəf keçildi';
  }

  @override
  String storyMeal(String slot, int grams) {
    return '$slot · $grams q';
  }

  @override
  String get storyTryStart => 'Bunu';

  @override
  String get storyTryEnd => 'sınamalısan';

  @override
  String storyRecipeNumbers(int kcal, int protein) {
    return '$kcal kkal · $protein q zülal';
  }

  @override
  String get storyOpenRecipe => 'Resepti Nush-da aç';

  @override
  String get storyProteinEaten => 'zülal';

  @override
  String get plusMark => 'Plus';

  @override
  String get diaryAddPhoto => 'Şəkil çək';

  @override
  String get diaryAddPhotoText =>
      'Boşqabı AI tanıyır, kalorini Nush hesablayır';

  @override
  String get aiPhotoTake => 'Şəkil çək';

  @override
  String get aiPhotoPrivacy =>
      'Şəkil tanınmaq üçün Google-un AI xidmətinə göndərilir, Google ondan öz məhsullarını yaxşılaşdırmaq üçün istifadə edə bilər. Nush şəkli saxlamır. Şəkildə insan və sənəd olmasın.';

  @override
  String get platePhotoLight => 'Boşqabın';

  @override
  String get platePhotoBold => 'şəkli';

  @override
  String get platePhotoHintWhole => 'Boşqabı bir az yuxarıdan, bütöv çək.';

  @override
  String get platePhotoHintGuess =>
      'AI yeməyi və qramları təxmin edir. Sən düzəldib təsdiqləyirsən.';

  @override
  String get platePhotoHintKcal =>
      'Kalori həmişə Nush-un öz cədvəlindən hesablanır.';

  @override
  String get platePhotoLooking => 'Boşqaba baxıram';

  @override
  String get platePhotoManual => 'Əl ilə əlavə et';

  @override
  String get platePhotoFoundLight => 'Şəkildən';

  @override
  String get platePhotoFoundBold => 'tapdıqlarım';

  @override
  String get ourPortion => 'Bizim 1 porsiya';

  @override
  String get fixResult => 'Nəticəni düzəlt';

  @override
  String get fixResultTitle => 'Nə səhvdir?';

  @override
  String get fixResultHint => 'Məsələn: sous yoxdur, qatıq var.';

  @override
  String get fixResultSend => 'Göndər';

  @override
  String get fixResultLooking => 'Düzəldirəm…';

  @override
  String get platePortion => 'Nə qədər yedin';

  @override
  String get platePortionNote => 'Porsiya şəkildən təxmin edilib';

  @override
  String get platePortionLess => 'Yarım porsiya az';

  @override
  String get platePortionMore => 'Yarım porsiya çox';

  @override
  String get plateMissingTitle => 'Bunlar siyahımızda yoxdur';

  @override
  String get plateMissingNote =>
      'Kaloriyə daxil deyil. Əvəzini özün seçib əlavə edə bilərsən.';

  @override
  String get plateMissingContinue => 'Davam et';

  @override
  String get todayRow => 'Bu gün sənə uyğun';

  @override
  String get todayRowText => 'Hədəfinə və evdəkilərə görə 3 yemək';

  @override
  String get todayLight => 'Bu gün';

  @override
  String get todayBold => 'sənə uyğun';

  @override
  String get todayNote =>
      'Gündəlik hədəfinə, tez işlədilməli ərzağa və son günlər yediyinə görə seçilib.';

  @override
  String get todayFreeNote =>
      'Gündə 1 təklif pulsuzdur. Nush Plus-da daha çoxdur.';

  @override
  String get todayAnother => 'Başqa 3 yemək';

  @override
  String get todayEmpty => 'Sənə uyğun resept tapmadıq.';

  @override
  String get todayWant => 'Bu yeməyi istəyirəm';

  @override
  String get todayFailed => 'Reseptlər yüklənmədi.';

  @override
  String get todayRetry => 'Yenidən yoxla';

  @override
  String get dishRequestTitle => 'Hansı yeməyi istəyirsən?';

  @override
  String get dishRequestName => 'Yeməyin adı';

  @override
  String get dishRequestSentTitle => 'Göndərildi';

  @override
  String get dishRequestSentText => 'İstəyini aldıq, yoxlayacağıq.';

  @override
  String get fridgePhoto => 'Soyuducunun şəkli';

  @override
  String get fridgePhotoText => 'AI məhsulları tanıyır, sən təsdiqləyirsən';

  @override
  String get fridgePhotoLight => 'Soyuducunun';

  @override
  String get fridgePhotoBold => 'şəkli';

  @override
  String get fridgePhotoHintNear => 'Rəfləri yaxından və işıqlı çək.';

  @override
  String get fridgePhotoHintGuess =>
      'AI gördüyü məhsulları yazır. Sən səhv olanı çıxarırsan.';

  @override
  String get fridgePhotoLooking => 'Rəflərə baxıram';

  @override
  String get fridgeFoundLight => 'Soyuducuda';

  @override
  String get fridgeFoundBold => 'bunlar var';

  @override
  String get fridgeFoundNote =>
      'Şəkildə görünməyənlər silinmir. Rəfləri və qapını ayrıca çəkə bilərsən.';

  @override
  String fridgeAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsulu əlavə et',
    );
    return '$_temp0';
  }

  @override
  String get fridgeAddedTitle => 'Əlavə olundu';

  @override
  String fridgeAddedText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsul evdəkilərə yazıldı.',
    );
    return '$_temp0';
  }

  @override
  String get aiLimitTitle => 'Bugünkü limit bitdi';

  @override
  String get aiLimitText =>
      'AI sabah yenidən cavab verəcək. Qalan hər şey işləyir.';

  @override
  String get aiNotFoundTitle => 'Yemək görmədim';

  @override
  String get aiNotFoundText => 'Daha işıqlı yerdə, bir az yaxından çək.';

  @override
  String get aiBusyTitle => 'AI indi cavab vermir';

  @override
  String get aiBusyText => 'Bir azdan yenidən cəhd et.';

  @override
  String get aiNotAllowedTitle => 'Bu hələ açıq deyil';

  @override
  String get aiNotAllowedText => 'Bu funksiya hesabında hələ açılmayıb.';

  @override
  String get aiOfflineTitle => 'İnternet yoxdur';

  @override
  String get aiOfflineText => 'İnternetə qoşul və yenidən cəhd et.';

  @override
  String get macroCarbsShort => 'Karb.';

  @override
  String get weekMenuTitle => 'Həftəlik menyu';

  @override
  String get weekMenuText =>
      'Hədəfinə uyğun 7 günün yeməklərini seçək, alınacaqları səbətə yığaq.';

  @override
  String get weekMenuStart => 'Menyu qur';

  @override
  String weekMenuFor(String days, String kcal) {
    return '$days · gündə $kcal kkal';
  }

  @override
  String get weekMenuAllDishes => 'Hər şey';

  @override
  String get weekMenuCookAhead => 'Bir dəfə bişir, iki gün ye';

  @override
  String get weekMenuCookAheadMore => 'Şam yeməyi sabahın naharı olur';

  @override
  String get weekMenuNoRepeats => 'Yeməklər təkrarlanmasın';

  @override
  String get weekMenuNoRepeatsMore =>
      'Hər yemək bir dəfə seçilir, çatmasa təkrar olunur';

  @override
  String get weekMenuPantry => 'Evdəkilərdən qur';

  @override
  String weekMenuPantryMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Evdəki $count məhsulla bişənlər önə keçir',
    );
    return '$_temp0';
  }

  @override
  String get weekMenuPantryEmpty => 'Əvvəlcə evdə olanları seç';

  @override
  String get weekMenuKeeps =>
      'Artıq planladığın yeməklər yerində qalır, yalnız boş yerlər dolur.';

  @override
  String get weekMenuBuild => 'Menyunu qur';

  @override
  String get weekMenuHeadlineStart => 'Həftəlik';

  @override
  String get weekMenuHeadlineEnd => 'menyun';

  @override
  String get weekMenuOther => 'Başqa variant';

  @override
  String get weekMenuKcal => 'kkal gündə';

  @override
  String weekMenuGrams(int grams) {
    return '$grams q';
  }

  @override
  String get weekMenuProtein => 'zülal gündə';

  @override
  String get weekMenuDishes => 'fərqli yemək';

  @override
  String weekMenuReady(String slot) {
    return '$slot · dünəndən hazır';
  }

  @override
  String mealServings(num count, String servings) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$servings porsiya',
    );
    return '$_temp0';
  }

  @override
  String weekMenuSwap(String dish) {
    return '$dish: başqası ilə dəyiş';
  }

  @override
  String get weekMenuSave => 'Plana və səbətə əlavə et';

  @override
  String get weekMenuSavePlan => 'Yalnız plana əlavə et';

  @override
  String get weekMenuSaved => 'Menyu plandadır';

  @override
  String weekMenuSavedBasket(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count məhsul səbətə əlavə olundu',
      zero: 'Yeni heç nə almaq lazım deyil',
    );
    return '$_temp0';
  }

  @override
  String get weekMenuSavedPlan => 'Yeməklər Gündəlikdə, öz günlərindədir';

  @override
  String get weekMenuNothing =>
      'Bu seçimlərə uyğun yemək tapılmadı. Geri qayıdıb seçimləri dəyiş.';

  @override
  String get weekMenuError => 'Menyunu qurmaq alınmadı.';

  @override
  String get ownRecipes => 'Reseptlərim';

  @override
  String get ownRecipesLight => 'Mənim';

  @override
  String get ownRecipesBold => 'reseptlərim';

  @override
  String get ownRecipesPrivate => 'Bunları yalnız sən görürsən';

  @override
  String get ownRecipesEmpty =>
      'Hələ öz reseptin yoxdur. Evdə bişirdiyin bir yeməklə başla.';

  @override
  String get ownRecipeNew => 'Yeni resept';

  @override
  String get ownRecipeDraft => 'Qaralama';

  @override
  String get ownRecipeNoName => 'Adsız resept';

  @override
  String get ownRecipeNewLight => 'Yeni';

  @override
  String get ownRecipeNewBold => 'resept';

  @override
  String get ownRecipeEditLight => 'Resepti';

  @override
  String get ownRecipeEditBold => 'dəyiş';

  @override
  String get ownRecipeEdit => 'Resepti dəyiş';

  @override
  String get ownRecipePhotoAdd => 'Şəkil əlavə et';

  @override
  String get ownRecipePhotoChange => 'Dəyiş';

  @override
  String get ownRecipePhotoChangeLabel => 'Şəkli dəyiş';

  @override
  String get ownRecipePhotoTitle => 'Yeməyin şəkli';

  @override
  String get ownRecipePhotoCamera => 'Şəkil çək';

  @override
  String get ownRecipePhotoCameraMore => 'Kamera ilə, indi';

  @override
  String get ownRecipePhotoGallery => 'Qalereyadan seç';

  @override
  String get ownRecipePhotoGalleryMore => 'Hazır şəkillərindən';

  @override
  String get ownRecipePhotoFailed => 'Şəkil açılmadı';

  @override
  String get ownRecipePhotoFailedMore =>
      'Telefonun ayarlarında Nush üçün icazəni yoxla və ya başqa şəkil seç.';

  @override
  String get ownRecipeName => 'Reseptin adı';

  @override
  String get ownRecipeNameHint => 'Məsələn, nənəmin qutabı';

  @override
  String get ownRecipeKitchen => 'Mətbəx';

  @override
  String get ownRecipeKitchenOther => 'Başqa';

  @override
  String get ownRecipeCategory => 'Növü';

  @override
  String get ownRecipeOptional => 'istəyə görə';

  @override
  String get ownRecipeCategorySoup => 'Şorba';

  @override
  String get ownRecipeDifficulty => 'Çətinlik';

  @override
  String get ownRecipeTime => 'Hazırlama vaxtı';

  @override
  String get ownRecipeMinutes => 'dəq';

  @override
  String get ownRecipeTimeLess => 'Vaxtı azalt';

  @override
  String get ownRecipeTimeMore => 'Vaxtı artır';

  @override
  String get ownRecipeSteps => 'Hazırlanması';

  @override
  String get ownRecipeAddStep => 'Addım əlavə et';

  @override
  String get ownRecipeMoveStep => 'Addımın yerini dəyiş';

  @override
  String get ownRecipeStepText => 'Nə etmək lazımdır?';

  @override
  String get ownRecipeTimer => 'Taymer';

  @override
  String get ownRecipeTimerMore => 'Bişirəndə vaxtı özü sayacaq';

  @override
  String get ownRecipeTimerNone => 'yoxdur';

  @override
  String get ownRecipeProblem =>
      'Reseptə ad ver, ən azı bir inqrediyent və bir addım əlavə et.';

  @override
  String get ownRecipeDraftSaved => 'Qaralama saxlandı';

  @override
  String get ownRecipeDraftSavedMore =>
      'Reseptlərim bölməsindən davam edə bilərsən.';

  @override
  String get ownRecipeSaveFailed => 'Resept saxlanmadı';

  @override
  String get ownRecipeLeaveTitle => 'Dəyişikliklər saxlanmayıb';

  @override
  String get ownRecipeLeaveText => 'Çıxsan, resept əvvəlki kimi qalacaq.';

  @override
  String get ownRecipeStay => 'Davam et';

  @override
  String get ownRecipeLeave => 'Saxlamadan çıx';

  @override
  String get ownRecipeDelete => 'Resepti sil';

  @override
  String get ownRecipeDeleteTitle => 'Resept silinsin?';

  @override
  String get ownRecipeDeleteText =>
      'Resept və şəkli silinəcək. Gündəlikdəki keçmiş yeməklərin qalır.';

  @override
  String ownRecipeStepNumber(int step) {
    return 'Addım $step';
  }

  @override
  String ownRecipeStepTimer(int minutes) {
    return '$minutes dəq';
  }

  @override
  String ownRecipeRemoveStep(int step) {
    return 'Addım $step: sil';
  }

  @override
  String get categoryFriends => 'Dostlardan';

  @override
  String get friends => 'Dostlar';

  @override
  String get friendsDetail => 'İzlə və paylaş';

  @override
  String get friendsLight => 'Dostlarını';

  @override
  String get friendsBold => 'tap';

  @override
  String get friendsSearch => 'Ad və ya @ad ilə axtar';

  @override
  String get friendsFollowing => 'İzlədiklərin';

  @override
  String get friendsFollowers => 'İzləyicilərin';

  @override
  String get friendsBlocked => 'Blokladıqların';

  @override
  String get friendsNobodyFollowing =>
      'Hələ heç kimi izləmirsən. Dostunu yuxarıda adı ilə axtar.';

  @override
  String get friendsNobodyFollowers =>
      'Hələ heç kim səni izləmir. Dostlarına @adını de.';

  @override
  String get friendsNobodyBlocked => 'Heç kimi bloklamamısan.';

  @override
  String get friendsNobodyFound => 'Belə adam tapılmadı.';

  @override
  String get friendsLoadFailed =>
      'Yüklənmədi. İnternetə qoşul və yenidən yoxla.';

  @override
  String get friendsMyProfile => 'Profilim';

  @override
  String get friendsNeedAccount =>
      'Dostlarını izləmək üçün hesabın və @adın olmalıdır.';

  @override
  String get friendsFind => 'Dost tap';

  @override
  String get friendsDeckNobody =>
      'Hələ heç kimi izləmirsən. İzlədiyin adamların reseptləri burada görünəcək.';

  @override
  String get friendsDeckEmpty => 'İzlədiyin adamlar hələ resept paylaşmayıb.';

  @override
  String get follow => 'İzlə';

  @override
  String get following => 'İzləyirsən';

  @override
  String followLabel(String name) {
    return '$name: izlə';
  }

  @override
  String get communityFailed => 'Alınmadı.';

  @override
  String get communityFailedMore => 'İnternetə qoşul və yenidən yoxla.';

  @override
  String get authorRecipes => 'Resept';

  @override
  String get authorFollowers => 'İzləyici';

  @override
  String get authorRecipesTitle => 'Reseptlər';

  @override
  String get authorFollowToSee => 'Reseptlərini görmək üçün izlə.';

  @override
  String get authorNoRecipes => 'Hələ resept paylaşmayıb.';

  @override
  String get authorNoOwnRecipes =>
      'Hələ resept paylaşmamısan. Reseptini açıb \"Kim görür\" bölməsində İzləyicilər seç.';

  @override
  String get authorNotFound => 'Bu profil tapılmadı.';

  @override
  String get authorMore => 'Daha çox';

  @override
  String get authorBlock => 'Blokla';

  @override
  String get authorUnblock => 'Blokdan çıxar';

  @override
  String get authorBlockText =>
      'Bir-birinizi izləməyəcək və reseptlərinizi görməyəcəksiniz. Blokladığını ona demirik.';

  @override
  String get authorBlocked => 'Bloklandı.';

  @override
  String get authorBlockedMore =>
      'Dostlar səhifəsində blokdan çıxara bilərsən.';

  @override
  String get profileEdit => 'Profili dəyiş';

  @override
  String get profileName => 'Adın';

  @override
  String get profileNameHint => 'Dostların səni necə tanıyır?';

  @override
  String get profileBio => 'Özün haqqında';

  @override
  String get profileBioHint => 'Məsələn, nənəmin reseptlərini bişirirəm';

  @override
  String get profilePublicNote =>
      'Adını, şəklini və bu sözləri Nush-da hamı görə bilər.';

  @override
  String get profileSave => 'Yadda saxla';

  @override
  String get avatarTitle => 'Profil şəkli';

  @override
  String get avatarAdd => 'Profil şəkli əlavə et';

  @override
  String get avatarChange => 'Profil şəklini dəyiş';

  @override
  String get avatarRemove => 'Şəkli sil';

  @override
  String get avatarRemoveMore => 'Yerində adının ilk hərfi qalacaq';

  @override
  String get avatarFailed => 'Şəkil saxlanmadı.';

  @override
  String get ownRecipeAudience => 'Kim görür';

  @override
  String get ownRecipeOnlyMe => 'Yalnız mən';

  @override
  String get ownRecipeFollowers => 'İzləyicilər';

  @override
  String get ownRecipeFollowersNote =>
      'Səni izləyən hər kəs görür. Səni istənilən adam izləyə bilər.';

  @override
  String get ownRecipeNeedsPhoto => 'Paylaşmaq üçün yeməyin şəklini əlavə et.';

  @override
  String ownRecipesShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseptini başqaları da görür',
    );
    return '$_temp0';
  }

  @override
  String get sharedJustNow => 'indicə';

  @override
  String sharedMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dəqiqə əvvəl',
    );
    return '$_temp0';
  }

  @override
  String sharedHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat əvvəl',
    );
    return '$_temp0';
  }

  @override
  String sharedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün əvvəl',
      one: 'dünən',
    );
    return '$_temp0';
  }

  @override
  String friendCardLine(String handle, String when) {
    return '@$handle · $when';
  }

  @override
  String get report => 'Şikayət et';

  @override
  String get reportTitle => 'Nə problemdir?';

  @override
  String get reportNotFood => 'Yemək deyil';

  @override
  String get reportOffensive => 'Təhqiredici və ya ədəbsiz';

  @override
  String get reportSpam => 'Spam və ya reklam';

  @override
  String get reportStolenPhoto => 'Oğurlanmış şəkil';

  @override
  String get reportNoteHint => 'İstəsən, bir az izah et';

  @override
  String get reportThanks => 'Təşəkkürlər, baxacağıq.';

  @override
  String get reportThanksMore => 'Bu resepti daha görməyəcəksən.';

  @override
  String get reportProfileThanksMore => 'Onu həm də blokladıq.';

  @override
  String get reportProfileText =>
      'Bizə yazırsan və onu bloklayırsan. Kimin şikayət etdiyini demirik.';

  @override
  String get hiddenWords => 'Gizlədilib: uyğunsuz söz var';

  @override
  String get hiddenReports => 'Gizlədilib: şikayətlərə baxırıq';

  @override
  String get hiddenRemoved => 'Gizlədilib: qaydalara uyğun deyil';

  @override
  String get hiddenWordsMore =>
      'Bunu başqaları görmür, çünki uyğunsuz söz var. Sözü dəyişsən, yenə görünəcək.';

  @override
  String get hiddenReportsMore =>
      'Bir neçə nəfər şikayət edib. Biz baxana qədər bunu başqaları görmür.';

  @override
  String get hiddenRemovedMore =>
      'Baxdıq: bu, qaydalara uyğun deyil və başqalarına görünmür.';

  @override
  String get profileBadWords => 'Burada uyğunsuz söz var. Onu dəyiş.';

  @override
  String get ownRecipeNoFood =>
      'Şəkildə yemək görünmür. Başqa şəkil seç və ya \"Yalnız mən\" seç.';

  @override
  String get authorCooked => 'Bişirilib';

  @override
  String get cookedTitle => 'Bunu bişirmisən?';

  @override
  String cookedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nəfər bişirib',
    );
    return '$_temp0';
  }

  @override
  String get cookedMe => 'Mən də bişirdim';

  @override
  String get cookedPhotoMine => 'Sənin şəklin';

  @override
  String cookedPhotoBy(String handle) {
    return '@$handle bişirib';
  }

  @override
  String get cookedOnlyFriends =>
      'Yalnız izlədiyin insanların şəkillərini görürsən.';

  @override
  String get cookedShare => 'Nush-da paylaş';

  @override
  String get cookedShared => 'Nush-da paylaşıldı';

  @override
  String get cookedSharedMore => 'Şəklin reseptin altında görünür.';

  @override
  String get cookedWhoSees =>
      'Şəkli yalnız səni izləyənlər görür. Neçə nəfərin bişirdiyini hamı görür.';

  @override
  String get cookedSending => 'Paylaşılır…';

  @override
  String get cookedNoFood => 'Şəkildə yemək görünmür. Başqa şəkil seç.';

  @override
  String get cookedNeedAccountTitle => 'Hesabın lazımdır';

  @override
  String get cookedNeedAccount =>
      'Şəklini paylaşmaq üçün hesabın və @adın olmalıdır.';

  @override
  String get cookedNotNow => 'İndi yox';

  @override
  String get cookedRemove => 'Şəkli sil';

  @override
  String get cookedRemoveMore => 'Şəkil reseptin altından silinir';

  @override
  String get cookedChangeMore => 'Köhnə şəklin yerinə yenisi görünür';

  @override
  String get cookedReportThanks => 'Bu şəkli daha görməyəcəksən.';

  @override
  String get family => 'Ailə';

  @override
  String get familyDetail => 'Yalnız ailə görür';

  @override
  String get familyLight => 'Ailənin';

  @override
  String get familyBold => 'reseptləri';

  @override
  String get familyOurs => 'Ailəmiz';

  @override
  String get familyAbout =>
      'Nənənin dolması ailədə qalsın. Ailə qur və yaxınlarını dəvət et: \"Ailə\" seçdiyin reseptləri yalnız onlar görür.';

  @override
  String get familyNeedAccount =>
      'Ailə üçün hesabın və @adın olmalıdır. Dəvət linki ilə gəlmisənsə, sonra linkə yenidən toxun.';

  @override
  String get familyName => 'Ailənin adı';

  @override
  String get familyNameHint => 'Məsələn, Nənəgil';

  @override
  String get familyNameMissing => 'Ailəyə ad ver.';

  @override
  String get familyCreate => 'Ailə qur';

  @override
  String get familyCodeTitle => 'Səni dəvət ediblər?';

  @override
  String get familyCodeLabel => 'Dəvət kodu';

  @override
  String get familyCodeHint => '10 hərf və rəqəm';

  @override
  String get familyCodeMissing => 'Kodda 10 hərf və rəqəm olmalıdır.';

  @override
  String get familyJoin => 'Qoşul';

  @override
  String familyJoinTitle(String name) {
    return '\"$name\" ailəsinə qoşulursan?';
  }

  @override
  String familyJoinText(String handle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İndi $count nəfərdir.',
    );
    return 'Dəvət edən: @$handle. $_temp0 \"Ailə\" seçdiyin reseptləri onlar görəcək.';
  }

  @override
  String get familyNotNow => 'İndi yox';

  @override
  String get familyCodeFailed => 'Bu kod işləmir.';

  @override
  String get familyCodeFailedMore =>
      'Səhvdir və ya vaxtı keçib. Ailəndən yenisini istə.';

  @override
  String get familyFull => 'Bu ailədə yer yoxdur.';

  @override
  String familyFullMore(int count) {
    return 'Bir ailədə ən çoxu $count nəfər ola bilər.';
  }

  @override
  String get familyAlready => 'Artıq ailən var.';

  @override
  String get familyAlreadyMore =>
      'Başqasına qoşulmaq üçün əvvəl bu ailədən çıx.';

  @override
  String get familyInvite => 'Ailəni dəvət et';

  @override
  String get familyInviteNote =>
      'Kod 7 gün işləyir. Onu yalnız yaxınlarına göndər.';

  @override
  String familyInviteText(String name, String code) {
    return 'Nush-da \"$name\" ailəsinə qoşul, reseptlərimiz bir yerdə olsun. Tətbiqdə Profil, sonra Ailə bölməsini aç və bu kodu yaz: $code';
  }

  @override
  String get familyOwner => 'Qurucu';

  @override
  String get familyMe => 'Sən';

  @override
  String get familyNoRecipes =>
      'Hələ resept yoxdur. Öz reseptini açıb \"Kim görür\" bölməsində \"Ailə\" seç.';

  @override
  String get familyLeave => 'Ailədən çıx';

  @override
  String get familyLeaveTitle => 'Ailədən çıxırsan?';

  @override
  String get familyLeaveText =>
      'Ailənin reseptlərini daha görməyəcəksən. Ailəyə açdığın reseptləri də yalnız sən görəcəksən.';

  @override
  String get familyRemove => 'Ailədən çıxar';

  @override
  String get familyRemoveText =>
      'Ailənin reseptlərini daha görməyəcək. Köhnə dəvət kodu da işləməyəcək.';

  @override
  String get familySeeProfile => 'Profilə bax';

  @override
  String get familySeeProfileText => 'Adı, sözləri və paylaşdıqları';

  @override
  String get ownRecipeFamily => 'Ailə';

  @override
  String get ownRecipeFamilyNote => 'Yalnız ailənin üzvləri görür.';

  @override
  String dishOfWeek(String dish) {
    return 'Bu həftə: $dish';
  }

  @override
  String get dishOfWeekFirst => 'İlk sən bişir';

  @override
  String get badgeFirstCook => 'İlk bişirmə';

  @override
  String get badgeTenCooks => '10 bişirmə';

  @override
  String get badgeFirstRecipe => 'İlk resept';

  @override
  String get badgePopular => '10 dəfə bişirilib';

  @override
  String get authorFollowThem => 'İzlə:';

  @override
  String get inviteFriend => 'Dostunu dəvət et';

  @override
  String get inviteFriendDetail => 'Linkini göndər';

  @override
  String inviteText(String link) {
    return 'Nush-da məni izlə, reseptlərimi gör: $link';
  }

  @override
  String get linkShare => 'Linki göndər';

  @override
  String linkShareText(String dish, String link) {
    return '$dish: $link';
  }

  @override
  String get linkCopiedTitle => 'Link kopyalandı';

  @override
  String get linkCopiedText => 'Instagram-da Link stikerinə yapışdır.';

  @override
  String get linkFailedTitle => 'Link açılmadı';

  @override
  String get privacyPolicy => 'Məxfilik';

  @override
  String get termsOfUse => 'Qaydalar';

  @override
  String get remix => 'Remiks et';

  @override
  String get remixText => 'Resepti istədiyin kimi dəyiş və özünə saxla';

  @override
  String get remixNewLight => 'Sənin';

  @override
  String get remixNewBold => 'remiksin';

  @override
  String remixOfPerson(String handle) {
    return 'Remiks: @$handle';
  }

  @override
  String get remixOfNush => 'Nush reseptinin remiksi';

  @override
  String get remixOfOther => 'Başqa reseptin remiksi';

  @override
  String get remixSaved => 'Remiks saxlandı.';

  @override
  String get remixSavedMore => 'Reseptlərim bölməsində tapa bilərsən.';

  @override
  String get shareRecipeText => 'Story və ya mesaj üçün hazır kart';

  @override
  String get reportRecipeText =>
      'Bizə yazırsan və resepti daha görmürsən. Kimin şikayət etdiyini demirik.';

  @override
  String get pantryTabToBuy => 'Alınacaqlar';

  @override
  String get pantryTabHome => 'Evdə';

  @override
  String get placeFridge => 'Soyuducu';

  @override
  String get placeFreezer => 'Dondurucu';

  @override
  String get placeShelf => 'Rəf';

  @override
  String get levelHave => 'Var';

  @override
  String get levelLow => 'Az qalıb';

  @override
  String get levelOut => 'Bitdi';

  @override
  String get pantryUseSoon => 'Tez işlət';

  @override
  String get pantryWhatCook => 'Nə bişirim?';

  @override
  String get pantryAdd => 'Əlavə et';

  @override
  String get pantryAddTitle => 'Evdə nə var?';

  @override
  String get pantryCommon => 'Tez-tez evdə olanlar';

  @override
  String pantryAddCount(int count) {
    return '$count məhsul əlavə et';
  }

  @override
  String get pantryEmpty =>
      'Hələ heç nə yoxdur. Evdə olanları əlavə et: reseptlər onları bilsin.';

  @override
  String pantryDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün əvvəl',
      one: 'dünən',
      zero: 'bu gün',
    );
    return '$_temp0';
  }

  @override
  String pantrySoonDays(int days) {
    return '$days gündür · tez işlət';
  }

  @override
  String get pantryWhere => 'Harada saxlanır?';

  @override
  String get pantryRemove => 'Evdə yoxdur';

  @override
  String get usedUpTitle => 'Nəsə qurtardı?';

  @override
  String get usedUpHint => 'Bir toxunuş: az qalıb. İki toxunuş: bitdi.';

  @override
  String get usedUpToBasket => 'Səbətə əlavə et';

  @override
  String get usedUpToBasketDetail => 'Az qalan və bitənlər';

  @override
  String get fridgeAnotherPhoto => 'Daha bir şəkil';

  @override
  String get fridgeAddByHand => 'Əllə əlavə et';

  @override
  String get fridgeUnsure => 'Bunlara əmin deyiləm. Evdə varsa, toxun.';

  @override
  String get fridgeNothingMoreTitle => 'Yeni heç nə tapılmadı';

  @override
  String get fridgeNothingMoreText => 'Əvvəlki siyahı qalır';

  @override
  String get allergyTitle => 'Qida seçimlərim';

  @override
  String get allergyNone => 'Seçilməyib';

  @override
  String get allergyIntro =>
      'Seçdiyin ərzaq olan reseptlər təklif edilmir. Hesablama reseptin ərzaq siyahısına görədir. Hazır məhsulun etiketini həmişə yoxla.';

  @override
  String get allergyHideUncertain => 'Şübhəli reseptləri gizlət';

  @override
  String get allergyHideUncertainMore =>
      'Allergen bəzi markalarda olan məhsullar və istifadəçilərin yazdığı reseptlər';

  @override
  String get allergyAllergens => 'Allergenlər';

  @override
  String get allergyOthers => 'İstəmədiyim ərzaqlar';

  @override
  String get allergyAdd => 'Ərzaq əlavə et';

  @override
  String get allergyGluten => 'Qlüten';

  @override
  String get allergyMilk => 'Süd məhsulları';

  @override
  String get allergyEggs => 'Yumurta';

  @override
  String get allergyFish => 'Balıq';

  @override
  String get allergyCrustaceans => 'Xərçəngkimilər';

  @override
  String get allergyMolluscs => 'Molyusklar';

  @override
  String get allergyPeanuts => 'Yerfıstığı';

  @override
  String get allergyTreeNuts => 'Qoz-fındıq';

  @override
  String get allergySoy => 'Soya';

  @override
  String get allergySesame => 'Küncüt';

  @override
  String get allergyCelery => 'Kərəviz';

  @override
  String get allergyMustard => 'Xardal';

  @override
  String get allergySulphites => 'Sulfitlər';

  @override
  String get allergyLupin => 'Lüpin';

  @override
  String allergyContains(String names) {
    return 'Tərkibində var: $names';
  }

  @override
  String allergyMay(String names) {
    return 'Etiketi yoxla, ola bilər: $names';
  }

  @override
  String get allergyUnknown => 'Allergen məlumatı tam deyil';

  @override
  String get allergyUnchecked => 'Mətni özün yoxla: bu resept yoxlanmayıb';

  @override
  String allergyCookWithout(String name) {
    return 'Bunsuz hazırla: $name';
  }

  @override
  String allergyCookWithoutMore(String name) {
    return 'Bunsuz hazırlasan olar: $name. Qalan ərzaqların etiketini yoxla və təmiz qabda hazırla.';
  }

  @override
  String draftTotalGrams(int grams) {
    return '≈$grams q';
  }

  @override
  String ownMealSimilarTo(String name) {
    return '$name ilə oxşar';
  }

  @override
  String ownMealSwapIngredient(String name) {
    return '$name: əvəz et';
  }
}
