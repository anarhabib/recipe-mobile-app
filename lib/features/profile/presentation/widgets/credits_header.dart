import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';

/// The title and where the photos come from.
class CreditsHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        Semantics(
          header: true,
          child: Text(texts.profileCredits, style: AppTypography.h1),
        ),
        // Ink, not muted: a strong glow is behind it.
        Text(texts.creditsIntro, style: AppTypography.body),
      ],
    );
  }
}
