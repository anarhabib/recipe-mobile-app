import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/profile/domain/services/handle_rules.dart';
import 'package:mise/features/profile/domain/services/sign_in_rules.dart';

void main() {
  test('a name has 3 to 20 small letters, digits or _', () {
    for (final good in ['ali', 'a_1', 'anna_2026', 'a' * 20]) {
      expect(HandleRules.isValid(good), isTrue, reason: good);
    }
    for (final bad in ['', 'al', '1ali', '_ali', 'Ali', 'əli', 'a' * 21]) {
      expect(HandleRules.isValid(bad), isFalse, reason: bad);
    }
  });

  test('typing leaves out what a name can not have', () {
    expect(HandleRules.clean('@Anna K.'), 'annak');
    expect(HandleRules.clean('Şəhla'), 'hla');
    expect(HandleRules.clean('a' * 30), 'a' * 20);
  });

  test('an email needs an @ and a domain', () {
    expect(SignInRules.isEmail('anna@example.com'), isTrue);
    for (final bad in ['', 'anna', 'anna@example', 'an na@example.com']) {
      expect(SignInRules.isEmail(bad), isFalse, reason: bad);
    }
  });

  test('a new password has at least 8 characters', () {
    expect(SignInRules.isLongEnough('1234567'), isFalse);
    expect(SignInRules.isLongEnough('12345678'), isTrue);
  });
}
