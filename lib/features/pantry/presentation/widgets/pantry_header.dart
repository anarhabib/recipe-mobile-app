import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The title and what the pantry is for.
class PantryHeader extends StatelessWidget {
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
          child: Text(texts.pantry, style: AppTypography.h1),
        ),
        // Ink, not muted: a strong glow is behind it.
        Text(texts.pantryIntro, style: AppTypography.body),
      ],
    );
  }
}
