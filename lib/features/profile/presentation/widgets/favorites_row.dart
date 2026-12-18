import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/profile/presentation/widgets/profile_card.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// The glass row on Profile that opens the saved recipes.
class FavoritesRow extends StatelessWidget {
  const new({required this.count, required this.onTap, super.key});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    // The title and the number are read as one button.
    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        pressedScale: ProfileLayout.rowPressedScale,
        child: ProfileCard(
          borderRadius: ProfileLayout.rowRadius,
          inset: ProfileLayout.rowInset,
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              const _HeartCircle(),
              Expanded(
                child: Text(texts.favorites, style: AppTypography.titleSmall),
              ),
              Text(
                texts.favoritesCount(count),
                style: AppTypography.caption.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeartCircle extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Container(
      width: ProfileLayout.rowCircle,
      height: ProfileLayout.rowCircle,
      decoration: BoxDecoration(color: palette.oliveTint, shape: .circle),
      child: Icon(
        Icons.favorite_rounded,
        size: ProfileLayout.rowIcon,
        color: palette.tomato,
      ),
    );
  }
}
