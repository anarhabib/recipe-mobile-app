import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The round corners, shadow and height of a photo card.
class PhotoCardFrame extends StatelessWidget {
  const new({required this.height, required this.child, super.key});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: DiscoverLayout.cardRadius,
          boxShadow: AppShadows.photoCard,
        ),
        child: ClipRRect(borderRadius: DiscoverLayout.cardRadius, child: child),
      ),
    );
  }
}
