import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/looping_arrow.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';

/// The white circle with an ↗ arrow on a photo card. The arrow loops once
/// when the card is pressed (animation 35).
class ArrowKnob extends StatelessWidget {
  const new({required this.isPressed, super.key});

  final bool isPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ClipOval(
      child: Container(
        width: DiscoverLayout.knobSize,
        height: DiscoverLayout.knobSize,
        color: colors.surface,
        alignment: .center,
        child: LoopingArrow(
          isPressed: isPressed,
          size: DiscoverLayout.knobArrow,
          color: colors.onSurface,
        ),
      ),
    );
  }
}
