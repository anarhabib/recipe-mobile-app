// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Nush';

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
  String get logoWordmark => 'nush';

  @override
  String get languageSwitchLabel => 'Язык';

  @override
  String get welcomeSkip => 'Пропустить';

  @override
  String get welcomeRecipesLight => 'Рецепт';

  @override
  String get welcomeRecipesBold => 'на любой вкус.';

  @override
  String get welcomeRecipesFind => 'Листайте рецепты кухонь мира и выбирайте.';

  @override
  String get welcomeRecipesCook =>
      'Готовьте шаг за шагом, время посчитает таймер.';

  @override
  String get welcomeRecipesOwn =>
      'Записывайте свои рецепты и делитесь с друзьями.';

  @override
  String get welcomeDiaryLight => 'Что вы едите —';

  @override
  String get welcomeDiaryBold => 'в цифрах.';

  @override
  String get welcomeDiaryNutrition =>
      'Калории, белки, жиры и углеводы каждой порции.';

  @override
  String get welcomeDiaryLog => 'Записывайте еду в дневник одним касанием.';

  @override
  String get welcomeDiaryPlan => 'Планируйте блюда на неделю вперёд.';

  @override
  String get welcomeBasketLight => 'Всё нужное';

  @override
  String get welcomeBasketBold => 'уже в корзине.';

  @override
  String get welcomeBasketList =>
      'Недостающие продукты собираются в один список.';

  @override
  String get welcomeBasketPantry =>
      'Отметьте, что есть дома, и узнайте, что из этого приготовить.';

  @override
  String get welcomeBasketShare => 'Отправляйте список близким в WhatsApp.';

  @override
  String get welcomePlusLight => 'Ещё больше —';

  @override
  String get welcomePlusBold => 'в Nush Plus.';

  @override
  String get welcomePlusWeekMenu =>
      'Меню на неделю под вашу цель составится само.';

  @override
  String get welcomePlusPlate => 'Сфотографируйте тарелку и узнайте калории.';

  @override
  String get welcomePlusFridge =>
      'Снимите холодильник, и AI подскажет, что приготовить.';

  @override
  String get welcomeNext => 'Далее';

  @override
  String get welcomeStart => 'Начать';

  @override
  String welcomePage(int page, int count) {
    return 'Страница $page из $count';
  }

  @override
  String get discoverGreeting => 'Привет!';

  @override
  String get discoverGreetingTo => 'Привет,';

  @override
  String get discoverHeadlineLight => 'На любой вкус';

  @override
  String get discoverHeadlineBold => 'вкусные рецепты';

  @override
  String get discoverCategories => 'Что хочется?';

  @override
  String get categoryPantry => 'Из того, что есть';

  @override
  String get categoryBowl => 'Боулы';

  @override
  String get categoryFit => 'Фит';

  @override
  String get categoryBreakfast => 'Завтрак';

  @override
  String get categoryHearty => 'Сытное';

  @override
  String get categoryFastFood => 'Фастфуд';

  @override
  String get categorySweets => 'Сладости';

  @override
  String get categoryKitchens => 'Кухни';

  @override
  String get discoverWorldKitchens => 'Кухни мира';

  @override
  String discoverCardKitchen(String kitchen) {
    return '$kitchen кухня';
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

    return '$kcalString ккал · $minutesString мин · $proteinString г белка';
  }

  @override
  String get discoverNoRecipes => 'Здесь пока нет рецептов.';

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
  String get discoverLoading => 'Загружаем рецепты';

  @override
  String get discoverLoadError => 'Не удалось загрузить рецепты.';

  @override
  String get openingOffline => 'Нет интернета, или он слишком медленный.';

  @override
  String get discoverOffline => 'Чтобы загрузить рецепты, нужен интернет.';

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
  String amountFractionPieces(String kind, String amount) {
    return '$amount шт.';
  }

  @override
  String amountFractionSheets(String kind, String amount) {
    return '$amount листа';
  }

  @override
  String amountFractionTablespoons(String amount) {
    return '$amount ст. л.';
  }

  @override
  String amountFractionCloves(String kind, String amount) {
    return '$amount зубчика';
  }

  @override
  String amountTeaspoons(String amount) {
    return '$amount ч. л.';
  }

  @override
  String get amountPinch => 'щепотка';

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
  String get recipeLogMeal => 'В дневник · 1 порция';

  @override
  String get recipeInDiary => 'В дневнике · Открыть';

  @override
  String get recipeLoading => 'Рецепт загружается';

  @override
  String get recipeLoadError => 'Не удалось загрузить рецепт.';

  @override
  String recipeSourceBoth(String name) {
    return 'Рецепт и фото: $name';
  }

  @override
  String recipeSourceRecipe(String name) {
    return 'Рецепт: $name';
  }

  @override
  String recipeSourcePhoto(String name) {
    return 'Фото: $name';
  }

  @override
  String get feedbackButton => 'Оставить отзыв';

  @override
  String get feedbackTitle => 'Ваш отзыв о рецепте';

  @override
  String get feedbackLiked => 'Понравилось';

  @override
  String get feedbackWrongAmount => 'Неверное количество';

  @override
  String get feedbackUnclearStep => 'Непонятный шаг';

  @override
  String get feedbackTextMistake => 'Ошибка в тексте';

  @override
  String get feedbackWrongPhoto => 'Фото не подходит';

  @override
  String get feedbackOther => 'Другое';

  @override
  String get feedbackNote => 'Комментарий (по желанию)';

  @override
  String get feedbackNoteHint => 'Например: в шаге 2 не указана соль';

  @override
  String get feedbackSend => 'Отправить';

  @override
  String get feedbackThanks => 'Спасибо!';

  @override
  String get feedbackThanksMore => 'Мы получили ваш отзыв.';

  @override
  String get feedbackFailed => 'Отзыв не отправлен';

  @override
  String get feedbackFailedMore => 'Проверьте интернет и попробуйте ещё раз.';

  @override
  String get recipeNotFound => 'Такой рецепт не найден.';

  @override
  String get cookOffline => 'Чтобы загрузить шаги рецепта, нужен интернет.';

  @override
  String get cookClose => 'Закрыть готовку';

  @override
  String cookStepOf(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Шаг $stepString из $totalString';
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

    return '$minutesString мин';
  }

  @override
  String cookStepTag(int step, String tag) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);

    return 'Шаг $stepString · $tag';
  }

  @override
  String get cookTimerReady => 'Таймер';

  @override
  String get cookTimerRunning => 'Готовится';

  @override
  String get cookTimerDone => 'Время вышло';

  @override
  String get cookTimerStart => 'Старт';

  @override
  String get cookTimerPause => 'Пауза';

  @override
  String get cookTimerResume => 'Продолжить';

  @override
  String get cookTimerRestart => 'Заново';

  @override
  String get cookNoticeTimerChannel => 'Таймер готовки';

  @override
  String get cookNoticeAlarmChannel => 'Сигнал таймера';

  @override
  String cookNoticeDone(String step) {
    return 'Время вышло: $step';
  }

  @override
  String get cookExactTitle => 'Включить точный сигнал?';

  @override
  String get cookExactText =>
      'Когда телефон заблокирован, сигнал может опоздать. На следующей странице включите разрешение для Nush.';

  @override
  String get cookExactAllow => 'Разрешить';

  @override
  String get cookExactLater => 'Не сейчас';

  @override
  String get cookPrevious => 'Предыдущий шаг';

  @override
  String get cookNext => 'Следующий шаг';

  @override
  String get cookDone => 'Готово · в дневник';

  @override
  String get diaryTitle => 'Ваша тарелка';

  @override
  String get diaryAdd => 'Добавить';

  @override
  String get diaryWeek => 'Дни недели';

  @override
  String get diaryEaten => 'ккал';

  @override
  String diaryKcal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString ккал';
  }

  @override
  String get diaryEnergy => 'Энергия';

  @override
  String get diaryFiber => 'Клетчатка';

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

    return '$name: $amount, цель на день $goalString';
  }

  @override
  String get diaryMeals => 'Приёмы пищи';

  @override
  String diaryMealCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString записи',
      many: '$countString записей',
      few: '$countString записи',
      one: '$countString запись',
    );
    return '$_temp0';
  }

  @override
  String get diaryNoMeals => 'Записей о еде пока нет.';

  @override
  String diaryRemoveMeal(String dish) {
    return '$dish: удалить из дневника';
  }

  @override
  String get mealBreakfast => 'Завтрак';

  @override
  String get mealLunch => 'Обед';

  @override
  String get mealDinner => 'Ужин';

  @override
  String get mealSnack => 'Перекус';

  @override
  String get diaryLoading => 'Дневник загружается';

  @override
  String get diaryLoadError => 'Не удалось загрузить дневник.';

  @override
  String basketSummary(int count, int recipes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'продукта к покупке',
      many: 'продуктов к покупке',
      few: 'продукта к покупке',
      one: 'продукт к покупке',
    );
    String _temp1 = intl.Intl.pluralLogic(
      recipes,
      locale: localeName,
      other: ' · $recipes рецепта',
      many: ' · $recipes рецептов',
      few: ' · $recipes рецепта',
      one: ' · $recipes рецепт',
      zero: '',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get basketClear => 'Очистить корзину';

  @override
  String get basketClearTitle => 'Очистить корзину?';

  @override
  String get basketClearText =>
      'Все продукты из списка будут удалены, и добавленные вами тоже. То, что есть дома, останется.';

  @override
  String get basketToBuy => 'Купить';

  @override
  String get basketBoughtHint => 'Отметьте купленное';

  @override
  String get basketEstimates =>
      'Количество со знаком ≈ примерное. В магазине упаковка может быть другой.';

  @override
  String basketKeepAtHome(int count) {
    return 'Теперь дома · $count';
  }

  @override
  String basketNeeded(String amount) {
    return 'нужно $amount';
  }

  @override
  String buyPacks(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count упаковки',
      many: '$count упаковок',
      few: '$count упаковки',
      one: '$count упаковка',
    );
    return '$_temp0 · $size';
  }

  @override
  String buyJars(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count банки',
      many: '$count банок',
      few: '$count банки',
      one: '$count банка',
    );
    return '$_temp0 · $size';
  }

  @override
  String buyBottles(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бутылки',
      many: '$count бутылок',
      few: '$count бутылки',
      one: '$count бутылка',
    );
    return '$_temp0 · $size';
  }

  @override
  String get buyBunches => 'Пучком';

  @override
  String amountKilograms(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString кг';
  }

  @override
  String amountMillilitres(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString мл';
  }

  @override
  String amountLitres(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString л';
  }

  @override
  String get basketEmpty => 'Корзина пока пуста.';

  @override
  String get basketFindRecipe => 'Выбрать рецепт';

  @override
  String get basketLoading => 'Корзина загружается';

  @override
  String get basketLoadError => 'Не удалось загрузить корзину.';

  @override
  String basketWithCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта',
      many: '$count продуктов',
      few: '$count продукта',
      one: '$count продукт',
    );
    return 'Корзина, $_temp0';
  }

  @override
  String get profileCredits => 'Авторы фото';

  @override
  String get creditsIntro =>
      'Фото блюд взяты с Wikimedia Commons. Все они уменьшены для приложения.';

  @override
  String creditsAuthor(String author) {
    return 'Автор: $author';
  }

  @override
  String get creditsOriginal => 'Оригинал';

  @override
  String creditsOriginalLabel(String photo) {
    return '$photo: оригинал фото';
  }

  @override
  String creditsLicenseLabel(String photo, String license) {
    return '$photo: лицензия $license';
  }

  @override
  String get creditsLoading => 'Авторы фото загружаются';

  @override
  String get creditsLoadError => 'Не удалось загрузить авторов фото.';

  @override
  String get linkOpenError => 'Ссылка не открылась.';

  @override
  String get linkOpenErrorMore => 'Проверьте, есть ли на телефоне браузер.';

  @override
  String get sectionsTitle => 'Что приготовим?';

  @override
  String get sectionsForYou => 'Для тебя';

  @override
  String get sectionsTypes => 'Вид';

  @override
  String get sectionsKitchens => 'Кухня';

  @override
  String get sectionsAllKitchens => 'Все';

  @override
  String get sectionsAllKitchensTitle => 'Все кухни';

  @override
  String get kitchensOnly => 'Только эти';

  @override
  String get kitchensWithout => 'Без этих';

  @override
  String get kitchensNoneHint =>
      'Если ничего не выбрать, показываются все кухни.';

  @override
  String get seeAll => 'Смотреть все';

  @override
  String get discoverMore => 'Из этого раздела';

  @override
  String get swipeSave => 'В избранное';

  @override
  String get swipeSkip => 'Дальше';

  @override
  String get nextRecipe => 'Следующий рецепт';

  @override
  String get favoriteButton => 'В избранном';

  @override
  String get favorites => 'Избранное';

  @override
  String favoritesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рецепта',
      many: '$count рецептов',
      few: '$count рецепта',
      one: '$count рецепт',
      zero: 'Пока пусто',
    );
    return '$_temp0';
  }

  @override
  String get favoritesEmpty =>
      'Пока нет избранных рецептов. В разделе «Обзор» смахните карточку вправо.';

  @override
  String get pantry => 'Есть дома';

  @override
  String pantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта',
      many: '$count продуктов',
      few: '$count продукта',
      one: '$count продукт',
      zero: 'Пока пусто',
    );
    return '$_temp0';
  }

  @override
  String get pantryIntro =>
      'То, что есть дома, уже отмечено в рецептах и не попадает в корзину.';

  @override
  String get pantrySearch => 'Найти продукт';

  @override
  String get pantrySearchClear => 'Очистить поиск';

  @override
  String get pantryNotFound => 'Такого продукта нет.';

  @override
  String get pantryLoading => 'Продукты загружаются';

  @override
  String get pantryLoadError => 'Не удалось загрузить продукты.';

  @override
  String pantryMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не хватает $count продукта',
      many: 'Не хватает $count продуктов',
      few: 'Не хватает $count продуктов',
      one: 'Не хватает $count продукта',
      zero: 'Всё есть дома',
    );
    return '$_temp0';
  }

  @override
  String get pantryNotPicked =>
      'Выберите, что есть дома, и мы покажем, что из этого можно приготовить.';

  @override
  String get pantryNoMatch =>
      'Пока нет подходящих рецептов. Добавьте ещё продукты, которые есть дома.';

  @override
  String get pantryNoneReady =>
      'Пока нет рецепта, на который хватает всего. Те, где не хватает 1–2 продуктов, — в «Смотреть все».';

  @override
  String get pantryNothingReady =>
      'Пока нет рецепта, на который хватает всего.';

  @override
  String get pantryAlmostReady => 'Не хватает 1–2 продуктов';

  @override
  String pantryNoBasics(String names) {
    return 'Нет: $names';
  }

  @override
  String get pantryChoose => 'Выбрать продукты';

  @override
  String recipeKeepAtHome(int count) {
    return 'Запомнить · $count';
  }

  @override
  String recipeKeepAtHomeLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Запомнить, что $count продукта есть дома',
      many: 'Запомнить, что $count продуктов есть дома',
      few: 'Запомнить, что $count продукта есть дома',
      one: 'Запомнить, что $count продукт есть дома',
    );
    return '$_temp0';
  }

  @override
  String get recipeKeptAtHome => 'Сохранено.';

  @override
  String get recipeKeptAtHomeMore =>
      'В других рецептах они тоже будут отмечены. Список в профиле.';

  @override
  String get shareList => 'Поделиться списком';

  @override
  String get shareListWhatsApp => 'Поделиться в WhatsApp';

  @override
  String get shareListEstimates => '≈ примерное количество';

  @override
  String get shareListError => 'Не удалось поделиться списком.';

  @override
  String get shareListErrorMore => 'Попробуйте ещё раз чуть позже.';

  @override
  String get ownItemHint => 'Например: 2 лимона';

  @override
  String amountPacks(num amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: '$amountString упаковки',
      many: '$amountString упаковок',
      few: '$amountString упаковки',
      one: '$amountString упаковка',
    );
    return '$_temp0';
  }

  @override
  String get ownItemAdd => 'Добавить в список';

  @override
  String ownItemRemove(String item) {
    return '$item: удалить из списка';
  }

  @override
  String searchResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString рецепта',
      many: '$countString рецептов',
      few: '$countString рецепта',
      one: '$countString рецепт',
    );
    return '$_temp0';
  }

  @override
  String get searchNothingFound => 'Подходящих рецептов нет.';

  @override
  String get searchClearFilters => 'Сбросить фильтры';

  @override
  String get searchFilterCategory => 'Категория';

  @override
  String get searchFilterKitchen => 'Кухня';

  @override
  String get searchFilterCalories => 'Калории';

  @override
  String get searchFilterDiet => 'Диета';

  @override
  String searchMaxCalories(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'До $kcalString ккал';
  }

  @override
  String get dietHalal => 'Халяль';

  @override
  String get dietVegetarian => 'Вегетарианское';

  @override
  String get dietGlutenFree => 'Без глютена';

  @override
  String get account => 'Аккаунт';

  @override
  String get accountLogIn => 'Войти';

  @override
  String get accountPickName => 'Выбрать имя';

  @override
  String get signInIntro =>
      'С аккаунтом избранное, корзина, дневник и продукты дома будут на всех ваших телефонах. Nush работает и без него.';

  @override
  String get signInGoogle => 'Продолжить с Google';

  @override
  String get signInApple => 'Продолжить с Apple';

  @override
  String get signInOr => 'или по эл. почте';

  @override
  String get signUpTitle => 'Регистрация';

  @override
  String get signUpButton => 'Создать аккаунт';

  @override
  String get signInToSignUp => 'Нет аккаунта? Зарегистрируйся';

  @override
  String get signInToLogIn => 'Есть аккаунт? Войди';

  @override
  String get signInForgot => 'Не помнишь пароль?';

  @override
  String get forgotTitle => 'Сброс пароля';

  @override
  String get forgotIntro =>
      'Напиши свою почту, и мы пришлём ссылку для нового пароля.';

  @override
  String get forgotButton => 'Отправить ссылку';

  @override
  String get fieldEmail => 'Эл. почта';

  @override
  String get fieldPassword => 'Пароль';

  @override
  String get fieldNewPassword => 'Пароль, минимум 8 символов';

  @override
  String get passwordShow => 'Показать пароль';

  @override
  String get passwordHide => 'Скрыть пароль';

  @override
  String get emailSentTitle => 'Проверь почту';

  @override
  String emailSentText(String email) {
    return 'Мы отправили ссылку на $email. Открой её на этом телефоне.';
  }

  @override
  String get handleTitle => 'Выбери имя';

  @override
  String get handleIntro =>
      'Это имя будет только твоим: 3–20 строчных латинских букв, цифр или _. Начни с буквы.';

  @override
  String get handleHint => 'имя';

  @override
  String get handleSave => 'Сохранить';

  @override
  String get handleSavedMore => 'Аккаунт готов.';

  @override
  String get newPasswordTitle => 'Новый пароль';

  @override
  String get accountLogOut => 'Выйти из аккаунта';

  @override
  String get accountDelete => 'Удалить аккаунт';

  @override
  String get accountDeleteTitle => 'Удалить аккаунт?';

  @override
  String get accountDeleteText =>
      'Аккаунт и всё, что в нём сохранено, будут удалены навсегда. Избранное, корзина, дневник и продукты дома останутся на этом телефоне.';

  @override
  String get accountDeleted => 'Аккаунт удалён.';

  @override
  String get accountDeletedMore => 'Nush работает и без аккаунта.';

  @override
  String get cancel => 'Отмена';

  @override
  String get accountError => 'Не получилось.';

  @override
  String get problemBadEmail => 'Проверь адрес почты.';

  @override
  String get problemShortPassword => 'В пароле должно быть минимум 8 символов.';

  @override
  String get problemWrongLogin => 'Неверная почта или пароль.';

  @override
  String get problemNotConfirmed => 'Сначала открой ссылку из нашего письма.';

  @override
  String get problemEmailTaken => 'Аккаунт с этой почтой уже есть. Войди.';

  @override
  String get problemEmailNotAllowed =>
      'Мы пока не можем отправлять письма на этот адрес.';

  @override
  String get problemWeakPassword =>
      'Этот пароль легко угадать. Придумай другой.';

  @override
  String get problemSamePassword => 'Это старый пароль. Придумай новый.';

  @override
  String get problemBadHandle => 'Напиши 3–20 символов, начни с буквы.';

  @override
  String get problemHandleTaken => 'Это имя занято. Выбери другое.';

  @override
  String get problemTooMany => 'Слишком много попыток. Попробуй позже.';

  @override
  String get problemLinkExpired => 'Ссылка устарела. Запроси новую.';

  @override
  String get problemOffline => 'Нет интернета. Попробуй ещё раз.';

  @override
  String get problemUnknown => 'Что-то не получилось. Попробуй ещё раз.';

  @override
  String get goals => 'Цели на день';

  @override
  String get goalsIntro =>
      'Сколько вы хотите съедать за день. Рассчитайте по росту и весу или измените сами.';

  @override
  String get goalsCalculate => 'Рассчитать для меня';

  @override
  String get goalsReset => 'Вернуть стандартные цели';

  @override
  String get goalCalories => 'Калории';

  @override
  String get gramsUnit => 'г';

  @override
  String goalLess(String name) {
    return '$name: уменьшить';
  }

  @override
  String goalMore(String name) {
    return '$name: увеличить';
  }

  @override
  String get bodyTitle => 'Настройте под себя, если хотите';

  @override
  String get bodyIntro =>
      'Это необязательно: в Nush есть блюда на любой вкус. Если хотите, посчитаем, сколько калорий вам нужно в день. Ответы остаются только на этом телефоне.';

  @override
  String get bodySex => 'Пол';

  @override
  String get bodyFemale => 'Женский';

  @override
  String get bodyMale => 'Мужской';

  @override
  String get bodyAge => 'Возраст';

  @override
  String get bodyYears => 'лет';

  @override
  String get bodyHeight => 'Рост';

  @override
  String get bodyCm => 'см';

  @override
  String get bodyWeight => 'Вес';

  @override
  String get bodyKg => 'кг';

  @override
  String get bodyActivity => 'Как часто вы занимаетесь спортом?';

  @override
  String get activityNone => 'Не занимаюсь';

  @override
  String get activityNoneMore => 'Почти весь день сижу';

  @override
  String get activitySome => '1–2 раза в неделю';

  @override
  String get activitySomeMore => 'Зал, бег, футбол: около часа';

  @override
  String get activityRegular => '3–4 раза в неделю';

  @override
  String get activityDaily => '5–7 раз в неделю';

  @override
  String get activityHard => 'Тяжёлый физический труд';

  @override
  String get activityHardMore => 'Или две тренировки в день';

  @override
  String get healthyOnly => 'Только полезные блюда';

  @override
  String get healthyOnlyMore =>
      'Блюда, где много овощей. Если в блюде много соли, сахара или жира, это указано в рецепте. Соль, которую добавите сами, не учтена';

  @override
  String get bodyAim => 'Цель';

  @override
  String get aimLose => 'Похудеть';

  @override
  String aimLoseMore(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Дефицит: до $kcalString ккал в день меньше';
  }

  @override
  String get aimKeep => 'Сохранить вес';

  @override
  String get aimKeepMore => 'Столько, сколько вы тратите';

  @override
  String get aimGain => 'Набрать вес';

  @override
  String aimGainMore(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Профицит: на $kcalString ккал в день больше';
  }

  @override
  String bodyResult(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈ $kcalString ккал в день';
  }

  @override
  String bodyMaintenance(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Чтобы сохранить вес: ≈ $kcalString ккал';
  }

  @override
  String get bodyUnderweight =>
      'Ваш вес ниже нормы для роста, поэтому дефицит мы не предлагаем.';

  @override
  String get bodyProblem =>
      'Ответьте на все вопросы. Возраст 18–80, рост 120–230 см, вес 35–250 кг.';

  @override
  String get bodySave => 'Установить мои цели';

  @override
  String get bodySkip => 'Не сейчас';

  @override
  String get bodyNote =>
      'Это приблизительный расчёт по формуле Миффлина — Сан Жеора, а не совет врача. При беременности, кормлении грудью или болезни сначала поговорите с врачом.';

  @override
  String get goalNotices => 'Уведомления о цели';

  @override
  String get goalNoticesMore =>
      'Если цель превышена или вечером ещё не достигнута';

  @override
  String get goalPassedTitle => 'Цель на день превышена';

  @override
  String goalPassedBody(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Сегодня $eatenString ккал при цели $goalString. Один день ничего не испортит.';
  }

  @override
  String goalShortTitle(int left) {
    final intl.NumberFormat leftNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String leftString = leftNumberFormat.format(left);

    return 'До цели осталось $leftString ккал';
  }

  @override
  String get goalShortBody => 'Если что-то не записали, добавьте в дневник.';

  @override
  String get goalEmptyTitle => 'Что вы сегодня ели?';

  @override
  String get goalEmptyBody =>
      'Запишите в дневник и узнайте, сколько осталось до цели.';

  @override
  String get jokeMeatTitle1 => 'Колбаса, да? 👀';

  @override
  String get jokeMeatBody1 => 'Ладно, считайте, что никто не видел.';

  @override
  String get jokeMeatTitle2 => 'Колбаса поймана 😄';

  @override
  String get jokeMeatBody2 => 'В следующий раз курица, договорились?';

  @override
  String get jokeSaltTitle1 => 'Как солоно!';

  @override
  String get jokeSaltBody1 => 'Не забудьте попить воды 💧';

  @override
  String get jokeSaltTitle2 => 'Кто сюда столько соли насыпал? 😅';

  @override
  String get jokeSaltBody2 => 'Выпейте стакан воды.';

  @override
  String get jokeSaltTitle3 => 'Соли вышло многовато.';

  @override
  String get jokeSaltBody3 => 'Держите воду поближе 💧';

  @override
  String get jokeFatTitle1 => 'Вкусно было, да? 😋';

  @override
  String get jokeFatBody1 => 'Теперь что-нибудь полегче.';

  @override
  String jokeFatTitle2(String dish) {
    return '$dish 1 : 0 Салат ⚽';
  }

  @override
  String get jokeFatBody2 => 'Сравняйте счёт в следующий раз.';

  @override
  String get jokeSugarTitle1 => 'Сладко получилось 🍰';

  @override
  String get jokeSugarBody1 => 'Дальше фрукты, договорились?';

  @override
  String get jokeSugarTitle2 => 'С таким десертом чаю сахар не нужен 😄';

  @override
  String get jokeGreensTitle1 => 'А где же салат? 🥗';

  @override
  String get jokeGreensTitle2 => 'Вкусно, спору нет.';

  @override
  String get jokeGreensBody2 => 'Но и огурчик нарежьте 🥒';

  @override
  String goalWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недель в цели',
      few: '$count недели в цели',
      one: '$count неделя в цели',
    );
    return '$_temp0';
  }

  @override
  String get dayReached => 'цель выполнена';

  @override
  String get dayMissed => 'мимо цели';

  @override
  String dayNoteReached(int eaten, int goal) {
    final intl.NumberFormat eatenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String eatenString = eatenNumberFormat.format(eaten);
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return 'Цель выполнена: $eatenString / $goalString ккал';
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

    return 'Больше цели: $eatenString / $goalString ккал';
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

    return 'Меньше цели: $eatenString / $goalString ккал';
  }

  @override
  String get dayLegendReached => 'цель выполнена';

  @override
  String get dayLegendMissed => 'мимо цели';

  @override
  String noteSalt(String grams) {
    return 'Много соли: $grams г на порцию';
  }

  @override
  String noteSaturates(String grams) {
    return 'Много насыщенных жиров: $grams г на порцию';
  }

  @override
  String noteLess(String what) {
    return 'Чтобы блюдо было полезнее, можно уменьшить: $what';
  }

  @override
  String noteSugar(String grams) {
    return 'Много сахара: $grams г на порцию';
  }

  @override
  String get diaryAddTitle => 'Что добавим?';

  @override
  String get diaryAddRecipes => 'Из рецептов';

  @override
  String get diaryAddRecipesText => 'Выбери блюдо в разделе «Открыть»';

  @override
  String get diaryAddSnack => 'Перекус';

  @override
  String get diaryAddSnackText => 'Орехи, фрукты, сухофрукты и другое';

  @override
  String get diaryAddOwn => 'Своё блюдо';

  @override
  String get diaryAddOwnText => 'Собери из ингредиентов';

  @override
  String get ownMealsTitle => 'Мои блюда';

  @override
  String ownMealHide(String meal) {
    return '$meal: убрать из списка';
  }

  @override
  String ownMealPerServing(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString ккал · 1 порция';
  }

  @override
  String ownMealPerServingApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString ккал · 1 порция';
  }

  @override
  String ownMealLogOne(String meal) {
    return '$meal: записать 1 порцию в дневник';
  }

  @override
  String diaryKcalApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString ккал';
  }

  @override
  String diaryOwnSlot(String slot) {
    return '$slot · Своё блюдо';
  }

  @override
  String get ownMealTitleLight => 'Своё';

  @override
  String get ownMealTitleBold => 'блюдо';

  @override
  String get ownMealName => 'Название блюда';

  @override
  String get ownMealNameHint => 'Например, утренняя овсянка';

  @override
  String get approxSign => '≈';

  @override
  String approxBefore(String text) {
    return '≈ $text';
  }

  @override
  String get ownMealKcalServing => 'ккал · в 1 порции';

  @override
  String ownMealGrams(int grams) {
    return '$grams г';
  }

  @override
  String get ownMealServings => 'Сколько порций выходит';

  @override
  String ownMealTotal(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Всего $kcalString ккал';
  }

  @override
  String ownMealTotalApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Всего ≈$kcalString ккал';
  }

  @override
  String ownMealServingsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'порций',
      few: 'порции',
      one: 'порция',
    );
    return '$_temp0';
  }

  @override
  String get ownMealServingsLess => 'На порцию меньше';

  @override
  String get ownMealServingsMore => 'На порцию больше';

  @override
  String get ownMealIngredients => 'Ингредиенты';

  @override
  String ownMealChangeAmount(String ingredient, String amount) {
    return '$ingredient, $amount. Изменить количество';
  }

  @override
  String ownMealApproxName(String ingredient) {
    return '$ingredient ≈';
  }

  @override
  String ownMealRemoveIngredient(String ingredient) {
    return '$ingredient: убрать из блюда';
  }

  @override
  String ownMealApproxNote(String ingredients) {
    return '≈ $ingredients: в USDA нет данных, взяты значения похожего продукта.';
  }

  @override
  String get ownMealAddIngredient => 'Добавить ингредиент';

  @override
  String ownMealPer100g(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString ккал / 100 г';
  }

  @override
  String ownMealPer100gApprox(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '≈$kcalString ккал / 100 г';
  }

  @override
  String get ownMealSearch => 'Найти ингредиент';

  @override
  String get ownMealNotFound => 'Такой ингредиент не найден.';

  @override
  String get ingredientMissing => 'Нет в списке?';

  @override
  String get ingredientRequestTitle => 'Какого продукта не хватает?';

  @override
  String get ingredientRequestName => 'Название продукта';

  @override
  String get ingredientRequestSent =>
      'Мы посмотрим, можно ли добавить его в список.';

  @override
  String get ingredientRequestFailed => 'Название не отправлено';

  @override
  String get ownMealAmountLess => 'Меньше';

  @override
  String get ownMealAmountMore => 'Больше';

  @override
  String get ownMealAmountDone => 'Готово';

  @override
  String ownMealUnitWeighs(String unit, int grams) {
    return '1 $unit ≈ $grams г';
  }

  @override
  String ownMealAmountNumbers(int kcal, int protein, int carbs, int fat) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return '$kcalString ккал · белки $protein г · углев. $carbs г · жиры $fat г';
  }

  @override
  String get unitShortGram => 'г';

  @override
  String get unitShortPiece => 'шт.';

  @override
  String get unitShortSheet => 'лист.';

  @override
  String get unitShortTablespoon => 'ст. л.';

  @override
  String get unitShortClove => 'зуб.';

  @override
  String get ownMealProblem =>
      'Дай блюду название и добавь хотя бы один ингредиент.';

  @override
  String get ownMealLog => 'Добавить в дневник';

  @override
  String get ownMealSave => 'Сохранить';

  @override
  String get ownMealLoadFailed =>
      'Ингредиенты не загрузились. Подключись к интернету и открой снова.';

  @override
  String diaryPlanSlot(String slot) {
    return '$slot · План';
  }

  @override
  String get diaryHasPlan => 'есть план';

  @override
  String get diaryWeekBack => 'Прошлая неделя';

  @override
  String get diaryWeekAhead => 'Следующая неделя';

  @override
  String get diaryPlanTotal => 'План на день';

  @override
  String diaryPlanGoal(int goal) {
    final intl.NumberFormat goalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String goalString = goalNumberFormat.format(goal);

    return '/ $goalString ккал';
  }

  @override
  String get diaryAddPlan => 'В план';

  @override
  String diaryAddPlanTitle(String day) {
    return 'План: $day';
  }

  @override
  String get diaryPlans => 'План';

  @override
  String diaryPlanCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString блюд',
      few: '$countString блюда',
      one: '$countString блюдо',
    );
    return '$_temp0';
  }

  @override
  String get diaryNoPlans => 'Плана пока нет. Добавьте блюдо кнопкой «В план».';

  @override
  String get diaryAteIt => 'Съедено';

  @override
  String diaryAteItLabel(String dish) {
    return 'Отметить «$dish» как съеденное';
  }

  @override
  String diaryRemovePlan(String dish) {
    return 'Убрать «$dish» из плана';
  }

  @override
  String get planSheetTitle => 'Добавить в план';

  @override
  String get planSheetButton => 'Добавить в план';

  @override
  String get planToday => 'Сегодня';

  @override
  String get recipePlan => 'Добавить в план';

  @override
  String get planAdded => 'Добавлено в план';

  @override
  String planAddedWhen(String day, String slot) {
    return '$day, $slot';
  }

  @override
  String get categoryGoals => 'Под мою цель';

  @override
  String goalsLeft(int kcal, int protein) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);
    final intl.NumberFormat proteinNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String proteinString = proteinNumberFormat.format(protein);

    return 'Осталось на сегодня: $kcalString ккал · $proteinString г белка';
  }

  @override
  String get goalsDayDone =>
      'Цель по калориям на сегодня достигнута. Завтра будут новые идеи.';

  @override
  String goalsNoneFit(int kcal) {
    final intl.NumberFormat kcalNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String kcalString = kcalNumberFormat.format(kcal);

    return 'Нет блюда, которое уложится в оставшиеся $kcalString ккал.';
  }

  @override
  String get planToBasketTitle => 'Для блюд из плана';

  @override
  String planToBasketText(int dishes, int items) {
    final intl.NumberFormat dishesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String dishesString = dishesNumberFormat.format(dishes);
    final intl.NumberFormat itemsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String itemsString = itemsNumberFormat.format(items);

    String _temp0 = intl.Intl.pluralLogic(
      dishes,
      locale: localeName,
      other: '$dishesString блюд',
      few: '$dishesString блюда',
      one: '$dishesString блюдо',
    );
    String _temp1 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$itemsString продуктов',
      few: '$itemsString продукта',
      one: '$itemsString продукт',
    );
    return '$_temp0 · нужно $_temp1';
  }

  @override
  String get planToBasketAdd => 'В корзину';

  @override
  String get storyCooked => 'Приготовлено';

  @override
  String storyCookedDate(String date) {
    return 'Приготовлено дома · $date';
  }

  @override
  String get storyMinutes => 'мин';

  @override
  String get storyKcalPerServing => 'ккал / порция';

  @override
  String get storyProtein => 'белок';

  @override
  String get shareDoneTitle => 'Приятного аппетита!';

  @override
  String shareDoneSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово · $count шагов',
      few: 'Готово · $count шага',
      one: 'Готово · $count шаг',
    );
    return '$_temp0';
  }

  @override
  String get shareTitleStart => 'Поделиться ';

  @override
  String get shareTitleEnd => 'в Stories';

  @override
  String get shareInstagram => 'Instagram Story';

  @override
  String get shareOtherApp => 'Другое приложение';

  @override
  String get shareSave => 'Сохранить фото';

  @override
  String get shareSavedTitle => 'Фото сохранено';

  @override
  String get shareSavedText => 'Оно в галерее.';

  @override
  String get shareFailedTitle => 'Не получилось';

  @override
  String get shareFailedText => 'Попробуй ещё раз чуть позже.';

  @override
  String get shareClose => 'Закрыть';

  @override
  String sharePreview(String dish) {
    return 'Карточка для Stories: $dish';
  }

  @override
  String get shareOwnPhoto => 'Снять своё фото';

  @override
  String get shareRecipePhoto => 'Вернуть фото рецепта';

  @override
  String get shareCameraTitle => 'Камера не открылась';

  @override
  String get shareCameraText =>
      'Разреши Nush доступ к камере в настройках телефона.';

  @override
  String get shareDay => 'Поделиться итогом';

  @override
  String get shareRecipe => 'Поделиться рецептом';

  @override
  String get shareShowCalories => 'Показать калории';

  @override
  String get shareShowCaloriesMore =>
      'Без них на карточке останется только белок.';

  @override
  String get storyToday => 'Сегодня';

  @override
  String get storyDayResult => 'Итог дня';

  @override
  String get storyCalories => 'Калории';

  @override
  String get storyProteinName => 'Белок';

  @override
  String storyCaloriesGoal(String goal) {
    return ' / $goal ккал';
  }

  @override
  String storyProteinGoal(int goal) {
    return ' / $goal г';
  }

  @override
  String storyProteinReached(int goal) {
    return ' / $goal г, цель достигнута';
  }

  @override
  String storyMeal(String slot, int grams) {
    return '$slot · $grams г';
  }

  @override
  String get storyTryStart => 'Это стоит';

  @override
  String get storyTryEnd => 'попробовать';

  @override
  String storyRecipeNumbers(int kcal, int protein) {
    return '$kcal ккал · $protein г белка';
  }

  @override
  String get storyOpenRecipe => 'Открой рецепт в Nush';

  @override
  String get storyProteinEaten => 'белка';

  @override
  String get plusMark => 'Plus';

  @override
  String get diaryAddPhoto => 'Сфотографировать';

  @override
  String get diaryAddPhotoText => 'ИИ узнаёт блюдо, калории считает Nush';

  @override
  String get aiPhotoTake => 'Сфотографировать';

  @override
  String get aiPhotoPrivacy =>
      'Фото отправляется в ИИ-сервис Google, и Google может использовать его для улучшения своих продуктов. Nush фото не хранит. Не снимайте людей и документы.';

  @override
  String get platePhotoLight => 'Фото';

  @override
  String get platePhotoBold => 'тарелки';

  @override
  String get platePhotoHintWhole => 'Снимайте тарелку целиком, немного сверху.';

  @override
  String get platePhotoHintGuess =>
      'ИИ прикидывает блюдо и граммы. Вы исправляете и подтверждаете.';

  @override
  String get platePhotoHintKcal => 'Калории всегда считаются по таблице Nush.';

  @override
  String get platePhotoLooking => 'Смотрю на тарелку';

  @override
  String get platePhotoManual => 'Добавить вручную';

  @override
  String get platePhotoFoundLight => 'Нашлось';

  @override
  String get platePhotoFoundBold => 'на фото';

  @override
  String get ourPortion => 'Наша 1 порция';

  @override
  String get fixResult => 'Исправить результат';

  @override
  String get fixResultTitle => 'Что не так?';

  @override
  String get fixResultHint => 'Например: соуса нет, есть йогурт.';

  @override
  String get fixResultSend => 'Отправить';

  @override
  String get fixResultLooking => 'Исправляю…';

  @override
  String get platePortion => 'Сколько вы съели';

  @override
  String get platePortionNote => 'Порция оценена по фото';

  @override
  String get platePortionLess => 'На полпорции меньше';

  @override
  String get platePortionMore => 'На полпорции больше';

  @override
  String get plateMissingTitle => 'Этого нет в нашем списке';

  @override
  String get plateMissingNote =>
      'В калории это не входит. Замену можно выбрать и добавить самому.';

  @override
  String get plateMissingContinue => 'Продолжить';

  @override
  String get todayRow => 'Подобрано на сегодня';

  @override
  String get todayRowText => '3 блюда по вашей цели и запасам';

  @override
  String get todayLight => 'Сегодня';

  @override
  String get todayBold => 'для вас';

  @override
  String get todayNote =>
      'Подобрано по дневной цели, продуктам, которые пора использовать, и тому, что вы ели.';

  @override
  String get todayFreeNote =>
      'Одна подборка в день бесплатно. В Nush Plus больше.';

  @override
  String get todayAnother => 'Другие 3 блюда';

  @override
  String get todayEmpty => 'Мы не нашли подходящий рецепт.';

  @override
  String get todayWant => 'Хочу это блюдо';

  @override
  String get todayFailed => 'Рецепты не загрузились.';

  @override
  String get todayRetry => 'Повторить';

  @override
  String get dishRequestTitle => 'Какое блюдо вы хотите?';

  @override
  String get dishRequestName => 'Название блюда';

  @override
  String get dishRequestSentTitle => 'Отправлено';

  @override
  String get dishRequestSentText => 'Мы получили вашу просьбу и проверим её.';

  @override
  String get fridgePhoto => 'Фото холодильника';

  @override
  String get fridgePhotoText => 'ИИ узнаёт продукты, вы подтверждаете';

  @override
  String get fridgePhotoLight => 'Фото';

  @override
  String get fridgePhotoBold => 'холодильника';

  @override
  String get fridgePhotoHintNear =>
      'Снимайте полки вблизи и при хорошем свете.';

  @override
  String get fridgePhotoHintGuess =>
      'ИИ записывает продукты, которые видит. Вы убираете лишнее.';

  @override
  String get fridgePhotoLooking => 'Смотрю на полки';

  @override
  String get fridgeFoundLight => 'В холодильнике';

  @override
  String get fridgeFoundBold => 'есть это';

  @override
  String get fridgeFoundNote =>
      'То, чего нет на фото, не удаляется. Полки и дверцу можно снять отдельно.';

  @override
  String fridgeAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавить $count продукта',
      many: 'Добавить $count продуктов',
      few: 'Добавить $count продукта',
      one: 'Добавить $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get fridgeAddedTitle => 'Добавлено';

  @override
  String fridgeAddedText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта теперь в списке «Есть дома».',
      many: '$count продуктов теперь в списке «Есть дома».',
      few: '$count продукта теперь в списке «Есть дома».',
      one: '$count продукт теперь в списке «Есть дома».',
    );
    return '$_temp0';
  }

  @override
  String get aiLimitTitle => 'Лимит на сегодня исчерпан';

  @override
  String get aiLimitText => 'ИИ снова ответит завтра. Всё остальное работает.';

  @override
  String get aiNotFoundTitle => 'Еды не видно';

  @override
  String get aiNotFoundText => 'Снимите ближе и при хорошем свете.';

  @override
  String get aiBusyTitle => 'ИИ сейчас не отвечает';

  @override
  String get aiBusyText => 'Попробуйте ещё раз чуть позже.';

  @override
  String get aiNotAllowedTitle => 'Это пока недоступно';

  @override
  String get aiNotAllowedText =>
      'Эта функция в вашем аккаунте ещё не включена.';

  @override
  String get aiOfflineTitle => 'Нет интернета';

  @override
  String get aiOfflineText => 'Подключитесь к интернету и попробуйте снова.';

  @override
  String get macroCarbsShort => 'Углев.';

  @override
  String get weekMenuTitle => 'Меню на неделю';

  @override
  String get weekMenuText =>
      'Подберём блюда на 7 дней под вашу цель и соберём покупки в корзину.';

  @override
  String get weekMenuStart => 'Составить';

  @override
  String weekMenuFor(String days, String kcal) {
    return '$days · $kcal ккал в день';
  }

  @override
  String get weekMenuAllDishes => 'Всё';

  @override
  String get weekMenuCookAhead => 'Готовьте один раз, ешьте два дня';

  @override
  String get weekMenuCookAheadMore => 'Ужин станет обедом на завтра';

  @override
  String get weekMenuNoRepeats => 'Без повторов';

  @override
  String get weekMenuNoRepeatsMore =>
      'Каждое блюдо выбирается один раз, если их хватает';

  @override
  String get weekMenuPantry => 'Из того, что есть дома';

  @override
  String weekMenuPantryMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сначала блюда из $count продуктов, которые есть дома',
      one: 'Сначала блюда из $count продукта, который есть дома',
    );
    return '$_temp0';
  }

  @override
  String get weekMenuPantryEmpty => 'Сначала отметьте, что есть дома';

  @override
  String get weekMenuKeeps =>
      'То, что вы уже запланировали, останется: заполним только пустые места.';

  @override
  String get weekMenuBuild => 'Составить меню';

  @override
  String get weekMenuHeadlineStart => 'Ваше меню';

  @override
  String get weekMenuHeadlineEnd => 'на неделю';

  @override
  String get weekMenuOther => 'Другой вариант';

  @override
  String get weekMenuKcal => 'ккал в день';

  @override
  String weekMenuGrams(int grams) {
    return '$grams г';
  }

  @override
  String get weekMenuProtein => 'белка в день';

  @override
  String get weekMenuDishes => 'разных блюд';

  @override
  String weekMenuReady(String slot) {
    return '$slot · готов со вчера';
  }

  @override
  String mealServings(num count, String servings) {
    return '$servings порц.';
  }

  @override
  String weekMenuSwap(String dish) {
    return '$dish: заменить';
  }

  @override
  String get weekMenuSave => 'Добавить в план и корзину';

  @override
  String get weekMenuSavePlan => 'Добавить только в план';

  @override
  String get weekMenuSaved => 'Меню в плане';

  @override
  String weekMenuSavedBasket(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продуктов добавлено в корзину',
      few: '$count продукта добавлено в корзину',
      one: '$count продукт добавлен в корзину',
      zero: 'Покупать ничего нового не нужно',
    );
    return '$_temp0';
  }

  @override
  String get weekMenuSavedPlan => 'Блюда в Дневнике, каждое на свой день';

  @override
  String get weekMenuNothing =>
      'Под эти условия блюд не нашлось. Вернитесь и измените выбор.';

  @override
  String get weekMenuError => 'Не удалось составить меню.';

  @override
  String get ownRecipes => 'Мои рецепты';

  @override
  String get ownRecipesLight => 'Мои';

  @override
  String get ownRecipesBold => 'рецепты';

  @override
  String get ownRecipesPrivate => 'Их видите только вы';

  @override
  String get ownRecipesEmpty =>
      'У вас пока нет своих рецептов. Начните с блюда, которое готовите дома.';

  @override
  String get ownRecipeNew => 'Новый рецепт';

  @override
  String get ownRecipeDraft => 'Черновик';

  @override
  String get ownRecipeNoName => 'Рецепт без названия';

  @override
  String get ownRecipeNewLight => 'Новый';

  @override
  String get ownRecipeNewBold => 'рецепт';

  @override
  String get ownRecipeEditLight => 'Изменить';

  @override
  String get ownRecipeEditBold => 'рецепт';

  @override
  String get ownRecipeEdit => 'Изменить рецепт';

  @override
  String get ownRecipePhotoAdd => 'Добавить фото';

  @override
  String get ownRecipePhotoChange => 'Изменить';

  @override
  String get ownRecipePhotoChangeLabel => 'Изменить фото';

  @override
  String get ownRecipePhotoTitle => 'Фото блюда';

  @override
  String get ownRecipePhotoCamera => 'Сделать фото';

  @override
  String get ownRecipePhotoCameraMore => 'Камерой, сейчас';

  @override
  String get ownRecipePhotoGallery => 'Выбрать из галереи';

  @override
  String get ownRecipePhotoGalleryMore => 'Из готовых снимков';

  @override
  String get ownRecipePhotoFailed => 'Фото не открылось';

  @override
  String get ownRecipePhotoFailedMore =>
      'Проверьте разрешение для Nush в настройках телефона или выберите другое фото.';

  @override
  String get ownRecipeName => 'Название рецепта';

  @override
  String get ownRecipeNameHint => 'Например, бабушкины кутабы';

  @override
  String get ownRecipeKitchen => 'Кухня';

  @override
  String get ownRecipeKitchenOther => 'Другая';

  @override
  String get ownRecipeCategory => 'Тип';

  @override
  String get ownRecipeOptional => 'по желанию';

  @override
  String get ownRecipeCategorySoup => 'Суп';

  @override
  String get ownRecipeDifficulty => 'Сложность';

  @override
  String get ownRecipeTime => 'Время приготовления';

  @override
  String get ownRecipeMinutes => 'мин';

  @override
  String get ownRecipeTimeLess => 'Меньше времени';

  @override
  String get ownRecipeTimeMore => 'Больше времени';

  @override
  String get ownRecipeSteps => 'Приготовление';

  @override
  String get ownRecipeAddStep => 'Добавить шаг';

  @override
  String get ownRecipeMoveStep => 'Переместить шаг';

  @override
  String get ownRecipeStepText => 'Что нужно сделать?';

  @override
  String get ownRecipeTimer => 'Таймер';

  @override
  String get ownRecipeTimerMore => 'Сам отсчитает время, когда будете готовить';

  @override
  String get ownRecipeTimerNone => 'нет';

  @override
  String get ownRecipeProblem =>
      'Назовите рецепт и добавьте хотя бы один ингредиент и один шаг.';

  @override
  String get ownRecipeDraftSaved => 'Черновик сохранён';

  @override
  String get ownRecipeDraftSavedMore =>
      'Продолжить можно в разделе «Мои рецепты».';

  @override
  String get ownRecipeSaveFailed => 'Рецепт не сохранился';

  @override
  String get ownRecipeLeaveTitle => 'Изменения не сохранены';

  @override
  String get ownRecipeLeaveText => 'Если выйти, рецепт останется прежним.';

  @override
  String get ownRecipeStay => 'Продолжить';

  @override
  String get ownRecipeLeave => 'Выйти без сохранения';

  @override
  String get ownRecipeDelete => 'Удалить рецепт';

  @override
  String get ownRecipeDeleteTitle => 'Удалить рецепт?';

  @override
  String get ownRecipeDeleteText =>
      'Рецепт и фото будут удалены. Прошлые записи в дневнике останутся.';

  @override
  String ownRecipeStepNumber(int step) {
    return 'Шаг $step';
  }

  @override
  String ownRecipeStepTimer(int minutes) {
    return '$minutes мин';
  }

  @override
  String ownRecipeRemoveStep(int step) {
    return 'Удалить шаг $step';
  }

  @override
  String get categoryFriends => 'От друзей';

  @override
  String get friends => 'Друзья';

  @override
  String get friendsDetail => 'Подписки и профиль';

  @override
  String get friendsLight => 'Найдите';

  @override
  String get friendsBold => 'друзей';

  @override
  String get friendsSearch => 'Имя или @имя';

  @override
  String get friendsFollowing => 'Подписки';

  @override
  String get friendsFollowers => 'Подписчики';

  @override
  String get friendsBlocked => 'Заблокированные';

  @override
  String get friendsNobodyFollowing =>
      'Вы пока ни на кого не подписаны. Найдите друга по имени выше.';

  @override
  String get friendsNobodyFollowers =>
      'На вас пока никто не подписан. Скажите друзьям своё @имя.';

  @override
  String get friendsNobodyBlocked => 'Вы никого не заблокировали.';

  @override
  String get friendsNobodyFound => 'Никого не нашли.';

  @override
  String get friendsLoadFailed =>
      'Не загрузилось. Проверьте интернет и попробуйте снова.';

  @override
  String get friendsMyProfile => 'Мой профиль';

  @override
  String get friendsNeedAccount =>
      'Чтобы подписываться на друзей, нужны аккаунт и @имя.';

  @override
  String get friendsFind => 'Найти друзей';

  @override
  String get friendsDeckNobody =>
      'Вы пока ни на кого не подписаны. Здесь появятся рецепты тех, на кого вы подпишетесь.';

  @override
  String get friendsDeckEmpty =>
      'Те, на кого вы подписаны, ещё не поделились рецептами.';

  @override
  String get follow => 'Подписаться';

  @override
  String get following => 'Вы подписаны';

  @override
  String followLabel(String name) {
    return 'Подписаться: $name';
  }

  @override
  String get communityFailed => 'Не получилось.';

  @override
  String get communityFailedMore => 'Проверьте интернет и попробуйте снова.';

  @override
  String get authorRecipes => 'Рецепты';

  @override
  String get authorFollowers => 'Подписчики';

  @override
  String get authorRecipesTitle => 'Рецепты';

  @override
  String get authorFollowToSee => 'Подпишитесь, чтобы увидеть рецепты.';

  @override
  String get authorNoRecipes => 'Пока нет общих рецептов.';

  @override
  String get authorNoOwnRecipes =>
      'Вы ещё не поделились рецептами. Откройте свой рецепт и в «Кто видит» выберите «Подписчики».';

  @override
  String get authorNotFound => 'Профиль не найден.';

  @override
  String get authorMore => 'Ещё';

  @override
  String get authorBlock => 'Заблокировать';

  @override
  String get authorUnblock => 'Разблокировать';

  @override
  String get authorBlockText =>
      'Вы больше не будете подписаны друг на друга и не увидите рецепты друг друга. Мы не сообщим об этом.';

  @override
  String get authorBlocked => 'Заблокировано.';

  @override
  String get authorBlockedMore => 'Разблокировать можно на странице «Друзья».';

  @override
  String get profileEdit => 'Изменить профиль';

  @override
  String get profileName => 'Ваше имя';

  @override
  String get profileNameHint => 'Как вас знают друзья?';

  @override
  String get profileBio => 'О себе';

  @override
  String get profileBioHint => 'Например, готовлю по бабушкиным рецептам';

  @override
  String get profilePublicNote => 'Имя, фото и этот текст видны всем в Nush.';

  @override
  String get profileSave => 'Сохранить';

  @override
  String get avatarTitle => 'Фото профиля';

  @override
  String get avatarAdd => 'Добавить фото профиля';

  @override
  String get avatarChange => 'Изменить фото профиля';

  @override
  String get avatarRemove => 'Удалить фото';

  @override
  String get avatarRemoveMore => 'Останется первая буква имени';

  @override
  String get avatarFailed => 'Фото не сохранилось.';

  @override
  String get ownRecipeAudience => 'Кто видит';

  @override
  String get ownRecipeOnlyMe => 'Только я';

  @override
  String get ownRecipeFollowers => 'Подписчики';

  @override
  String get ownRecipeFollowersNote =>
      'Увидят все ваши подписчики. Подписаться может любой.';

  @override
  String get ownRecipeNeedsPhoto => 'Чтобы поделиться, добавьте фото блюда.';

  @override
  String ownRecipesShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Другие видят $count рецепта',
      many: 'Другие видят $count рецептов',
      few: 'Другие видят $count рецепта',
      one: 'Другие видят $count рецепт',
    );
    return '$_temp0';
  }

  @override
  String get sharedJustNow => 'только что';

  @override
  String sharedMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты назад',
      many: '$count минут назад',
      few: '$count минуты назад',
      one: '$count минуту назад',
    );
    return '$_temp0';
  }

  @override
  String sharedHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа назад',
      many: '$count часов назад',
      few: '$count часа назад',
      one: '$count час назад',
    );
    return '$_temp0';
  }

  @override
  String sharedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня назад',
      many: '$count дней назад',
      few: '$count дня назад',
      one: '$count день назад',
    );
    return '$_temp0';
  }

  @override
  String friendCardLine(String handle, String when) {
    return '@$handle · $when';
  }

  @override
  String get report => 'Пожаловаться';

  @override
  String get reportTitle => 'Что не так?';

  @override
  String get reportNotFood => 'Это не еда';

  @override
  String get reportOffensive => 'Оскорбительно или непристойно';

  @override
  String get reportSpam => 'Спам или реклама';

  @override
  String get reportStolenPhoto => 'Чужое фото';

  @override
  String get reportNoteHint => 'Можно коротко объяснить';

  @override
  String get reportThanks => 'Спасибо, мы проверим.';

  @override
  String get reportThanksMore => 'Этот рецепт вы больше не увидите.';

  @override
  String get reportProfileThanksMore =>
      'Мы также заблокировали этого человека.';

  @override
  String get reportProfileText =>
      'Вы сообщите нам и заблокируете этого человека. Мы не говорим, кто пожаловался.';

  @override
  String get hiddenWords => 'Скрыто: есть недопустимое слово';

  @override
  String get hiddenReports => 'Скрыто: проверяем жалобы';

  @override
  String get hiddenRemoved => 'Скрыто: нарушает правила';

  @override
  String get hiddenWordsMore =>
      'Другие этого не видят: есть недопустимое слово. Измените его, и всё снова появится.';

  @override
  String get hiddenReportsMore =>
      'Несколько человек пожаловались. Пока мы не проверим, другие этого не видят.';

  @override
  String get hiddenRemovedMore =>
      'Мы проверили: это нарушает правила, и другие этого не видят.';

  @override
  String get profileBadWords => 'Здесь есть недопустимое слово. Измените его.';

  @override
  String get ownRecipeNoFood =>
      'На фото не видно еды. Выберите другое фото или «Только я».';

  @override
  String get authorCooked => 'Готовили';

  @override
  String get cookedTitle => 'Уже готовили это?';

  @override
  String cookedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека приготовили',
      many: '$count человек приготовили',
      few: '$count человека приготовили',
      one: '$count человек приготовил',
    );
    return '$_temp0';
  }

  @override
  String get cookedMe => 'Моё фото блюда';

  @override
  String get cookedPhotoMine => 'Ваше фото';

  @override
  String cookedPhotoBy(String handle) {
    return 'Блюдо от @$handle';
  }

  @override
  String get cookedOnlyFriends =>
      'Вы видите фото только тех, на кого подписаны.';

  @override
  String get cookedShare => 'Поделиться в Nush';

  @override
  String get cookedShared => 'Опубликовано в Nush';

  @override
  String get cookedSharedMore => 'Ваше фото — под рецептом.';

  @override
  String get cookedWhoSees =>
      'Фото видят только ваши подписчики. Сколько людей приготовили блюдо, видят все.';

  @override
  String get cookedSending => 'Публикуем…';

  @override
  String get cookedNoFood => 'На фото не видно еды. Выберите другое фото.';

  @override
  String get cookedNeedAccountTitle => 'Нужен аккаунт';

  @override
  String get cookedNeedAccount =>
      'Чтобы поделиться фото, нужны аккаунт и @имя.';

  @override
  String get cookedNotNow => 'Не сейчас';

  @override
  String get cookedRemove => 'Удалить фото';

  @override
  String get cookedRemoveMore => 'Фото исчезнет из рецепта';

  @override
  String get cookedChangeMore => 'Новое фото заменит старое';

  @override
  String get cookedReportThanks => 'Это фото вы больше не увидите.';

  @override
  String get family => 'Семья';

  @override
  String get familyDetail => 'Видит только семья';

  @override
  String get familyLight => 'Семейные';

  @override
  String get familyBold => 'рецепты';

  @override
  String get familyOurs => 'Наша семья';

  @override
  String get familyAbout =>
      'Пусть бабушкина долма останется в семье. Создай семью и пригласи близких: рецепты с выбором «Семья» увидят только они.';

  @override
  String get familyNeedAccount =>
      'Для семьи нужен аккаунт и @имя. Если тебя пригласили по ссылке, потом нажми на неё ещё раз.';

  @override
  String get familyName => 'Название семьи';

  @override
  String get familyNameHint => 'Например, Бабушкины';

  @override
  String get familyNameMissing => 'Дай семье название.';

  @override
  String get familyCreate => 'Создать семью';

  @override
  String get familyCodeTitle => 'Тебя пригласили?';

  @override
  String get familyCodeLabel => 'Код приглашения';

  @override
  String get familyCodeHint => '10 букв и цифр';

  @override
  String get familyCodeMissing => 'В коде 10 букв и цифр.';

  @override
  String get familyJoin => 'Присоединиться';

  @override
  String familyJoinTitle(String name) {
    return 'Присоединиться к семье «$name»?';
  }

  @override
  String familyJoinText(String handle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сейчас там $count человека.',
      many: 'Сейчас там $count человек.',
      few: 'Сейчас там $count человека.',
      one: 'Сейчас там $count человек.',
    );
    return 'Приглашает @$handle. $_temp0 Они увидят рецепты, которые ты откроешь для семьи.';
  }

  @override
  String get familyNotNow => 'Не сейчас';

  @override
  String get familyCodeFailed => 'Этот код не работает.';

  @override
  String get familyCodeFailedMore =>
      'Он неверный или устарел. Попроси у семьи новый.';

  @override
  String get familyFull => 'В этой семье нет места.';

  @override
  String familyFullMore(int count) {
    return 'В семье может быть не больше $count человек.';
  }

  @override
  String get familyAlready => 'У тебя уже есть семья.';

  @override
  String get familyAlreadyMore =>
      'Чтобы присоединиться к другой, сначала выйди из этой.';

  @override
  String get familyInvite => 'Пригласить семью';

  @override
  String get familyInviteNote =>
      'Код действует 7 дней. Отправляй его только близким.';

  @override
  String familyInviteText(String name, String code) {
    return 'Присоединяйся к нашей семье «$name» в Nush, чтобы наши рецепты были в одном месте. В приложении открой Профиль, потом Семья и введи этот код: $code';
  }

  @override
  String get familyOwner => 'Создатель';

  @override
  String get familyMe => 'Ты';

  @override
  String get familyNoRecipes =>
      'Рецептов пока нет. Открой свой рецепт и в разделе «Кто видит» выбери «Семья».';

  @override
  String get familyLeave => 'Выйти из семьи';

  @override
  String get familyLeaveTitle => 'Выйти из семьи?';

  @override
  String get familyLeaveText =>
      'Ты больше не увидишь рецепты семьи, а те, что ты для неё открыл(а), будешь видеть только ты.';

  @override
  String get familyRemove => 'Удалить из семьи';

  @override
  String get familyRemoveText =>
      'Больше не увидит рецепты семьи. Старый код приглашения тоже перестанет работать.';

  @override
  String get familySeeProfile => 'Открыть профиль';

  @override
  String get familySeeProfileText => 'Имя, описание и рецепты';

  @override
  String get ownRecipeFamily => 'Семья';

  @override
  String get ownRecipeFamilyNote => 'Видят только члены твоей семьи.';

  @override
  String dishOfWeek(String dish) {
    return 'На этой неделе: $dish';
  }

  @override
  String get dishOfWeekFirst => 'Приготовьте первым';

  @override
  String get badgeFirstCook => 'Первое блюдо';

  @override
  String get badgeTenCooks => '10 блюд';

  @override
  String get badgeFirstRecipe => 'Первый рецепт';

  @override
  String get badgePopular => 'Готовили 10 раз';

  @override
  String get authorFollowThem => 'Подпишитесь:';

  @override
  String get inviteFriend => 'Пригласить друга';

  @override
  String get inviteFriendDetail => 'Отправьте свою ссылку';

  @override
  String inviteText(String link) {
    return 'Подпишитесь на меня в Nush, чтобы видеть мои рецепты: $link';
  }

  @override
  String get linkShare => 'Отправить ссылку';

  @override
  String linkShareText(String dish, String link) {
    return '$dish: $link';
  }

  @override
  String get linkCopiedTitle => 'Ссылка скопирована';

  @override
  String get linkCopiedText => 'Вставьте её в стикер «Ссылка» в Instagram.';

  @override
  String get linkFailedTitle => 'Ссылка не открылась';

  @override
  String get privacyPolicy => 'Конфиденциальность';

  @override
  String get termsOfUse => 'Условия';

  @override
  String get remix => 'Сделать ремикс';

  @override
  String get remixText => 'Измените рецепт по-своему и сохраните себе';

  @override
  String get remixNewLight => 'Ваш';

  @override
  String get remixNewBold => 'ремикс';

  @override
  String remixOfPerson(String handle) {
    return 'Ремикс: @$handle';
  }

  @override
  String get remixOfNush => 'Ремикс рецепта Nush';

  @override
  String get remixOfOther => 'Ремикс другого рецепта';

  @override
  String get remixSaved => 'Ремикс сохранён.';

  @override
  String get remixSavedMore => 'Он в разделе «Мои рецепты».';

  @override
  String get shareRecipeText => 'Готовая карточка для истории или сообщения';

  @override
  String get reportRecipeText =>
      'Вы сообщите нам и больше не увидите рецепт. Мы не говорим, кто пожаловался.';

  @override
  String get pantryTabToBuy => 'Купить';

  @override
  String get pantryTabHome => 'Дома';

  @override
  String get placeFridge => 'Холодильник';

  @override
  String get placeFreezer => 'Морозилка';

  @override
  String get placeShelf => 'Полка';

  @override
  String get levelHave => 'Есть';

  @override
  String get levelLow => 'Мало';

  @override
  String get levelOut => 'Кончилось';

  @override
  String get pantryUseSoon => 'Пора использовать';

  @override
  String get pantryWhatCook => 'Что приготовить?';

  @override
  String get pantryAdd => 'Добавить';

  @override
  String get pantryAddTitle => 'Что есть дома?';

  @override
  String get pantryCommon => 'Часто есть дома';

  @override
  String pantryAddCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавить $count продуктов',
      few: 'Добавить $count продукта',
      one: 'Добавить $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get pantryEmpty =>
      'Пока пусто. Добавьте продукты, чтобы рецепты о них знали.';

  @override
  String pantryDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней назад',
      few: '$days дня назад',
      one: '$days день назад',
      zero: 'сегодня',
    );
    return '$_temp0';
  }

  @override
  String pantrySoonDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return '$_temp0 · пора использовать';
  }

  @override
  String get pantryWhere => 'Где хранится?';

  @override
  String get pantryRemove => 'Нет дома';

  @override
  String get usedUpTitle => 'Что-то закончилось?';

  @override
  String get usedUpHint => 'Одно касание: мало. Два: кончилось.';

  @override
  String get usedUpToBasket => 'Добавить в корзину';

  @override
  String get usedUpToBasketDetail => 'То, чего мало или нет';

  @override
  String get fridgeAnotherPhoto => 'Ещё одно фото';

  @override
  String get fridgeAddByHand => 'Добавить вручную';

  @override
  String get fridgeUnsure => 'В этом я не уверен. Нажмите, если есть.';

  @override
  String get fridgeNothingMoreTitle => 'Ничего нового';

  @override
  String get fridgeNothingMoreText => 'Прежний список на месте';

  @override
  String get allergyTitle => 'Мои предпочтения в еде';

  @override
  String get allergyNone => 'Не выбрано';

  @override
  String get allergyIntro =>
      'Рецепты с выбранными продуктами не предлагаются. Расчёт идёт по списку ингредиентов. Всегда проверяйте этикетку готовых продуктов.';

  @override
  String get allergyHideUncertain => 'Скрывать сомнительные рецепты';

  @override
  String get allergyHideUncertainMore =>
      'Продукты, где аллерген есть не у всех марок, и рецепты пользователей';

  @override
  String get allergyAllergens => 'Аллергены';

  @override
  String get allergyOthers => 'Продукты, которые я не ем';

  @override
  String get allergyAdd => 'Добавить продукт';

  @override
  String get allergyGluten => 'Глютен';

  @override
  String get allergyMilk => 'Молоко';

  @override
  String get allergyEggs => 'Яйца';

  @override
  String get allergyFish => 'Рыба';

  @override
  String get allergyCrustaceans => 'Ракообразные';

  @override
  String get allergyMolluscs => 'Моллюски';

  @override
  String get allergyPeanuts => 'Арахис';

  @override
  String get allergyTreeNuts => 'Орехи';

  @override
  String get allergySoy => 'Соя';

  @override
  String get allergySesame => 'Кунжут';

  @override
  String get allergyCelery => 'Сельдерей';

  @override
  String get allergyMustard => 'Горчица';

  @override
  String get allergySulphites => 'Сульфиты';

  @override
  String get allergyLupin => 'Люпин';

  @override
  String allergyContains(String names) {
    return 'Содержит: $names';
  }

  @override
  String allergyMay(String names) {
    return 'Проверьте этикетку, может быть: $names';
  }

  @override
  String get allergyUnknown => 'Данные об аллергенах неполные';

  @override
  String get allergyUnchecked =>
      'Проверьте текст сами: этот рецепт не проверен';

  @override
  String allergyCookWithout(String name) {
    return 'Готовьте без: $name';
  }

  @override
  String allergyCookWithoutMore(String name) {
    return 'Можно приготовить без: $name. Проверьте этикетки остальных продуктов и готовьте в чистой посуде.';
  }

  @override
  String draftTotalGrams(int grams) {
    return '≈$grams г';
  }

  @override
  String ownMealSimilarTo(String name) {
    return 'Похоже на: $name';
  }

  @override
  String ownMealSwapIngredient(String name) {
    return '$name: заменить';
  }
}
