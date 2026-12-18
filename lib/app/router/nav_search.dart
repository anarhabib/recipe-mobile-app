import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_fade.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/app/router/nav_search_field.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The round olive Search button next to the tab pill. Tapped, it stretches
/// into a light search field (animation 33). The field doesn't search yet:
/// results come in Phase 3.
class NavSearch extends StatelessWidget {
  const new({
    required this.isSearching,
    required this.onOpen,
    required this.onClose,
    required this.width,
    required this.openWidth,
    super.key,
  });

  final bool isSearching;
  final VoidCallback onOpen;
  final VoidCallback onClose;

  /// The width right now, which changes during the search morph.
  final double width;

  /// The width of the open field.
  final double openWidth;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final fill = isSearching
        ? colors.surface.withValues(alpha: AppGlass.fieldFill)
        : colors.primary.withValues(alpha: AppGlass.tintedFill);

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: fill),
      duration: ReducedMotion.duration(context, AppDurations.searchFade),
      curve: AppCurves.smoothOut,
      builder: (context, color, child) => GlassSurface(
        borderRadius: AppRadii.pill,
        fill: color,
        tinted: !isSearching,
        shadows: AppShadows.glassBar,
        child: child!,
      ),
      child: SizedBox(
        width: width,
        height: NavLayout.height,
        child: Stack(
          children: [
            NavFade(
              visible: !isSearching,
              child: Pressable(
                onTap: onOpen,
                pressedScale: NavLayout.lensScale,
                duration: AppDurations.lensPress,
                semanticLabel: texts.navSearch,
                child: SizedBox.square(
                  dimension: NavLayout.closedWidth,
                  child: Icon(
                    Icons.search,
                    size: NavLayout.searchIcon,
                    color: colors.onPrimary,
                  ),
                ),
              ),
            ),
            NavFade(
              visible: isSearching,
              child: OverflowBox(
                alignment: .centerRight,
                minWidth: openWidth,
                maxWidth: openWidth,
                child: NavSearchField(isOpen: isSearching, onClose: onClose),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
