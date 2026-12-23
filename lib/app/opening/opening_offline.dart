import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/rise_in.dart';

/// At the bottom of the olive opening when the first photos can't be loaded:
/// why the app waits, and a white button to try again.
class OpeningOffline extends StatelessWidget {
  const new({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    // Material gives the texts a plain style: there is no page here.
    return Material(
      type: .transparency,
      child: SafeArea(
        minimum: const .all(AppSpacing.screenSide),
        child: Align(
          alignment: .bottomCenter,
          child: RiseIn(
            child: Column(
              mainAxisSize: .min,
              spacing: AppSpacing.gap18,
              children: [
                Text(
                  texts.openingOffline,
                  textAlign: .center,
                  style: AppTypography.body.copyWith(color: colors.onPrimary),
                ),
                _RetryButton(label: texts.retry, onTap: onRetry),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RetryButton extends StatelessWidget {
  const new({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
        padding: const .symmetric(horizontal: AppSpacing.gap22),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadii.pill,
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            style: AppTypography.labelStrong.copyWith(color: colors.onSurface),
          ),
        ),
      ),
    );
  }
}
