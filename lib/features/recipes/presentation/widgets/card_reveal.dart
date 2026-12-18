import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// Opens a photo card: it fades in and rises while its round window grows
/// from 78% to the full height (animation 7). The content doesn't move
/// inside the window; more of its top appears.
class CardReveal extends StatelessWidget {
  const new({
    required this.progress,
    required this.height,
    required this.child,
    super.key,
  });

  /// 0 is hidden, 1 is the card at rest.
  final Animation<double> progress;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final card = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: DiscoverLayout.cardRadius,
        boxShadow: AppShadows.photoCard,
      ),
      child: ClipRRect(
        borderRadius: DiscoverLayout.cardRadius,
        child: OverflowBox(
          alignment: .bottomCenter,
          minHeight: height,
          maxHeight: height,
          child: child,
        ),
      ),
    );

    return SizedBox(
      height: height,
      child: FadeTransition(
        opacity: progress,
        child: AnimatedBuilder(
          animation: progress,
          child: card,
          builder: (context, card) {
            final rest = 1 - progress.value;

            return Transform.translate(
              offset: Offset(0, DiscoverLayout.revealRise * rest),
              child: Padding(
                padding: .only(top: height * DiscoverLayout.revealInset * rest),
                child: card,
              ),
            );
          },
        ),
      ),
    );
  }
}
