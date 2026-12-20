import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The small red button behind a row that is swiped to the left. It grows
/// with the room the row leaves.
class RemoveKnob extends StatelessWidget {
  const new({required this.reveal, required this.onTap, super.key});

  static const _size = 44.0;
  static const _icon = 20.0;

  /// From 0, when the row covers it, to 1.
  final double reveal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (reveal <= 0) return const SizedBox.shrink();

    // Screen readers remove the row with an action of the row itself.
    return ExcludeSemantics(
      child: Opacity(
        opacity: reveal,
        child: Transform.scale(
          scale: reveal,
          alignment: .centerRight,
          child: Pressable(
            onTap: onTap,
            child: SizedBox(
              width: AppSpacing.tapTarget,
              child: Center(
                child: Container(
                  width: _size,
                  height: _size,
                  decoration: BoxDecoration(
                    color: AppPalette.of(context).tomato,
                    shape: .circle,
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: _icon,
                    color: Theme.of(context).colorScheme.surface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
