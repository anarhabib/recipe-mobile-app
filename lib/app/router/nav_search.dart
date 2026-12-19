import 'dart:ui';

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

/// The dark glass Search circle at the right of the tab bar. Tapped, it
/// stretches into a white search field (animation 33).
class NavSearch extends StatelessWidget {
  const new({
    required this.isSearching,
    required this.onOpen,
    required this.onClose,
    required this.onChanged,
    required this.progress,
    super.key,
  });

  final bool isSearching;
  final VoidCallback onOpen;
  final VoidCallback onClose;

  /// Told every time the typed text changes.
  final ValueChanged<String> onChanged;

  /// How far search has opened, from 0 to 1. The spring can overshoot.
  final double progress;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final width =
        lerpDouble(NavLayout.searchClosed, NavLayout.searchOpen, progress) ??
        NavLayout.searchClosed;
    final fill = isSearching
        ? colors.surface.withValues(alpha: AppGlass.fieldFill)
        : AppGlass.darkCircle;

    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: fill),
      duration: ReducedMotion.duration(context, AppDurations.searchFade),
      curve: AppCurves.smoothOut,
      builder: (context, color, child) => GlassSurface(
        borderRadius: AppRadii.pill,
        fill: color,
        tinted: !isSearching,
        shadows: AppShadows.navCircle,
        child: child!,
      ),
      child: SizedBox(
        width: width,
        height: NavLayout.height,
        child: Stack(
          children: [
            NavFade(
              visible: !isSearching,
              child: _SearchButton(onOpen: onOpen),
            ),
            NavFade(
              visible: isSearching,
              child: OverflowBox(
                alignment: .centerRight,
                minWidth: NavLayout.searchOpen,
                maxWidth: NavLayout.searchOpen,
                child: NavSearchField(
                  isOpen: isSearching,
                  onClose: onClose,
                  onChanged: onChanged,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The closed Search circle: a white magnifier that opens the field.
class _SearchButton extends StatelessWidget {
  const new({required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onOpen,
      pressedScale: NavLayout.lensScale,
      duration: AppDurations.lensPress,
      semanticLabel: AppLocalizations.of(context).navSearch,
      child: SizedBox.square(
        dimension: NavLayout.searchClosed,
        child: Icon(
          Icons.search,
          size: NavLayout.searchIcon,
          color: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }
}
