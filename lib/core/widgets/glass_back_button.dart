import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The round Back button on light pages: a 46 px glass circle in a 48 px tap
/// area.
class GlassBackButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Pressable(
      onTap: onTap,
      semanticLabel: AppLocalizations.of(context).back,
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Center(
          child: GlassSurface(
            borderRadius: AppRadii.pill,
            fill: surface.withValues(alpha: AppGlass.meshCardFill),
            blurred: false,
            child: const SizedBox.square(
              dimension: AppSpacing.iconButton,
              child: Icon(Icons.chevron_left_rounded),
            ),
          ),
        ),
      ),
    );
  }
}
