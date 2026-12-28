import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/app.dart';
import 'package:nush/app/opening/opening_photos.dart';
import 'package:nush/app/router/app_router.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/flag_source.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/links/incoming_links.dart';
import 'package:nush/core/photos/photo_source.dart';
import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/sync/sync_remote.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/utils/link_opener.dart';
import 'package:nush/core/utils/text_sharer.dart';
import 'package:nush/features/basket/data/repositories/basket_repository_provider.dart';
import 'package:nush/features/basket/domain/repositories/basket_repository.dart';
import 'package:nush/features/community/data/repositories/community_repository_provider.dart';
import 'package:nush/features/community/data/repositories/family_repository_provider.dart';
import 'package:nush/features/community/domain/repositories/community_repository.dart';
import 'package:nush/features/community/domain/repositories/family_repository.dart';
import 'package:nush/features/cooked/data/repositories/cooked_repository_provider.dart';
import 'package:nush/features/cooked/domain/repositories/cooked_repository.dart';
import 'package:nush/features/cooking/data/screen_awake.dart';
import 'package:nush/features/cooking/data/timer_alarm.dart';
import 'package:nush/features/cooking/data/timer_notices.dart';
import 'package:nush/features/cooking/domain/timer_notifier.dart';
import 'package:nush/features/food_ai/data/food_photo.dart';
import 'package:nush/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:nush/features/food_ai/domain/repositories/food_ai_repository.dart';
import 'package:nush/features/nutrition/data/goal_notifier_provider.dart';
import 'package:nush/features/nutrition/data/repositories/ingredient_request_repository_provider.dart';
import 'package:nush/features/nutrition/data/repositories/meal_log_repository_provider.dart';
import 'package:nush/features/nutrition/domain/goal_notifier.dart';
import 'package:nush/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:nush/features/nutrition/domain/repositories/meal_log_repository.dart';
import 'package:nush/features/own_recipes/data/food_check.dart';
import 'package:nush/features/own_recipes/data/own_photo_maker.dart';
import 'package:nush/features/profile/data/avatar_maker.dart';
import 'package:nush/features/profile/data/avatar_source.dart';
import 'package:nush/features/profile/data/repositories/account_repository_provider.dart';
import 'package:nush/features/profile/data/repositories/photo_credit_repository_provider.dart';
import 'package:nush/features/profile/domain/repositories/account_repository.dart';
import 'package:nush/features/profile/domain/repositories/photo_credit_repository.dart';
import 'package:nush/features/recipes/data/repositories/recipe_feedback_repository_provider.dart';
import 'package:nush/features/recipes/data/repositories/recipe_repository_provider.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_feedback_repository.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:nush/features/stories/data/own_photo.dart';
import 'package:nush/features/stories/data/story_sharer_provider.dart';
import 'package:nush/features/stories/domain/story_sharer.dart';
import 'package:nush/features/today/data/dish_request_repository_provider.dart';

import 'disk_photo_credits.dart';
import 'fake_account_repository.dart';
import 'fake_community_repository.dart';
import 'fake_cooked_repository.dart';
import 'fake_family_repository.dart';
import 'fake_goal_notifier.dart';
import 'fake_photo.dart';
import 'fake_sync_remote.dart';
import 'fake_timer_notifier.dart';
import 'seeded_recipe_repository.dart';

/// Turns animations off for one test, as the phone's setting does.
///
/// Welcome has endless loops (the pulsing knob, the chevrons), so
/// `pumpAndSettle` would never finish with animations on.
void turnOffAnimations(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

/// Gives one test the size of a phone. The test screen is 800 × 600, where
/// the app shows its layout for open foldables.
void usePhone(WidgetTester tester) {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// The whole app with the real seed recipes, optionally in [language].
///
/// [phone] is the phone's languages. It is an Azerbaijani phone unless said
/// otherwise.
///
/// [recipes] replaces the seed recipes, such as with a repository that
/// fails. Riverpod doesn't retry failed providers here, so no timers are
/// left.
///
/// [clock] sets the date and time. Null means the real one.
///
/// [mealLogs] fills the diary. Null starts it empty, as the app does.
///
/// [basket] fills the basket. Null starts it empty, as the app does.
///
/// [store] is what the phone has saved. Null means nothing yet.
///
/// [credits] replaces the photo credits in `CREDITS.md`, and [openLink] the
/// browser. [shareText] replaces the share sheet.
///
/// [keepAwake] and [ring] replace the phone's screen lock and the cooking
/// timer's alarm. Null does nothing. [notifier] replaces the notifications,
/// which aren't allowed by default. [goalNotifier] replaces the ones about
/// the calorie goal.
///
/// [photos] replaces the photos, and then the opening waits for them as in
/// the real app. Null doesn't wait, so screens can be tested while loading.
///
/// [stories] replaces how a story card leaves the app, and [takePhoto] the
/// camera. [foodAi] replaces the AI, and [takeFoodPhoto] its camera.
/// [pickOwnPhoto] replaces the camera and the gallery for own recipes.
/// [feedback] replaces where feedback about recipes goes, and [community]
/// the server with other users and [family] the one with
/// families. [makeAvatar] replaces how a profile photo is
/// made small. [labelPhoto] replaces the phone's look at a photo of food.
/// [ingredientRequests] replaces where missing ingredient names go. [cooked]
/// replaces the server's photos of cooked dishes.
///
/// [accounts] is the server's side of signing in. Null has nobody signed in.
/// [features] are the switched-on ones; all others are off.
///
/// [links] replaces the links that open the app. Null gives none.
Widget testApp({
  String? language,
  List<Locale> phone = const [Locale('az', 'AZ')],
  RecipeRepository? recipes,
  Clock? clock,
  MealLogRepository? mealLogs,
  BasketRepository? basket,
  LocalStore? store,
  PhotoCreditRepository? credits,
  LinkOpener? openLink,
  TextSharer? shareText,
  ScreenAwake? keepAwake,
  TimerAlarm? ring,
  TimerNotifier? notifier,
  GoalNotifier? goalNotifier,
  PhotoSource? photos,
  AccountRepository? accounts,
  StorySharer? stories,
  OwnPhotoTaker? takePhoto,
  FoodAiRepository? foodAi,
  FoodPhotoTaker? takeFoodPhoto,
  OwnPhotoPicker? pickOwnPhoto,
  RecipeFeedbackRepository? feedback,
  CommunityRepository? community,
  FamilyRepository? family,
  AvatarMaker? makeAvatar,
  PhotoLabeler? labelPhoto,
  IngredientRequestRepository? ingredientRequests,
  IngredientRequestRepository? dishRequests,
  CookedRepository? cooked,
  Set<Feature> features = const {},
  IncomingLinks? links,
}) {
  return ProviderScope(
    retry: (retryCount, error) => null,
    overrides: [
      flagSourceProvider.overrideWithValue(
        () async => [
          for (final feature in features)
            {'key': feature.code, 'enabled': true, 'plan_required': 'free'},
        ],
      ),
      accountRepositoryProvider.overrideWithValue(
        accounts ?? FakeAccountRepository(),
      ),
      syncRemoteProvider.overrideWithValue(FakeSyncRemote()),
      recipeRepositoryProvider.overrideWithValue(
        recipes ?? seededRecipeRepository(),
      ),
      photoSourceProvider.overrideWithValue(photos ?? FakePhoto.new),
      incomingLinksProvider.overrideWithValue(links ?? Stream<Uri>.empty),
      avatarSourceProvider.overrideWithValue((url) => FakePhoto(url, .card)),
      if (photos == null) openingPhotosProvider.overrideWith((ref) => const {}),
      deviceLocalesProvider.overrideWithValue(phone),
      if (language != null)
        appLocaleProvider.overrideWithValue(Locale(language)),
      if (basket != null) basketRepositoryProvider.overrideWithValue(basket),
      if (store != null) localStoreProvider.overrideWithValue(store),
      photoCreditRepositoryProvider.overrideWithValue(
        credits ?? DiskPhotoCredits(),
      ),
      if (openLink != null) linkOpenerProvider.overrideWithValue(openLink),
      if (shareText != null) textSharerProvider.overrideWithValue(shareText),
      screenAwakeProvider.overrideWithValue(
        keepAwake ?? ({required on}) async {},
      ),
      timerNoticesProvider.overrideWithValue(notifier ?? FakeTimerNotifier()),
      phoneGoalNoticesProvider.overrideWithValue(
        goalNotifier ?? FakeGoalNotifier(),
      ),
      timerAlarmProvider.overrideWithValue(ring ?? () async {}),
      if (takePhoto != null) ownPhotoTakerProvider.overrideWithValue(takePhoto),
      if (foodAi != null) foodAiRepositoryProvider.overrideWithValue(foodAi),
      if (takeFoodPhoto != null)
        foodPhotoTakerProvider.overrideWithValue(takeFoodPhoto),
      if (pickOwnPhoto != null)
        ownPhotoPickerProvider.overrideWithValue(pickOwnPhoto),
      if (feedback != null)
        recipeFeedbackRepositoryProvider.overrideWithValue(feedback),
      if (dishRequests != null)
        dishRequestRepositoryProvider.overrideWithValue(dishRequests),
      if (ingredientRequests != null)
        ingredientRequestRepositoryProvider.overrideWithValue(
          ingredientRequests,
        ),
      communityRepositoryProvider.overrideWithValue(
        community ?? FakeCommunityRepository(),
      ),
      familyRepositoryProvider.overrideWithValue(
        family ?? FakeFamilyRepository(),
      ),
      cookedRepositoryProvider.overrideWithValue(
        cooked ?? FakeCookedRepository(),
      ),
      // Tests have no second thread to make it on.
      ownPhotoShrinkerProvider.overrideWithValue((photo) async => photo),
      avatarMakerProvider.overrideWithValue(
        makeAvatar ?? (photo) async => photo,
      ),
      photoLabelerProvider.overrideWithValue(
        labelPhoto ?? (jpeg) async => null,
      ),
      if (stories != null) storySharerProvider.overrideWithValue(stories),
      if (clock != null) clockProvider.overrideWithValue(clock),
      if (mealLogs != null)
        mealLogRepositoryProvider.overrideWithValue(mealLogs),
    ],
    child: const App(),
  );
}

/// Goes to [route] in the app that is open.
void goTo(WidgetTester tester, AppRoute route) {
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .go(route.path);
}

/// Opens the whole app with animations off, on [route].
///
/// [language] sets the app language. Null keeps the app's own start
/// language.
Future<void> openApp(
  WidgetTester tester, {
  String? language,
  List<Locale> phone = const [Locale('az', 'AZ')],
  AppRoute route = AppRoute.welcome,
  RecipeRepository? recipes,
  Clock? clock,
  MealLogRepository? mealLogs,
  BasketRepository? basket,
  LocalStore? store,
  PhotoCreditRepository? credits,
  LinkOpener? openLink,
  TextSharer? shareText,
  ScreenAwake? keepAwake,
  TimerAlarm? ring,
  TimerNotifier? notifier,
  GoalNotifier? goalNotifier,
  AccountRepository? accounts,
  StorySharer? stories,
  OwnPhotoTaker? takePhoto,
  FoodAiRepository? foodAi,
  FoodPhotoTaker? takeFoodPhoto,
  OwnPhotoPicker? pickOwnPhoto,
  RecipeFeedbackRepository? feedback,
  CommunityRepository? community,
  FamilyRepository? family,
  AvatarMaker? makeAvatar,
  PhotoLabeler? labelPhoto,
  IngredientRequestRepository? ingredientRequests,
  IngredientRequestRepository? dishRequests,
  CookedRepository? cooked,
  Set<Feature> features = const {},
  IncomingLinks? links,
}) async {
  turnOffAnimations(tester);
  await tester.pumpWidget(
    testApp(
      language: language,
      phone: phone,
      recipes: recipes,
      clock: clock,
      mealLogs: mealLogs,
      basket: basket,
      store: store,
      credits: credits,
      openLink: openLink,
      shareText: shareText,
      keepAwake: keepAwake,
      ring: ring,
      notifier: notifier,
      goalNotifier: goalNotifier,
      accounts: accounts,
      stories: stories,
      takePhoto: takePhoto,
      foodAi: foodAi,
      takeFoodPhoto: takeFoodPhoto,
      pickOwnPhoto: pickOwnPhoto,
      feedback: feedback,
      community: community,
      family: family,
      makeAvatar: makeAvatar,
      labelPhoto: labelPhoto,
      ingredientRequests: ingredientRequests,
      dishRequests: dishRequests,
      cooked: cooked,
      features: features,
      links: links,
    ),
  );

  if (route != AppRoute.welcome) goTo(tester, route);
  await tester.pumpAndSettle();
}

/// The opening waits for the first, slow frames of the app.
Future<void> drawFirstFrames(WidgetTester tester) async {
  for (var frame = 0; frame < 5; frame++) {
    await tester.pump();
  }
}
