import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_back_button.dart';

/// The back button, the title and where the photos come from.
class CreditsHeader extends StatelessWidget {
  const new({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        GlassBackButton(onTap: onBack),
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
