import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/progress_ring.dart';
import 'package:mise/core/widgets/rolling_number.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_loading.dart';
import 'package:mise/features/nutrition/presentation/widgets/meal_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_day.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';

import '../../../../app/open_app.dart';
import '../../../recipes/presentation/screens/discover_test_repositories.dart';
import '../../example_week.dart';

// A Friday.
final _today = DateTime(2026, 12, 18);

Future<void> _openDiary(
  WidgetTester tester, {
  String language = 'az',
  Size size = const Size(390, 844),
  RecipeRepository? recipes,
}) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  return openApp(
    tester,
    language: language,
    route: AppRoute.diary,
    recipes: recipes,
    clock: () => _today,
    mealLogs: ExampleWeek(today: _today),
  );
}

/// Fails to read the recipes until [failing] is set to false.
class _FlakyRecipes extends FlakyRepository {
  @override
  Future<Result<List<Recipe>>> recipes() {
    if (failing) return Future.syncValue(const Err(DataFailure()));

    return super.recipes();
  }
}

int _calories(WidgetTester tester) {
  return tester.widget<RollingNumber>(find.byType(RollingNumber)).value;
}

List<String> _dishes(WidgetTester tester) {
  return [
    for (final row in tester.widgetList<MealRow>(find.byType(MealRow)))
      ?row.meal.recipe?.id,
  ];
}

Future<void> _pickDay(WidgetTester tester, int index) async {
  await tester.tap(find.byType(WeekDay).at(index));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets("opens on today with the seed's numbers", (tester) async {
    await _openDiary(tester);

    expect(find.text('18 dekabr, cümə'), findsOneWidget);
    expect(_dishes(tester), ['menemen', 'red-lentil-soup', 'qutab-greens']);
    // 289.4 + 363.8 + 392.4, added up from the seed outside the app.
    expect(_calories(tester), closeTo(1046, 1));
    expect(find.text('3 qeyd'), findsOneWidget);
    expect(find.text('289 kkal'), findsOneWidget);

    final rings = tester
        .widgetList<ProgressRing>(find.byType(ProgressRing))
        .toList();
    // Of 2 000 kcal, 50 g protein and 28 g fiber.
    expect(rings[0].value, closeTo(0.523, 0.005));
    expect(rings[1].value, closeTo(0.814, 0.01));
    expect(rings[2].value, closeTo(0.682, 0.01));
  });

  testWidgets('another day changes the date, rings and meals', (tester) async {
    await _openDiary(tester);
    await _pickDay(tester, 3);

    expect(find.text('17 dekabr, cümə axşamı'), findsOneWidget);
    expect(_dishes(tester), ['kuku-herbs', 'shah-plov', 'qutab-greens']);
    expect(_calories(tester), closeTo(1576, 2));
  });

  testWidgets('a day to come shows its empty plan, not meals', (tester) async {
    await _openDiary(tester);
    await _pickDay(tester, 6);

    expect(find.text('Hələ yemək yazılmayıb.'), findsNothing);
    expect(find.text('0 qeyd'), findsNothing);
    expect(_calories(tester), 0);
    expect(find.text('0 yemək'), findsOneWidget);
  });

  testWidgets('a meal opens its recipe, and Back returns', (tester) async {
    await _openDiary(tester);
    await tester.tap(find.text('Menemen'));
    await tester.pumpAndSettle();

    final page = tester.widget<RecipeDetailScreen>(
      find.byType(RecipeDetailScreen),
    );
    expect(page.recipeId, 'menemen');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(RecipeDetailScreen), findsNothing);
    expect(find.byType(MealRow), findsNWidgets(3));
  });

  testWidgets('Add offers recipes, which opens Discover', (tester) async {
    await _openDiary(tester);
    await tester.tap(find.text('Əlavə et'));
    await tester.pumpAndSettle();
    expect(find.text('Nə əlavə edək?'), findsOneWidget);

    await tester.tap(find.text('Reseptlərdən'));
    await tester.pumpAndSettle();

    expect(find.byType(DiscoverScreen), findsOneWidget);
  });

  testWidgets('can try again after an error', (tester) async {
    final recipes = _FlakyRecipes();
    await _openDiary(tester, recipes: recipes);
    expect(find.text('Gündəliyi yükləmək alınmadı.'), findsOneWidget);

    recipes.failing = false;
    await tester.tap(find.text('Yenidən cəhd et'));
    await tester.pumpAndSettle();

    expect(find.byType(MealRow), findsNWidgets(3));
  });

  testWidgets('shows quiet shapes while loading', (tester) async {
    await _openDiary(tester, recipes: SlowRepository());

    expect(find.byType(DiaryLoading), findsOneWidget);
  });

  testWidgets('plays its animations and ends on the right number', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        language: 'az',
        clock: () => _today,
        mealLogs: ExampleWeek(today: _today),
      ),
    );
    goTo(tester, AppRoute.diary);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 3));
    final drums = find.descendant(
      of: find.byType(RollingNumber),
      matching: find.byType(Text),
    );
    final shown = tester.widgetList<Text>(drums).map((text) => text.data);
    final format = NumberFormat.decimalPattern('az');
    expect(shown.join(), format.format(_calories(tester)));

    await tester.pumpWidget(const SizedBox());
  });

  for (final size in const [Size(360, 640), Size(390, 844)]) {
    for (final language in ['az', 'ru', 'en']) {
      testWidgets('every day fits ${size.width} px in $language', (
        tester,
      ) async {
        await _openDiary(tester, language: language, size: size);

        for (var day = 0; day < DateTime.daysPerWeek; day++) {
          await _pickDay(tester, day);
          expect(tester.takeException(), isNull);
        }

        final title = lookupAppLocalizations(Locale(language)).diaryTitle;
        expect(find.text(title), findsOneWidget);
      });
    }
  }

  testWidgets('buttons are big enough and the rings can be heard', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _openDiary(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    expect(
      find.semantics.byLabel('Enerji: 52%, gündəlik hədəf 2.000'),
      findsOne,
    );
    expect(find.semantics.byLabel('14 dekabr, bazar ertəsi'), findsOne);
    semantics.dispose();
  });
}
