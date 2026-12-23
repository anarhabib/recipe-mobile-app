import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/profile/domain/entities/user_profile.dart';

import '../../../../app/fake_account_repository.dart';
import '../../../../app/open_app.dart';

/// The profile photo, from the header on Profile.
void main() {
  late FakeAccountRepository accounts;

  Future<void> open(WidgetTester tester) async {
    usePhone(tester);
    accounts = FakeAccountRepository(
      user: anna,
      profile: const UserProfile(id: 'anna-id', handle: 'anna'),
    );
    await openApp(
      tester,
      route: AppRoute.profile,
      accounts: accounts,
      pickOwnPhoto: (_) async => Ok(Uint8List(4)),
    );
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('a photo is added and taken away', (tester) async {
    await open(tester);

    await tap(tester, find.bySemanticsLabel('Profil şəkli əlavə et'));
    expect(find.text('Şəkli sil'), findsNothing);
    await tap(tester, find.text('Qalereyadan seç'));
    expect(accounts.asked, contains('changePhoto'));

    await tap(tester, find.bySemanticsLabel('Profil şəklini dəyiş'));
    await tap(tester, find.text('Şəkli sil'));
    expect(accounts.asked, contains('removePhoto'));
    expect(find.bySemanticsLabel('Profil şəkli əlavə et'), findsOneWidget);
  });

  testWidgets('without internet a toast says it was not saved', (tester) async {
    await open(tester);
    accounts.failure = const NetworkFailure();

    await tap(tester, find.bySemanticsLabel('Profil şəkli əlavə et'));
    await tap(tester, find.text('Şəkil çək'));

    expect(find.byType(AppToast), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });
}
