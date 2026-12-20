import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:mise/features/profile/presentation/back_to_profile.dart';
import 'package:mise/features/profile/presentation/providers/sign_in_controller.dart';
import 'package:mise/features/profile/presentation/providers/sign_in_state.dart';
import 'package:mise/features/profile/presentation/widgets/account_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_header.dart';
import 'package:mise/features/profile/presentation/widgets/sign_in_form_view.dart';
import 'package:mise/features/profile/presentation/widgets/sign_in_links.dart';
import 'package:mise/features/profile/presentation/widgets/sign_in_providers.dart';

/// Logging in, signing up and asking for a new password, on one page.
class SignInScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Closes by itself once the user is signed in. When something is still
    // missing, such as the @name, the app opens that page instead.
    ref.listen(accountStoreProvider, (_, account) {
      if (!account.isSignedIn || account.isLoading) return;
      if (account.needsHandle || account.needsNewPassword) return;

      backToProfile(context);
    });

    final state = ref.watch(signInControllerProvider);
    final controller = ref.read(signInControllerProvider.notifier);
    final sentTo = state.sentTo;
    final hasProviders = SignInProviders.isAnyOn(
      ref.watch(featureFlagsProvider),
    );

    return LightPage(
      onBack: () => backToProfile(context),
      children: sentTo != null
          ? _sent(context, sentTo, onLogIn: () => controller.show(.logIn))
          : [
              RiseIn(
                key: ValueKey(state.form),
                child: _Title(form: state.form),
              ),
              if (hasProviders && state.form != .forgot)
                RiseIn(
                  key: const ValueKey('providers'),
                  order: 1,
                  child: SignInProviders(onPicked: controller.continueWith),
                ),
              const RiseIn(
                key: ValueKey('form'),
                order: 2,
                child: SignInFormView(),
              ),
              RiseIn(
                key: const ValueKey('links'),
                order: 3,
                child: SignInLinks(form: state.form, onShow: controller.show),
              ),
            ],
    );
  }

  /// Tells where the email went, with a way back to logging in.
  static List<Widget> _sent(
    BuildContext context,
    String email, {
    required VoidCallback onLogIn,
  }) {
    final texts = AppLocalizations.of(context);

    return [
      RiseIn(
        key: const ValueKey('sent'),
        child: AccountHeader(
          title: texts.emailSentTitle,
          text: texts.emailSentText(email),
        ),
      ),
      RiseIn(
        key: const ValueKey('sent button'),
        order: 1,
        child: AccountButton(label: texts.accountLogIn, onTap: onLogIn),
      ),
    ];
  }
}

class _Title extends StatelessWidget {
  const new({required this.form});

  final SignInForm form;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return AccountHeader(
      title: switch (form) {
        .logIn => texts.accountLogIn,
        .signUp => texts.signUpTitle,
        .forgot => texts.forgotTitle,
      },
      text: form == .forgot ? texts.forgotIntro : texts.signInIntro,
    );
  }
}
