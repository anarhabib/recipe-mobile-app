import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/glide_switch.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/core/widgets/row_icon.dart';

/// A setting on a glass row: an icon, what it does and a switch. The whole
/// row can be tapped.
class SwitchRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.detail,
    required this.isOn,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;

  /// A small line under [title] that explains it.
  final String detail;
  final bool isOn;
  final VoidCallback onTap;

  static const double _inset = AppSpacing.gap10;
  static const _pressedScale = 0.98;
  static final BorderRadius _radius = AppRadii.concentric(
    const BorderRadius.all(Radius.circular(RowIcon.size / 2)),
    _inset,
  );

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return MergeSemantics(
      child: Semantics(
        toggled: isOn,
        child: Pressable(
          onTap: onTap,
          pressedScale: _pressedScale,
          child: GlassSurface(
            borderRadius: _radius,
            fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
            // Blurring the smooth gradient behind it would change nothing.
            blurred: false,
            child: Padding(
              padding: const .all(_inset),
              child: Row(
                spacing: AppSpacing.gap12,
                children: [
                  RowIcon(icon: icon, color: colors.primary),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(title, style: AppTypography.titleSmall),
                        Text(detail, style: AppTypography.captionSmall),
                      ],
                    ),
                  ),
                  GlideSwitch(isOn: isOn),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
