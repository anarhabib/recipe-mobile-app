import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/entrance_gate.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/nush_logo.dart';

/// The small logo at the side of Welcome and Discover: the white wordmark
/// on an olive pill (`docs/DESIGN.md` §1f).
///
/// The opening animation lands on it, and it is hidden until then. So a
/// screen shows only one, and
/// never moves it.
class NushBadge extends StatelessWidget {
  const new({super.key});

  static const double height = 28;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final badge = Container(
      height: height,
      padding: const .symmetric(horizontal: AppSpacing.gap10),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: AppRadii.pill,
      ),
      child: Center(
        widthFactor: 1,
        child: NushLogo(
          style: AppTypography.logoBadge,
          color: colors.onPrimary,
          dotColor: colors.secondary,
        ),
      ),
    );

    return Opacity(
      opacity: EntranceGate.isLogoLandedOf(context) ? 1 : 0,
      child: badge,
    );
  }
}
