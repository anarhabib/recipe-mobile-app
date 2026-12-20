import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/errors/account_problem.dart';

part 'sign_in_state.freezed.dart';

/// What the sign-in page is used for right now.
enum SignInForm { logIn, signUp, forgot }

/// What the sign-in page shows, except for the typed text.
@freezed
abstract class SignInState with _$SignInState {
  const factory({
    @Default(SignInForm.logIn) SignInForm form,
    @Default(false) bool isBusy,
    AccountProblem? problem,

    /// The address an email with a link was sent to. The page then says to
    /// look there.
    String? sentTo,
  }) = _SignInState;
}
