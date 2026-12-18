import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';

/// A small glass tile on the order card: a label over its value, such as
/// the delivery address.
class OrderFact extends StatelessWidget {
  const new({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: GlassSurface(
        borderRadius: AppRadii.listCardSmall,
        fill: colors.surface.withValues(alpha: AppGlass.lightFill),
        blurred: false,
        shadows: const [],
        child: Padding(
          padding: const .symmetric(
            horizontal: AppSpacing.gap12,
            vertical: AppSpacing.gap8,
          ),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Text(
                label,
                style: AppTypography.micro.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              Text(value, style: AppTypography.captionStrong),
            ],
          ),
        ),
      ),
    );
  }
}
