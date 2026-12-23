import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_card.dart';
import 'package:nush/features/nutrition/presentation/widgets/goals_layout.dart';

/// A number the user types about their body: its name, the field and the
/// unit on a glass row.
class BodyNumberRow extends StatelessWidget {
  const new({
    required this.name,
    required this.unit,
    required this.hint,
    required this.controller,
    this.allowsDecimals = false,
    this.isLast = false,
    super.key,
  });

  final String name;
  final String unit;

  /// An example, such as `170`.
  final String hint;
  final TextEditingController controller;
  final bool allowsDecimals;

  /// Whether the keyboard closes after this field.
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final allowed = allowsDecimals ? RegExp('[0-9.,]') : RegExp('[0-9]');

    return GoalsCard(
      padding: const .symmetric(horizontal: AppSpacing.gap18),
      child: Row(
        spacing: AppSpacing.gap8,
        children: [
          Expanded(
            // The field says the name itself.
            child: ExcludeSemantics(
              child: Text(name, style: AppTypography.labelStrong),
            ),
          ),
          SizedBox(
            width: GoalsLayout.numberWidth,
            child: Semantics(
              label: '$name, $unit',
              child: TextField(
                controller: controller,
                textAlign: .end,
                style: AppTypography.titleSmall.copyWith(
                  color: colors.onSurface,
                ),
                keyboardType: .numberWithOptions(decimal: allowsDecimals),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(allowed),
                  LengthLimitingTextInputFormatter(allowsDecimals ? 5 : 3),
                ],
                textInputAction: isLast ? .done : .next,
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: AppTypography.titleSmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const .symmetric(vertical: AppSpacing.gap18),
                ),
              ),
            ),
          ),
          ExcludeSemantics(child: Text(unit, style: AppTypography.caption)),
        ],
      ),
    );
  }
}
