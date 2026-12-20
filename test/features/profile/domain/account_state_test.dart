import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/profile/domain/entities/account_state.dart';
import 'package:mise/features/profile/domain/entities/signed_in_user.dart';
import 'package:mise/features/profile/domain/entities/user_profile.dart';
import 'package:mise/features/profile/domain/services/avatar_url.dart';

void main() {
  AccountState accountOf({String? fullName, String? handle}) {
    return AccountState(
      user: SignedInUser(id: '1', email: 'a@example.com', fullName: fullName),
      profile: UserProfile(id: '1', handle: handle),
    );
  }

  test('the first word of the full name is the first name', () {
    final account = accountOf(fullName: ' Anna  Maria Smith ', handle: 'anna');

    expect(account.firstName, 'Anna');
  });

  test('without a full name it is the picked name', () {
    expect(accountOf(handle: 'anna_s').firstName, 'anna_s');
    expect(accountOf(fullName: ' ', handle: 'anna_s').firstName, 'anna_s');
  });

  test('without any name, or an account, it is null', () {
    expect(accountOf().firstName, isNull);
    expect(const AccountState().firstName, isNull);
  });

  test("Google's photo is asked for in our size", () {
    expect(
      AvatarUrl.sharp('https://lh3.googleusercontent.com/a/x=s96-c'),
      'https://lh3.googleusercontent.com/a/x=s288-c',
    );
    expect(AvatarUrl.sharp('https://a.b/me.jpg'), 'https://a.b/me.jpg');
    expect(AvatarUrl.sharp('http://a.b/me.jpg'), isNull);
    expect(AvatarUrl.sharp(''), isNull);
  });
}
