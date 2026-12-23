import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/account_problem.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/presentation/providers/sign_in_controller.dart';
import 'package:nush/features/profile/presentation/widgets/account_button.dart';
import 'package:nush/features/profile/presentation/widgets/account_field.dart';
import 'package:nush/features/profile/presentation/widgets/account_problem_note.dart';
import 'package:nush/features/profile/presentation/widgets/password_field.dart';

/// The email and password fields with their button. The typed text stays
/// when the user goes from logging in to signing up.
class SignInFormView extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<SignInFormView> createState() => _SignInFormViewState();
}

class _SignInFormViewState extends ConsumerState<SignInFormView> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  void _submit() {
    FocusScope.of(context).unfocus();
    ref
        .read(signInControllerProvider.notifier)
        .submit(email: _email.text, password: _password.text)
        .ignore();
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final state = ref.watch(signInControllerProvider);
    final account = ref.watch(accountStoreProvider);
    final isForgot = state.form == .forgot;
    final problem =
        state.problem ??
        (account.hasExpiredLink ? AccountProblem.linkExpired : null);

    return AutofillGroup(
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap12,
        children: [
          AccountField(
            controller: _email,
            hint: texts.fieldEmail,
            autofillHints: const [AutofillHints.email],
            keyboardType: TextInputType.emailAddress,
            action: isForgot ? .done : .next,
            onSubmitted: isForgot ? _submit : null,
          ),
          if (!isForgot)
            PasswordField(
              controller: _password,
              isNew: state.form == .signUp,
              onSubmitted: _submit,
            ),
          if (problem != null) AccountProblemNote(problem: problem),
          AccountButton(
            label: switch (state.form) {
              .logIn => texts.accountLogIn,
              .signUp => texts.signUpButton,
              .forgot => texts.forgotButton,
            },
            // Signed in, the page closes as soon as the profile is here.
            isBusy: state.isBusy || account.isSignedIn,
            onTap: _submit,
          ),
        ],
      ),
    );
  }
}
