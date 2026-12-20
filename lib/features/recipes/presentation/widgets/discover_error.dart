import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/ink_pill_button.dart';

/// What Discover shows when the recipes can't be read, with a button to try
/// again.
class DiscoverError extends StatelessWidget {
  const new({required this.error, required this.onRetry, super.key});

  /// What went wrong. Without internet, the text says so.
  final Object error;

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSide,
        DiscoverLayout.stateTop,
        AppSpacing.screenSide,
        0,
      ),
      child: Column(
        spacing: AppSpacing.gap18,
        children: [
          Text(
            error is NetworkFailure
                ? texts.discoverOffline
                : texts.discoverLoadError,
            textAlign: .center,
            style: AppTypography.body.copyWith(color: colors.onSurface),
          ),
          InkPillButton(label: texts.retry, onTap: onRetry),
        ],
      ),
    );
  }
}
