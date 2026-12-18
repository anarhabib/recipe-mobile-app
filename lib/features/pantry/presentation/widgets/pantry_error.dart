import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_layout.dart';

/// Shown when the ingredients can't be read, with a button to try again.
class PantryError extends StatelessWidget {
  const new({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const .only(top: PantryLayout.errorTop),
      child: Column(
        spacing: AppSpacing.gap18,
        children: [
          Text(
            texts.pantryLoadError,
            textAlign: .center,
            style: AppTypography.body,
          ),
          Pressable(
            onTap: onRetry,
            child: Container(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.tapTarget,
              ),
              padding: const .symmetric(horizontal: AppSpacing.gap22),
              decoration: BoxDecoration(
                color: colors.inverseSurface,
                borderRadius: AppRadii.pill,
              ),
              // As wide as its text, and centered in the 48 px height.
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(
                  texts.retry,
                  style: AppTypography.labelStrong.copyWith(
                    color: colors.onInverseSurface,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
