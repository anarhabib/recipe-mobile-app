import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/core/errors/food_ai_problem.dart';

/// Why something the app asked for didn't work.
///
/// A failure holds no text for the user: every screen turns the failure's
/// type into a message from the ARB files, in the current language.
///
/// `sealed` means every kind of failure is listed in this file, so a
/// `switch` over a [Failure] must handle them all. Dart requires the
/// subclasses of a sealed class to be in the same file, which is why this
/// file holds more than one public class.
///
/// It is an [Exception], so a notifier can throw it and Riverpod shows it
/// as an error state.
sealed class Failure implements Exception {
  const new([this.cause]);

  /// The exception behind the failure, for the logs. Never shown to a user.
  final Object? cause;
}

/// The data could not be read or saved: a full disk, a missing file, broken
/// JSON or a value the app doesn't know, such as an unknown unit code.
final class DataFailure extends Failure {
  const new([super.cause]);

  @override
  String toString() => 'DataFailure($cause)';
}

/// The server couldn't be reached: no internet, or it took too long.
final class NetworkFailure extends Failure {
  const new([super.cause]);

  @override
  String toString() => 'NetworkFailure($cause)';
}

/// Nothing exists with the id the app asked for.
final class NotFoundFailure extends Failure {
  const new(this.id);

  final String id;

  @override
  String toString() => 'NotFoundFailure($id)';
}

/// A text for others has a word that isn't allowed.
final class BadWordsFailure extends Failure {
  const new([super.cause]);

  @override
  String toString() => 'BadWordsFailure($cause)';
}

/// The server refused something about the account, such as a wrong password.
final class AccountFailure extends Failure {
  const new(this.problem, [super.cause]);

  final AccountProblem problem;

  @override
  String toString() => 'AccountFailure(${problem.name}, $cause)';
}

/// The AI couldn't answer, such as after the last turn of a day.
final class FoodAiFailure extends Failure {
  const new(this.problem, [super.cause]);

  final FoodAiProblem problem;

  @override
  String toString() => 'FoodAiFailure(${problem.name}, $cause)';
}
