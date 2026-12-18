import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The quiet cross at the end of a row that can be removed, in a 48 px tap
/// area.
class RemoveButton extends StatelessWidget {
  const new({required this.semanticLabel, required this.onTap, super.key});

  static const _iconSize = 18.0;

  /// Says what is removed, for screen readers.
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Icon(
          Icons.close_rounded,
          size: _iconSize,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
