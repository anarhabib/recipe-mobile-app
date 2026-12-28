import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';

/// Opens the sheet where the user writes what the AI got wrong.
class FixResultButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.ctaHeight),
        decoration: BoxDecoration(
          color: AppPalette.of(context).oliveTint,
          borderRadius: AppRadii.pill,
        ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: AppSpacing.gap8,
          children: [
            const Icon(Icons.auto_awesome_rounded),
            Text(
              AppLocalizations.of(context).fixResult,
              style: AppTypography.button,
            ),
          ],
        ),
      ),
    );
  }
}
