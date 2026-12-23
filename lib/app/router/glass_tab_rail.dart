import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/nav_bar.dart';
import 'package:nush/app/router/nav_layout.dart';
import 'package:nush/app/router/nav_search.dart';
import 'package:nush/app/router/nav_tabs.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/layout/app_layout.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_spacing.dart';

/// The tab bar of a wide screen: the same glass circles, standing at the
/// left in the middle of the height, with Search below them
/// (`docs/DESIGN.md` §3b).
///
/// It covers the whole page, because Search stretches from its circle to a
/// field at the top of the page. Taps beside it go through.
class GlassTabRail extends StatelessWidget {
  const new({
    required this.currentIndex,
    required this.onTap,
    required this.isSearching,
    required this.onSearchOpen,
    required this.onSearchClose,
    required this.onSearchChanged,
    this.searchKey,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isSearching;
  final VoidCallback onSearchOpen;
  final VoidCallback onSearchClose;
  final ValueChanged<String> onSearchChanged;

  /// Keeps the typed text when a fold moves the bar to the bottom.
  final Key? searchKey;

  @override
  Widget build(BuildContext context) {
    final safe = MediaQuery.paddingOf(context);
    // The screen's height, not the page's: the keyboard would push the bar
    // up.
    final height = MediaQuery.sizeOf(context).height;
    final left = safe.left + AppLayout.railSide;
    final top = max(safe.top, (height - NavLayout.railHeight) / 2);
    final field = Offset(
      safe.left + AppLayout.railSpace + AppSpacing.screenSide,
      safe.top + AppSpacing.screenTop,
    );
    final circle = Offset(left, top + NavLayout.railBar + NavLayout.railGap);

    return Stack(
      children: [
        Positioned(left: left, top: top, child: _bar(context)),
        TweenAnimationBuilder<double>(
          tween: Tween(end: isSearching ? 1 : 0),
          duration: ReducedMotion.duration(context, AppDurations.searchMorph),
          curve: AppCurves.smoothOut,
          builder: (context, progress, _) {
            final place = Offset.lerp(circle, field, progress) ?? circle;

            return Positioned(
              left: place.dx,
              top: place.dy,
              child: NavSearch(
                key: searchKey,
                isSearching: isSearching,
                onOpen: onSearchOpen,
                onClose: onSearchClose,
                onChanged: onSearchChanged,
                progress: progress,
                openWidth: AppLayout.searchField,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _bar(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return NavBar(
      tabs: navTabs(
        discover: texts.navDiscover,
        diary: texts.navDiary,
        basket: texts.navBasket,
        profile: texts.navProfile,
      ),
      currentIndex: currentIndex,
      onTap: onTap,
      isSearching: isSearching,
      onBack: onSearchClose,
      axis: .vertical,
    );
  }
}
