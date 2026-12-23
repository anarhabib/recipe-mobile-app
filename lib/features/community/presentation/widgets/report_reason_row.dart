import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';

/// One reason on the report sheet, with a circle that fills when it is
/// picked.
class ReportReasonRow extends StatelessWidget {
  const new({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Pressable(
      onTap: onTap,
      toggled: isSelected,
      semanticLabel: label,
      child: ExcludeSemantics(
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const .symmetric(
            horizontal: AppSpacing.gap14,
            vertical: AppSpacing.gap10,
          ),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: AppRadii.listCardSmall,
          ),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: isSelected ? colors.primary : colors.onSurfaceVariant,
              ),
              Expanded(child: Text(label, style: AppTypography.labelStrong)),
            ],
          ),
        ),
      ),
    );
  }
}
