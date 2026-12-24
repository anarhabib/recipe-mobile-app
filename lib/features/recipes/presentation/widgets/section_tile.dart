import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';

/// One section in the sheet: its round picture with the name below. The open
/// one has a ring around it.
class SectionTile extends StatelessWidget {
  const new({
    required this.label,
    required this.picture,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  /// The round picture's width.
  static const pictureSize = 60.0;

  static const _ring = 2.0;
  static const _ringGap = 3.0;

  final String label;
  final Widget picture;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = Theme.of(context).colorScheme.onSurface;

    return Semantics(
      selected: isSelected,
      child: Pressable(
        onTap: onTap,
        child: Column(
          spacing: AppSpacing.gap6,
          children: [
            Container(
              padding: const .all(_ringGap),
              decoration: BoxDecoration(
                shape: .circle,
                border: Border.all(
                  color: isSelected ? ink : ink.withValues(alpha: 0),
                  width: _ring,
                ),
              ),
              child: picture,
            ),
            _Name(label),
          ],
        ),
      ),
    );
  }
}

/// Two words go on two lines. One long word shrinks instead of breaking in
/// the middle.
class _Name extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label,
      textAlign: .center,
      style: AppTypography.captionStrong,
    );

    return label.contains(' ') ? text : FittedBox(fit: .scaleDown, child: text);
  }
}
