import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Turns the errors of Supabase into ours.
abstract final class AccountFailures {
  /// PostgreSQL's codes for "already exists" and "breaks a check".
  static const _duplicate = '23505';
  static const _brokenCheck = '23514';

  static const Map<String, AccountProblem> _problems = {
    'invalid_credentials': AccountProblem.wrongLogin,
    'email_not_confirmed': AccountProblem.emailNotConfirmed,
    'user_already_exists': AccountProblem.emailTaken,
    'email_exists': AccountProblem.emailTaken,
    'email_address_invalid': AccountProblem.badEmail,
    'email_address_not_authorized': AccountProblem.emailNotAllowed,
    'weak_password': AccountProblem.weakPassword,
    'same_password': AccountProblem.samePassword,
    'over_request_rate_limit': AccountProblem.tooManyTries,
    'over_email_send_rate_limit': AccountProblem.tooManyTries,
    'otp_expired': AccountProblem.linkExpired,
    'flow_state_expired': AccountProblem.linkExpired,
    'flow_state_not_found': AccountProblem.linkExpired,
    'bad_code_verifier': AccountProblem.linkExpired,
  };

  static Failure of(Exception error) {
    return switch (error) {
      AuthRetryableFetchException() => NetworkFailure(error),
      AuthException() => _ofAuth(error),
      // A reserved name looks taken: the form was checked in the app.
      PostgrestException(code: _duplicate || _brokenCheck) => AccountFailure(
        AccountProblem.handleTaken,
        error,
      ),
      PostgrestException() || FormatException() => DataFailure(error),
      _ => NetworkFailure(error),
    };
  }

  static Failure _ofAuth(AuthException error) {
    // An error inside a link has its code in the place of the status.
    final problem = _problems[error.code] ?? _problems[error.statusCode];

    return problem == null
        ? DataFailure(error)
        : AccountFailure(problem, error);
  }
}
