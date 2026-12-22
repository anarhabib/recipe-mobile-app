import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/app/router/glass_tab_bar.dart';
import 'package:mise/app/router/glass_tab_rail.dart';
import 'package:mise/app/router/nav_search.dart';
import 'package:mise/app/router/nav_search_field.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/cooking/presentation/cook_mode_controller.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_panes.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_step_list.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_more.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_panes.dart';

import 'open_app.dart';

const _folded = Size(390, 844);
const _open = Size(673, 841);
const _tablet = Size(1180, 820);

void _resize(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _openPath(WidgetTester tester, String path) async {
  await openApp(tester, language: 'az', route: AppRoute.discover);
  ProviderScope.containerOf(tester.element(find.byType(App)))
      .read(appRouterProvider)
      .go(path);
  await tester.pumpAndSettle();
}

void main() {
  group('Wide screens', () {
    testWidgets('a tablet has the tab bar at the left', (tester) async {
      _resize(tester, _tablet);
      await openApp(tester, route: AppRoute.discover);

      expect(find.byType(GlassTabRail), findsOneWidget);
      expect(find.byType(GlassTabBar), findsNothing);
      expect(find.byType(DiscoverMore), findsOneWidget);
    });

    testWidgets('search keeps its words when the phone is unfolded', (
      tester,
    ) async {
      _resize(tester, _tablet);
      await openApp(tester, language: 'az', route: AppRoute.discover);
      await tester.tap(
        find.descendant(
          of: find.byType(NavSearch),
          matching: find.byIcon(Icons.search).first,
        ),
      );
      await tester.pumpAndSettle();
      final field = find.descendant(
        of: find.byType(NavSearchField),
        matching: find.byType(TextField),
      );
      await tester.enterText(field, 'plov');
      await tester.pumpAndSettle();

      for (final size in [_folded, _open, _tablet]) {
        _resize(tester, size);
        await tester.pumpAndSettle();

        expect(find.widgetWithText(TextField, 'plov'), findsOneWidget);
        expect(find.text('1 resept'), findsOneWidget);
      }
    });

    testWidgets('the photo is next to the recipe on a tablet only', (
      tester,
    ) async {
      _resize(tester, _tablet);
      await _openPath(tester, '/recipe/shah-plov');
      expect(find.byType(RecipeDetailPanes), findsOneWidget);

      _resize(tester, _open);
      await tester.pumpAndSettle();
      expect(find.byType(RecipeDetailPanes), findsNothing);
      expect(find.text('Şah plov'), findsOneWidget);
    });

    testWidgets('unfolding keeps the step and the running timer', (
      tester,
    ) async {
      _resize(tester, _folded);
      await _openPath(tester, '/recipe/shah-plov/cook');
      final container = ProviderScope.containerOf(
        tester.element(find.byType(App)),
      );
      final provider = cookModeControllerProvider('shah-plov');
      container.read(provider.notifier).nextStep();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Başla'));
      await tester.pump(const Duration(seconds: 1));

      for (final size in [_open, _tablet, _folded]) {
        _resize(tester, size);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        final session = container.read(provider).requireValue;
        expect(session.stepIndex, 1);
        expect(session.timer?.isRunning, isTrue);
      }
    });

    testWidgets('a tap in the list of steps opens that step', (tester) async {
      _resize(tester, _tablet);
      await _openPath(tester, '/recipe/shah-plov/cook');

      await tester.tap(
        find.descendant(
          of: find.byType(CookStepList),
          matching: find.text('Əti soğanla qızardın'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('4 / 6'), findsOneWidget);
    });

    testWidgets('half folded, the timer is above the crease', (tester) async {
      _resize(tester, const Size(841, 673));
      tester.view.displayFeatures = const [
        DisplayFeature(
          bounds: Rect.fromLTRB(0, 336, 841, 336),
          type: DisplayFeatureType.fold,
          state: DisplayFeatureState.postureHalfOpened,
        ),
      ];
      await _openPath(tester, '/recipe/shah-plov/cook');

      expect(find.byType(CookPanes), findsOneWidget);
      expect(tester.getRect(find.text('Başla')).bottom, lessThan(336));
      expect(
        tester.getRect(find.text('Düyünü yuyub isladın')).top,
        greaterThan(336),
      );
    });

    testWidgets('a phone stays upright, and an open foldable may turn', (
      tester,
    ) async {
      final locks = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'SystemChrome.setPreferredOrientations') {
            locks.add(call.arguments);
          }

          return null;
        },
      );
      tester.view.display
        ..size = _folded
        ..devicePixelRatio = 1;
      addTearDown(tester.view.display.reset);
      _resize(tester, _folded);
      await openApp(tester, route: AppRoute.discover);

      tester.view.display.size = _open;
      _resize(tester, _open);
      await tester.pumpAndSettle();

      expect(locks, [
        ['DeviceOrientation.portraitUp'],
        <String>[],
      ]);
    });
  });
}
