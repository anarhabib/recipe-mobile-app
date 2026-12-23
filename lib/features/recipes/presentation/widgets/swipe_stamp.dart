import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_motion.dart';

/// Says what letting go will do: "Favorite" when the card is dragged right,
/// "Skip" when it is dragged left. It grows in with the drag.
class SwipeStamp extends StatelessWidget {
  const new({required this.motion, required this.width, super.key});

  final SwipeMotion motion;

  /// The card's width.
  final double width;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: motion.changes,
          builder: (context, _) {
            final progress = motion.progress(width);
            if (progress == 0) return const SizedBox();

            const from = SwipeLayout.stampScaleFrom;

            return Center(
              child: Opacity(
                opacity: progress,
                child: Transform.scale(
                  scale: from + (1 - from) * progress,
                  child: _Stamp(isFavorite: motion.offset > 0),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Stamp extends StatelessWidget {
  const new({required this.isFavorite});

  final bool isFavorite;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const .symmetric(
        horizontal: AppSpacing.gap22,
        vertical: AppSpacing.gap12,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.pill,
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap8,
        children: [
          Icon(
            isFavorite ? Icons.favorite_rounded : Icons.close_rounded,
            size: SwipeLayout.stampIcon,
            color: isFavorite
                ? AppPalette.of(context).tomato
                : colors.onSurface,
          ),
          Text(
            isFavorite ? texts.swipeSave : texts.swipeSkip,
            style: AppTypography.h2,
          ),
        ],
      ),
    );
  }
}
