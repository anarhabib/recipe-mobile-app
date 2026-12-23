import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/data/repositories/account_repository_provider.dart';
import 'package:nush/features/profile/domain/entities/sign_in_provider.dart';
import 'package:nush/features/profile/domain/services/sign_in_rules.dart';
import 'package:nush/features/profile/presentation/providers/sign_in_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sign_in_controller.g.dart';

/// Checks what was typed on the sign-in page and sends it.
///
/// It doesn't say who is signed in: that comes from `accountStoreProvider`.
@riverpod
class SignInController extends _$SignInController {
  @override
  SignInState build() => const SignInState();

  /// Shows another form, without the last one's problem.
  void show(SignInForm form) {
    ref.read(accountStoreProvider.notifier).forgetExpiredLink();
    state = SignInState(form: form);
  }

  Future<void> submit({required String email, required String password}) async {
    if (state.isBusy) return;

    final address = email.trim();
    final problem = _check(address, password);
    if (problem != null) {
      state = state.copyWith(problem: problem);

      return;
    }

    final repository = ref.read(accountRepositoryProvider);
    final form = state.form;
    final isDone = await _run(
      () => switch (form) {
        .logIn => repository.logIn(email: address, password: password),
        .signUp => repository.signUp(email: address, password: password),
        .forgot => repository.sendPasswordLink(address),
      },
    );
    if (isDone && form != .logIn) state = state.copyWith(sentTo: address);
  }

  Future<void> continueWith(SignInProvider provider) async {
    if (state.isBusy) return;

    await _run(
      () => ref.read(accountRepositoryProvider).continueWith(provider),
    );
  }

  AccountProblem? _check(String email, String password) {
    if (!SignInRules.isEmail(email)) return .badEmail;

    return switch (state.form) {
      .logIn when password.isEmpty => .wrongLogin,
      .signUp when !SignInRules.isLongEnough(password) => .shortPassword,
      _ => null,
    };
  }

  /// Gives true when it worked and the page is still open.
  Future<bool> _run(Future<Result<void>> Function() ask) async {
    ref.read(accountStoreProvider.notifier).forgetExpiredLink();
    state = state.copyWith(isBusy: true, problem: null);
    final result = await ask();
    if (!ref.mounted) return false;

    state = state.copyWith(
      isBusy: false,
      problem: switch (result) {
        Ok() => null,
        Err(:final failure) => AccountProblem.of(failure),
      },
    );

    return result is Ok;
  }
}
