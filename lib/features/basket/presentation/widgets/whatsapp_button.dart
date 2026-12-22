import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// The Basket's main button: ink, with WhatsApp's logo and what it does.
class WhatsAppButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  static const _logo = 'assets/icons/brands/whatsapp.svg';

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
        padding: const .symmetric(
          horizontal: AppSpacing.gap14,
          vertical: AppSpacing.gap8,
        ),
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          borderRadius: AppRadii.pill,
        ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: AppSpacing.gap10,
          children: [
            SvgPicture.asset(
              _logo,
              width: BasketLayout.shareLogo,
              height: BasketLayout.shareLogo,
              colorFilter: .mode(colors.onInverseSurface, .srcIn),
            ),
            Flexible(
              child: Text(
                AppLocalizations.of(context).shareListWhatsApp,
                textAlign: .center,
                style: AppTypography.button.copyWith(
                  color: colors.onInverseSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
