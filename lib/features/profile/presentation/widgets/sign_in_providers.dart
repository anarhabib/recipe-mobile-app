import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/profile/domain/entities/sign_in_provider.dart';
import 'package:nush/features/profile/presentation/widgets/account_glass_button.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// "Continue with Google" and "Continue with Apple", each only when its
/// switch is on. Ask [isAnyOn] first: with both off, there is nothing to show.
class SignInProviders extends ConsumerWidget {
  const new({required this.onPicked, super.key});

  static const _googleLogo = 'assets/icons/brands/google.svg';

  final ValueChanged<SignInProvider> onPicked;

  static bool isAnyOn(FeatureFlags flags) {
    return flags.isOn(Feature.googleSignIn) || flags.isOn(Feature.appleSignIn);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final flags = ref.watch(featureFlagsProvider);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        if (flags.isOn(Feature.appleSignIn))
          AccountGlassButton(
            label: texts.signInApple,
            icon: const Icon(Icons.apple, size: ProfileLayout.fieldIcon),
            onTap: () => onPicked(.apple),
          ),
        if (flags.isOn(Feature.googleSignIn))
          AccountGlassButton(
            label: texts.signInGoogle,
            icon: SvgPicture.asset(_googleLogo, width: ProfileLayout.brandIcon),
            onTap: () => onPicked(.google),
          ),
        Padding(
          padding: const .only(top: AppSpacing.gap8),
          child: Text(
            texts.signInOr,
            textAlign: .center,
            style: AppTypography.caption,
          ),
        ),
      ],
    );
  }
}
