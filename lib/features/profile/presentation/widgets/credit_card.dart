import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/profile/domain/entities/photo_credit.dart';
import 'package:nush/features/profile/presentation/widgets/credit_link.dart';
import 'package:nush/features/profile/presentation/widgets/credit_photo.dart';
import 'package:nush/features/profile/presentation/widgets/profile_card.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// One photo with its author, and links to the original and the license.
class CreditCard extends StatelessWidget {
  const new({
    required this.credit,
    required this.image,
    required this.name,
    required this.onLinkTap,
    super.key,
  });

  final PhotoCredit credit;

  /// The photo's file name on the server.
  final String image;

  /// The dish on the photo, in the app's language.
  final String name;
  final ValueChanged<Uri> onLinkTap;

  @override
  Widget build(BuildContext context) {
    return ProfileCard(
      borderRadius: ProfileLayout.creditRadius,
      inset: ProfileLayout.creditInset,
      child: Row(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap12,
        children: [
          CreditPhoto(image: image),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: ProfileLayout.textGap,
              children: [
                _CreditText(credit: credit, name: name),
                _Links(credit: credit, name: name, onLinkTap: onLinkTap),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The dish, who took the photo and the photo's own title.
class _CreditText extends StatelessWidget {
  const new({required this.credit, required this.name});

  final PhotoCredit credit;
  final String name;

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Column(
      crossAxisAlignment: .start,
      spacing: ProfileLayout.textGap,
      children: [
        Text(name, style: AppTypography.titleSmall),
        Text(
          AppLocalizations.of(context).creditsAuthor(credit.author),
          style: AppTypography.caption,
        ),
        Text(
          credit.originalTitle,
          style: AppTypography.captionSmall.copyWith(color: muted),
        ),
      ],
    );
  }
}

class _Links extends StatelessWidget {
  const new({
    required this.credit,
    required this.name,
    required this.onLinkTap,
  });

  final PhotoCredit credit;
  final String name;
  final ValueChanged<Uri> onLinkTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    // Side by side, or under each other when the text is large.
    return Wrap(
      spacing: AppSpacing.gap8,
      children: [
        CreditLink(
          text: texts.creditsOriginal,
          semanticLabel: texts.creditsOriginalLabel(name),
          onTap: () => onLinkTap(credit.originalLink),
        ),
        CreditLink(
          text: credit.license,
          semanticLabel: texts.creditsLicenseLabel(name, credit.license),
          onTap: () => onLinkTap(credit.licenseLink),
        ),
      ],
    );
  }
}
