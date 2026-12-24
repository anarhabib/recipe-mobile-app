import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';

/// A named group of section tiles, four in a row. Nothing shows when it has
/// no tiles.
class SectionGroup extends StatelessWidget {
  const new({required this.title, required this.tiles, super.key});

  static const _perRow = 4;

  final String title;
  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    if (tiles.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: AppTypography.captionStrong.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            const gaps = AppSpacing.gap8 * (_perRow - 1);
            final width = (constraints.maxWidth - gaps) / _perRow;

            return Wrap(
              spacing: AppSpacing.gap8,
              runSpacing: AppSpacing.gap12,
              children: [
                for (final tile in tiles) SizedBox(width: width, child: tile),
              ],
            );
          },
        ),
      ],
    );
  }
}
