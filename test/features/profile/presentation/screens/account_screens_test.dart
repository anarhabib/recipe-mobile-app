import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons, TextField;
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/account_problem.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/features/profile/domain/entities/account_change.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';
import 'package:mise/features/profile/presentation/screens/account_screen.dart';
import 'package:mise/features/profile/presentation/screens/new_password_screen.dart';
import 'package:mise/features/profile/presentation/screens/pick_handle_screen.dart';
import 'package:mise/features/profile/presentation/screens/profile_screen.dart';
import 'package:mise/features/profile/presentation/screens/sign_in_screen.dart';
import 'package:mise/features/profile/presentation/widgets/account_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_row.dart';

import '../../../../app/fake_account_repository.dart';
import '../../../../app/open_app.dart';
import '../profile_test_helpers.dart';

const _named = UserProfile(id: 'anna-id', handle: 'anna');

void main() {
  late FakeAccountRepository server;

  setUp(() => server = FakeAccountRepository(profile: _named));

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, List<String> texts) async {
    for (final (index, text) in texts.indexed) {
      await tester.enterText(find.byType(TextField).at(index), text);
    }
    await tap(tester, find.byType(AccountButton));
  }

  Finder onScreen(Type screen) => find.byType(screen);

  for (final language in ['az', 'ru', 'en']) {
    for (final route in [
      AppRoute.signIn,
      AppRoute.pickHandle,
      AppRoute.newPassword,
      AppRoute.account,
    ]) {
      testWidgets('${route.name} fits a small phone with large text in '
          '$language', (tester) async {
        setScreen(tester, phoneSizes.last);
        await openApp(
          tester,
          language: language,
          route: route,
          accounts: FakeAccountRepository(
            user: route == AppRoute.signIn ? null : anna,
            profile: UserProfile(id: anna.id, handle: 'a' * 20),
          ),
          features: {Feature.googleSignIn, Feature.appleSignIn},
        );
        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      });
    }
  }

  testWidgets('logging in returns to Profile with the name', (tester) async {
    await openApp(tester, route: AppRoute.profile, accounts: server);
    await tap(tester, find.byType(AccountRow));
    await type(tester, [' anna@example.com ', 'secret']);

    expect(server.asked, contains('logIn anna@example.com'));
    expect(onScreen(SignInScreen), findsNothing);
    expect(find.text('@anna'), findsOneWidget);
  });

  testWidgets('a wrong password is explained, and the page stays', (
    tester,
  ) async {
    server.failure = const AccountFailure(AccountProblem.wrongLogin);
    await openApp(tester, route: AppRoute.signIn, accounts: server);
    await type(tester, ['anna@example.com', 'wrong']);

    expect(find.text('E-poçt və ya şifrə səhvdir.'), findsOneWidget);
    expect(onScreen(SignInScreen), findsOneWidget);
  });

  testWidgets('typing mistakes never reach the server', (tester) async {
    await openApp(tester, route: AppRoute.signIn, accounts: server);
    await tap(tester, find.text('Hesabın yoxdur? Qeydiyyatdan keç'));

    await type(tester, ['anna', '12345678']);
    expect(find.text('E-poçt ünvanını yoxla.'), findsOneWidget);

    await type(tester, ['anna@example.com', '1234567']);
    expect(find.text('Şifrə ən azı 8 simvol olmalıdır.'), findsOneWidget);
    expect(server.asked, isEmpty);
  });

  testWidgets('signing up: the email, the link in it, then the name', (
    tester,
  ) async {
    server.profile = const UserProfile(id: 'anna-id');
    await openApp(tester, route: AppRoute.signIn, accounts: server);
    await tap(tester, find.text('Hesabın yoxdur? Qeydiyyatdan keç'));
    await type(tester, ['anna@example.com', '12345678']);
    expect(find.text('Poçtunu yoxla'), findsOneWidget);

    server.happen(const UserSignedIn(anna));
    await tester.pumpAndSettle();
    expect(onScreen(PickHandleScreen), findsOneWidget);

    await type(tester, ['Anna K']);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    expect(server.asked, contains('pickHandle annak'));
    expect(onScreen(ProfileScreen), findsOneWidget);
    expect(onScreen(SignInScreen), findsNothing);
    expect(find.text('@annak'), findsOneWidget);
  });

  testWidgets('a taken name can be changed', (tester) async {
    server.profile = const UserProfile(id: 'anna-id');
    await openApp(tester, route: AppRoute.profile, accounts: server);
    server.happen(const UserSignedIn(anna));
    await tester.pumpAndSettle();
    expect(onScreen(PickHandleScreen), findsOneWidget);

    server.failure = const AccountFailure(AccountProblem.handleTaken);
    await type(tester, ['anna']);

    expect(find.text('Bu ad tutulub. Başqasını seç.'), findsOneWidget);
  });

  testWidgets('a forgotten password: the email, then a new one', (
    tester,
  ) async {
    await openApp(tester, route: AppRoute.signIn, accounts: server);
    await tap(tester, find.text('Şifrəni unutmusan?'));
    await type(tester, ['anna@example.com']);
    expect(server.asked, ['sendPasswordLink anna@example.com']);

    server.happen(const UserSignedIn(anna, needsNewPassword: true));
    await tester.pumpAndSettle();
    expect(onScreen(NewPasswordScreen), findsOneWidget);

    await type(tester, ['87654321']);
    expect(server.asked, contains('changePassword'));
    expect(onScreen(NewPasswordScreen), findsNothing);
    expect(find.text('@anna'), findsOneWidget);
  });

  testWidgets('an old link opens the sign-in page and says so', (tester) async {
    await openApp(tester, route: AppRoute.diary, accounts: server);

    server.happen(const LinkExpired());
    await tester.pumpAndSettle();

    expect(onScreen(SignInScreen), findsOneWidget);
    expect(find.text('Link köhnəlib. Yenisini istə.'), findsOneWidget);
  });

  testWidgets('Google and Apple show only when switched on', (tester) async {
    await openApp(tester, route: AppRoute.signIn, accounts: server);
    expect(find.text('Google ilə davam et'), findsNothing);
    expect(find.text('Apple ilə davam et'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await openApp(
      tester,
      route: AppRoute.signIn,
      accounts: server,
      features: {Feature.googleSignIn},
    );
    expect(find.text('Apple ilə davam et'), findsNothing);

    await tap(tester, find.text('Google ilə davam et'));
    expect(server.asked, ['continueWith google']);
  });

  testWidgets('logging out closes the account page', (tester) async {
    server.user = anna;
    await openApp(tester, route: AppRoute.profile, accounts: server);
    await tap(tester, find.byIcon(Icons.settings_outlined));
    expect(find.text('anna@example.com'), findsOneWidget);

    await tap(tester, find.text('Hesabdan çıx'));

    expect(onScreen(AccountScreen), findsNothing);
    expect(find.text('Daxil ol'), findsOneWidget);
  });

  testWidgets('the account is deleted only after a question', (tester) async {
    server.user = anna;
    await openApp(tester, route: AppRoute.account, accounts: server);

    await tap(tester, find.text('Hesabı sil'));
    await tap(tester, find.text('Ləğv et'));
    expect(server.asked, isNot(contains('deleteAccount')));

    await tap(tester, find.text('Hesabı sil'));
    await tester.tap(find.text('Hesabı sil').last);
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(server.asked, contains('deleteAccount'));
    expect(
      find.textContaining('Hesab silindi.', findRichText: true),
      findsWidgets,
    );
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(onScreen(ProfileScreen), findsOneWidget);
  });
}
