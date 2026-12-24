import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/presentation/widgets/like_button.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';

/// Under the deck: skip on the left, favorite on the right, on the side the
/// card would fly to, and [middle] between them.
class SwipeButtons extends StatelessWidget {
  const new({
    required this.isFavorite,
    required this.likes,
    required this.onSkip,
    required this.onFavorite,
    required this.middle,
    super.key,
  });

  final bool isFavorite;

  /// Goes up with every like, which plays the burst.
  final int likes;
  final VoidCallback onSkip;
  final VoidCallback onFavorite;

  /// The button that opens the sections.
  final Widget middle;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap12,
      children: [
        _SkipButton(onTap: onSkip),
        Expanded(child: Center(child: middle)),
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
