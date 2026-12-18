import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/like_button.dart';
import 'package:mise/features/recipes/presentation/widgets/swipe_layout.dart';

/// Under the deck: skip on the left, favorite on the right, on the side the
/// card would fly to, and a hint to swipe between them.
class SwipeButtons extends StatelessWidget {
  const new({
    required this.isFavorite,
    required this.likes,
    required this.onSkip,
    required this.onFavorite,
    super.key,
  });

  final bool isFavorite;

  /// Goes up with every like, which plays the burst.
  final int likes;
  final VoidCallback onSkip;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      spacing: AppSpacing.gap18,
      children: [
        _SkipButton(onTap: onSkip),
        const Flexible(child: _SwipeHint()),
        LikeButton(isFavorite: isFavorite, likes: likes, onTap: onFavorite),
      ],
    );
  }
}

class _SkipButton extends StatelessWidget {
  const new({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: AppLocalizations.of(context).nextRecipe,
      child: Container(
        width: SwipeLayout.button,
        height: SwipeLayout.button,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: .circle,
          boxShadow: AppShadows.soft,
        ),
        child: const Icon(Icons.close_rounded, size: SwipeLayout.buttonIcon),
      ),
    );
  }
}

/// "← Swipe →". The buttons already say it to screen readers.
class _SwipeHint extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: FittedBox(
        fit: .scaleDown,
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap6,
          children: [
            const Icon(Icons.arrow_back_rounded, size: SwipeLayout.hintArrow),
            Text(
              AppLocalizations.of(context).swipeHint,
              style: AppTypography.labelStrong,
            ),
            const Icon(
              Icons.arrow_forward_rounded,
              size: SwipeLayout.hintArrow,
            ),
          ],
        ),
      ),
    );
  }
}
