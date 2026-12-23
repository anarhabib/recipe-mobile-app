import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/cooking/presentation/cook_mode_screen.dart';
import 'package:mise/features/recipes/presentation/screens/category_screen.dart';
import 'package:mise/features/recipes/presentation/screens/discover_screen.dart';
import 'package:mise/features/recipes/presentation/screens/recipe_detail_screen.dart';
import 'package:mise/features/recipes/presentation/widgets/flying_photo.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_header_photo.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_photo_card.dart';
import 'package:mise/features/stories/presentation/screens/recipe_share_screen.dart';

import '../../features/recipes/presentation/screens/recipe_detail_test_helpers.dart';
import '../fake_photo.dart';
import '../open_app.dart';

const _frame = Duration(milliseconds: 50);
final TargetPlatformVariant _iPhone = TargetPlatformVariant.only(.iOS);

/// Runs the app for a while. Discover never settles: its cards nudge.
Future<void> _wait(WidgetTester tester, {int frames = 30}) async {
  for (var frame = 0; frame < frames; frame++) {
    await tester.pump(_frame);
  }
}

/// Discover with animations on.
Future<void> _openDiscover(WidgetTester tester) async {
  setScreen(tester, const Size(390, 844));
  await tester.pumpWidget(testApp(language: 'az'));
  goTo(tester, AppRoute.discover);
  await _wait(tester, frames: 60);
}

Future<void> _tapTopCard(WidgetTester tester) async {
  await tester.tap(find.byType(RecipePhotoCard).last);
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
  await tester.pump();
  await tester.pump();
}

/// Photos that fly between two pages with nothing to round their corners.
Finder _squarePhotos() {
  return find.byElementPredicate((element) {
    final widget = element.widget;
    if (widget is! Image || widget.image is! FakePhoto) return false;

    return element.findAncestorWidgetOfExactType<FlyingPhoto>() == null &&
        element.findAncestorWidgetOfExactType<ClipRRect>() == null &&
        element.findAncestorWidgetOfExactType<ClipOval>() == null;
  });
}

Future<void> _expectRoundPhotos(WidgetTester tester) async {
  for (var frame = 0; frame < 15; frame++) {
    await tester.pump(_frame);
    expect(_squarePhotos(), findsNothing, reason: 'frame $frame');
  }
}

/// The photo of the deck's top card is on the screen.
void _expectTopPhoto(WidgetTester tester) {
  final photo = find.descendant(
    of: find.byType(RecipePhotoCard).last,
    matching: find.byType(Image),
  );
  expect(photo, findsOneWidget);
}

/// Takes the app away, so no animation is left when the test ends.
Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

double _left(WidgetTester tester, Type screen) {
  return tester.getTopLeft(find.byType(screen)).dx;
}

double _top(WidgetTester tester, Type screen) {
  return tester.getTopLeft(find.byType(screen)).dy;
}

void main() {
  testWidgets('See all opens and closes with round photos', (tester) async {
    await _openDiscover(tester);

    await tester.tap(find.text('Hamısına bax'));
    await _expectRoundPhotos(tester);
    expect(find.byType(CategoryScreen), findsOneWidget);

    await tester.tap(buttonNamed('Geri'));
    await _expectRoundPhotos(tester);
    expect(find.byType(CategoryScreen), findsNothing);
    _expectTopPhoto(tester);

    await _close(tester);
  }, variant: const TargetPlatformVariant({.android, .iOS}));

  testWidgets('the top card keeps its photo when a recipe is left for a tab', (
    tester,
  ) async {
    await _openDiscover(tester);
    await _tapTopCard(tester);
    await _wait(tester);
    expect(find.byType(RecipeDetailScreen), findsOneWidget);

    goTo(tester, AppRoute.basket);
    await _wait(tester);
    goTo(tester, AppRoute.discover);
    await _wait(tester);
    _expectTopPhoto(tester);

    await _close(tester);
  }, variant: const TargetPlatformVariant({.android, .iOS}));

  testWidgets('an iPhone slides a page in with all that is on it', (
    tester,
  ) async {
    await _openDiscover(tester);
    await tester.tap(find.text('Hamısına bax'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(_left(tester, CategoryScreen), inExclusiveRange(0, 390));
    final blocks = find.descendant(
      of: find.byType(CategoryScreen),
      matching: find.byType(RiseIn),
    );
    for (final block in blocks.evaluate()) {
      final opacity = find.descendant(
        of: find.byElementPredicate((element) => element == block),
        matching: find.byType(Opacity),
      );
      expect(tester.widget<Opacity>(opacity.first).opacity, 1);
    }

    await _wait(tester);
    expect(_left(tester, CategoryScreen), 0);
    await _close(tester);
  }, variant: _iPhone);

  testWidgets('an iPhone goes back with a swipe from the left edge', (
    tester,
  ) async {
    await _openDiscover(tester);
    await _tapTopCard(tester);
    await _wait(tester);

    final finger = await tester.startGesture(const Offset(5, 500));
    await finger.moveBy(const Offset(40, 0));
    await finger.moveBy(const Offset(200, 0));
    await tester.pump();
    // The page is under the finger.
    expect(_left(tester, RecipeDetailScreen), closeTo(200, 45));

    await finger.up();
    await _wait(tester);
    expect(find.byType(RecipeDetailScreen), findsNothing);
    expect(find.byType(DiscoverScreen), findsOneWidget);
    _expectTopPhoto(tester);
    await _close(tester);
  }, variant: _iPhone);

  group('The photo on an iPhone', () {
    Future<TestGesture> swipe(WidgetTester tester, double distance) async {
      final finger = await tester.startGesture(const Offset(5, 500));
      await finger.moveBy(const Offset(40, 0));
      await finger.moveBy(Offset(distance, 0));
      await tester.pump();

      return finger;
    }

    double width(WidgetTester tester) {
      return tester.getSize(find.byType(FlyingPhoto)).width;
    }

    testWidgets('shrinks back to its card with the finger', (tester) async {
      await _openDiscover(tester);
      final card = tester.getRect(find.byType(RecipePhotoCard).last);
      await _tapTopCard(tester);
      await _wait(tester);
      expect(find.byType(FlyingPhoto), findsNothing);

      final finger = await swipe(tester, 100);
      final early = width(tester);
      await finger.moveBy(const Offset(120, 0));
      await tester.pump();
      expect(width(tester), lessThan(early));
      expect(width(tester), greaterThan(card.width));

      await finger.up();
      await _wait(tester);
      expect(find.byType(FlyingPhoto), findsNothing);
      expect(find.byType(RecipeDetailScreen), findsNothing);
      _expectTopPhoto(tester);
      await _close(tester);
    }, variant: _iPhone);

    testWidgets('returns to the recipe when the swipe is given up', (
      tester,
    ) async {
      await _openDiscover(tester);
      await _tapTopCard(tester);
      await _wait(tester);

      final finger = await swipe(tester, 100);
      expect(find.byType(FlyingPhoto), findsOneWidget);
      await finger.moveBy(const Offset(-90, 0));
      await tester.pump(const Duration(milliseconds: 300));
      await finger.up();
      await _wait(tester);

      expect(find.byType(FlyingPhoto), findsNothing);
      final header = find.descendant(
        of: find.byType(RecipeHeaderPhoto),
        matching: find.byType(Image),
      );
      expect(header, findsOneWidget);
      await _close(tester);
    }, variant: _iPhone);

    testWidgets('flies to and from See all, which moves without photos', (
      tester,
    ) async {
      await _openDiscover(tester);
      await tester.tap(find.text('Hamısına bax'));
      await _wait(tester);
      await tester.tap(find.byType(RecipePhotoCard).at(1));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byType(FlyingPhoto), findsOneWidget);
      await _wait(tester);

      await tester.tap(buttonNamed('Geri'));
      await tester.pump();
      await tester.pump(_frame);
      expect(find.byType(FlyingPhoto), findsOneWidget);
      await _wait(tester);
      expect(find.byType(CategoryScreen), findsOneWidget);

      final finger = await swipe(tester, 100);
      await _expectRoundPhotos(tester);
      expect(_left(tester, CategoryScreen), greaterThan(0));
      await finger.moveBy(const Offset(150, 0));
      await finger.up();
      await _wait(tester);
      expect(find.byType(CategoryScreen), findsNothing);
      _expectTopPhoto(tester);
      await _close(tester);
    }, variant: _iPhone);
  });

  group('A page with a cross', () {
    Future<void> openShare(WidgetTester tester) async {
      await _openDiscover(tester);
      await _tapTopCard(tester);
      await _wait(tester);
      await tester.tap(buttonNamed('Daha çox'));
      await _wait(tester);
      await tester.tap(find.text('Resepti paylaş'));
      await _wait(tester);
    }

    testWidgets('follows the finger down and closes', (tester) async {
      await openShare(tester);

      final finger = await tester.startGesture(const Offset(195, 500));
      await finger.moveBy(const Offset(0, 40));
      await finger.moveBy(const Offset(0, 260));
      await tester.pump();
      expect(_top(tester, RecipeShareScreen), closeTo(260, 45));
      // The recipe shows above it.
      expect(find.byType(RecipeDetailScreen), findsOneWidget);

      await finger.up();
      await _wait(tester);
      expect(find.byType(RecipeShareScreen), findsNothing);
      expect(find.byType(RecipeDetailScreen), findsOneWidget);
      await _close(tester);
    });

    testWidgets('comes back after a short pull', (tester) async {
      await openShare(tester);

      await tester.timedDragFrom(
        const Offset(195, 500),
        const Offset(0, 100),
        const Duration(seconds: 1),
      );
      await _wait(tester);
      expect(_top(tester, RecipeShareScreen), 0);

      await tester.tap(buttonNamed('Bağla'));
      await _wait(tester);
      expect(find.byType(RecipeShareScreen), findsNothing);
      await _close(tester);
    });

    testWidgets('How to make closes with a flick', (tester) async {
      await _openDiscover(tester);
      await _tapTopCard(tester);
      await _wait(tester);
      await tester.tap(find.text('Necə bişirilir'));
      await _wait(tester);
      expect(find.byType(CookModeScreen), findsOneWidget);

      await tester.flingFrom(
        const Offset(195, 300),
        const Offset(0, 120),
        1500,
      );
      await _wait(tester);
      expect(find.byType(CookModeScreen), findsNothing);
      expect(find.byType(RecipeDetailScreen), findsOneWidget);
      await _close(tester);
    });
  });
}
