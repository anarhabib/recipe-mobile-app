import 'package:mise/core/errors/failure.dart';

/// What can go wrong with an account, as far as the user can do something
/// about it. Screens turn each one into a text.
enum AccountProblem {
  badEmail,
  shortPassword,
  wrongLogin,
  emailNotConfirmed,
  emailTaken,

  /// The server sends no emails to this address. Until we have our own email
  /// service, that is everyone outside our Supabase team.
  emailNotAllowed,
  weakPassword,
  samePassword,
  badHandle,
  handleTaken,
  tooManyTries,
  linkExpired,
  offline,
  unknown;

  static AccountProblem of(Failure failure) {
    return switch (failure) {
      AccountFailure(:final problem) => problem,
      NetworkFailure() => offline,
      DataFailure() ||
      NotFoundFailure() ||
      FoodAiFailure() ||
      BadWordsFailure() => unknown,
    };
  }
}
