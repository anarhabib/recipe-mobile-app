import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/widgets/toast_island.dart';
import 'package:mise/features/profile/domain/entities/photo_credit.dart';
import 'package:mise/features/profile/domain/repositories/photo_credit_repository.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';
import 'package:mise/features/profile/presentation/widgets/credit_card.dart';
import 'package:mise/features/profile/presentation/widgets/credits_loading.dart';

import '../../../../app/open_app.dart';
import '../../photo_credit_fakes.dart';
import '../profile_test_helpers.dart';

/// Never answers, so the screen stays on loading.
class _SlowCredits implements PhotoCreditRepository {
  @override
  Future<Result<List<PhotoCredit>>> credits() => Completer<Never>().future;
}

const _plov = 'assets/images/recipes/shah-plov.jpg';

void main() {
  const route = AppRoute.photoCredits;

  for (final language in ['az', 'ru', 'en']) {
    for (final size in phoneSizes) {
      testWidgets('fits a ${size.width.toInt()}×${size.height.toInt()} '
          'phone in $language', (tester) async {
        setScreen(tester, size);

        await openApp(tester, language: language, route: route);

        expect(tester.takeException(), isNull);
        expect(find.byType(CreditCard), findsNWidgets(10));
      });
    }
  }

  testWidgets('a card names the dish, the author and the license', (
    tester,
  ) async {
    await openApp(tester, language: 'en', route: route);

    final card = find.widgetWithText(CreditCard, 'Shah plov');
    for (final text in [
      'By Tubus',
      'Shah-plow azerbaijani.JPG',
      'CC BY-SA 4.0',
    ]) {
      expect(
        find.descendant(of: card, matching: find.text(text)),
        findsOneWidget,
      );
    }
  });

  testWidgets('the links open the original and the license', (tester) async {
    final credit = creditFor(_plov);
    final opened = <Uri>[];
    await openApp(
      tester,
      language: 'en',
      route: route,
      credits: FakePhotoCredits([credit]),
      openLink: (link) async {
        opened.add(link);

        return true;
      },
    );

    await tester.tap(control('Shah plov: original photo'));
    await tester.tap(control('Shah plov: CC BY-SA 4.0 license'));
    await tester.pumpAndSettle();

    expect(opened, [credit.originalLink, credit.licenseLink]);
    expect(find.byType(ToastIsland), findsNothing);
  });

  testWidgets('a link that fails shows a message', (tester) async {
    await openApp(
      tester,
      language: 'en',
      route: route,
      credits: FakePhotoCredits([creditFor(_plov)]),
      openLink: (_) async => false,
    );

    await tester.tap(find.text('Original'));
    await tester.pump();
    await tester.pump();
    expect(find.byType(ToastIsland), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(ToastIsland), findsNothing);
  });

  testWidgets('shows a loading shape', (tester) async {
    await openApp(tester, route: route, credits: _SlowCredits());

    expect(find.byType(CreditsLoading), findsOneWidget);
  });

  testWidgets('an error can be tried again', (tester) async {
    final credits = FakePhotoCredits();
    await openApp(tester, language: 'en', route: route, credits: credits);
    expect(find.text("Couldn't load the photo credits."), findsOneWidget);

    credits.value = [creditFor(_plov)];
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.byType(CreditCard), findsOneWidget);
  });

  testWidgets('Back opens Profile when the screen came from a link', (
    tester,
  ) async {
    await openApp(tester, route: route);

    await tester.tap(control('Geri'));
    await tester.pumpAndSettle();

    expect(find.byType(ProfileScreen), findsOneWidget);
  });

  testWidgets('every button is big enough and labeled', (tester) async {
    await openApp(tester, route: route);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('fits very large text', (tester) async {
    setScreen(tester, phoneSizes.last);
    await openApp(tester, language: 'ru', route: route);

    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
