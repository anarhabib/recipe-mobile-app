import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/features/profile/data/sources/account_failures.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  AccountProblem problemOf(Exception error) {
    return AccountProblem.of(AccountFailures.of(error));
  }

  test("the server's codes become problems we can explain", () {
    const codes = {
      'invalid_credentials': AccountProblem.wrongLogin,
      'email_not_confirmed': AccountProblem.emailNotConfirmed,
      'user_already_exists': AccountProblem.emailTaken,
      'email_address_not_authorized': AccountProblem.emailNotAllowed,
      'weak_password': AccountProblem.weakPassword,
      'over_email_send_rate_limit': AccountProblem.tooManyTries,
      'something_new': AccountProblem.unknown,
    };

    for (final MapEntry(key: code, value: problem) in codes.entries) {
      expect(problemOf(AuthApiException('', code: code)), problem);
    }
  });

  test('an old link has its code in the place of the status', () {
    expect(
      problemOf(
        const AuthException(
          'Email link is invalid or has expired',
          statusCode: 'otp_expired',
          code: 'access_denied',
        ),
      ),
      AccountProblem.linkExpired,
    );
  });

  test('a taken or reserved name is taken', () {
    for (final code in ['23505', '23514']) {
      expect(
        problemOf(PostgrestException(message: '', code: code)),
        AccountProblem.handleTaken,
      );
    }
  });

  test('no answer means offline', () {
    expect(problemOf(TimeoutException('')), AccountProblem.offline);
    expect(problemOf(AuthRetryableFetchException()), AccountProblem.offline);
  });
}
