import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/recipes/presentation/widgets/heart_pulse.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';

/// The round heart button under the swipe deck. When [likes] goes up, the
/// heart grows a little and springs back softly (animation 9).
class LikeButton extends StatelessWidget {
  const new({
    required this.isFavorite,
    required this.likes,
    required this.onTap,
    super.key,
  });

  final bool isFavorite;
  final int likes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      toggled: isFavorite,
      semanticLabel: AppLocalizations.of(context).favoriteButton,
      child: Container(
        width: SwipeLayout.button,
        height: SwipeLayout.button,
        decoration: BoxDecoration(
          color: colors.inverseSurface,
          shape: .circle,
          boxShadow: AppShadows.darkButton,
        ),
        child: HeartPulse(
          beats: likes,
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: SwipeLayout.buttonIcon,
            color: isFavorite
                ? AppPalette.of(context).saffron
                : colors.onInverseSurface,
          ),
        ),
      ),
    );
  }
}
