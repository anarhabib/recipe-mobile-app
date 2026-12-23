import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/features/recipes/presentation/widgets/small_choice_pill.dart';

/// A question of the form with its answers as small pills, which wrap onto
/// more lines when they don't fit.
class TitledPills<T> extends StatelessWidget {
  const new({
    required this.title,
    required this.values,
    required this.nameOf,
    required this.selected,
    required this.onSelected,
    this.note,
    super.key,
  });

  final String title;

  /// Small, across from the title, such as "optional".
  final String? note;
  final List<T> values;
  final String Function(T value) nameOf;
  final T? selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final note = this.note;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          spacing: AppSpacing.gap12,
          children: [
            Expanded(child: SectionTitle(title)),
            if (note != null)
              Text(
                note,
                style: AppTypography.caption.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        Semantics(
          container: true,
          explicitChildNodes: true,
          label: title,
          child: Wrap(
            spacing: AppSpacing.gap6,
            children: [
              for (final value in values)
                SmallChoicePill(
                  name: nameOf(value),
                  isSelected: value == selected,
                  onTap: () => onSelected(value),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
