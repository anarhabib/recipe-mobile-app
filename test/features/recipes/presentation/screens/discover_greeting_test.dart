import 'package:flutter_test/flutter_test.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/profile/domain/entities/account_change.dart';

import '../../../../app/fake_account_repository.dart';
import '../../../../app/open_app.dart';

void main() {
  testWidgets('greets by name until the user signs out', (tester) async {
    final accounts = FakeAccountRepository(
      user: anna.copyWith(fullName: 'Anna Smith'),
    );
    await openApp(
      tester,
      language: 'az',
      route: AppRoute.discover,
      accounts: accounts,
    );
    // The server has no @name yet, so the app asks for one first.
    goTo(tester, AppRoute.discover);
    await tester.pumpAndSettle();

    expect(find.text('Salam, Anna!'), findsOneWidget);
    expect(find.text('Salam!'), findsNothing);

    accounts.happen(const UserSignedOut());
    await tester.pumpAndSettle();

    expect(find.text('Salam!'), findsOneWidget);
    expect(find.text('Salam, Anna!'), findsNothing);
  });
}
