import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/app/router/nav_pill.dart';
import 'package:mise/app/router/nav_search.dart';
import 'package:mise/app/router/nav_tabs.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// The floating tab bar: the glass tab pill plus the separate Search button
/// (`docs/DESIGN.md` §1c).
///
/// It owns one piece of state, whether search is open, and morphs the two
/// parts into each other when it changes (animation 33).
class GlassTabBar extends StatefulWidget {
  const new({required this.currentIndex, required this.onTap, super.key});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  State<GlassTabBar> createState() => _GlassTabBarState();
}

class _GlassTabBarState extends State<GlassTabBar> {
  var _isSearching = false;

  void _setSearching(bool isSearching) {
    setState(() => _isSearching = isSearching);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final tabs = navTabs(
      discover: texts.navDiscover,
      diary: texts.navDiary,
      basket: texts.navBasket,
      profile: texts.navProfile,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // On phones narrower than the design, the open parts get smaller.
        final openWidth = math.min(
          NavLayout.openWidth,
          constraints.maxWidth - NavLayout.gap - NavLayout.closedWidth,
        );
        final travel = openWidth - NavLayout.closedWidth;

        // One value drives both widths, so their sum never changes, even
        // when the spring overshoots.
        return TweenAnimationBuilder<double>(
          tween: Tween(end: _isSearching ? 1 : 0),
          duration: ReducedMotion.duration(context, AppDurations.searchMorph),
          curve: AppCurves.softSpring,
          builder: (context, progress, _) => Row(
            mainAxisSize: .min,
            spacing: NavLayout.gap,
            children: [
              NavPill(
                tabs: tabs,
                currentIndex: widget.currentIndex,
                onTap: widget.onTap,
                isSearching: _isSearching,
                onBack: () => _setSearching(false),
                backLabel: texts.navBackToTab(tabs[widget.currentIndex].label),
                width: openWidth - travel * progress,
                openWidth: openWidth,
              ),
              NavSearch(
                isSearching: _isSearching,
                onOpen: () => _setSearching(true),
                onClose: () => _setSearching(false),
                width: NavLayout.closedWidth + travel * progress,
                openWidth: openWidth,
              ),
            ],
          ),
        );
      },
    );
  }
}
