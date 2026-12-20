import 'package:flutter/widgets.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/profile/presentation/providers/sign_in_state.dart';
import 'package:mise/features/profile/presentation/widgets/account_text_link.dart';

/// The ways from one form of the sign-in page to the others.
class SignInLinks extends StatelessWidget {
  const new({required this.form, required this.onShow, super.key});

  final SignInForm form;
  final ValueChanged<SignInForm> onShow;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      children: [
        if (form == .logIn) ...[
          AccountTextLink(
            label: texts.signInToSignUp,
            onTap: () => onShow(.signUp),
          ),
          AccountTextLink(
            label: texts.signInForgot,
            onTap: () => onShow(.forgot),
          ),
        ] else
          AccountTextLink(
            label: texts.signInToLogIn,
            onTap: () => onShow(.logIn),
          ),
      ],
    );
  }
}
