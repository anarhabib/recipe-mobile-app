import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_bar.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/app/router/nav_search.dart';
import 'package:mise/app/router/nav_tabs.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';

/// The floating tab bar: the glass bar of tab circles plus the separate
/// Search circle (`docs/DESIGN.md` §1c).
///
/// The two parts morph into each other when search opens or closes
/// (animation 33).
class GlassTabBar extends StatelessWidget {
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

  /// Keeps the typed text when a fold moves the bar to the left side.
  final Key? searchKey;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final tabs = navTabs(
      discover: texts.navDiscover,
      diary: texts.navDiary,
      basket: texts.navBasket,
      profile: texts.navProfile,
    );

    // Laid out at the design's width; narrower phones shrink it as a whole,
    // so the circles stay round and the gaps stay even.
    return FittedBox(
      fit: .scaleDown,
      child: SizedBox(
        width: NavLayout.rowWidth,
        height: NavLayout.height,
        // One value drives every width, so the parts stay in step.
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: isSearching ? 1 : 0),
          duration: ReducedMotion.duration(context, AppDurations.searchMorph),
          curve: AppCurves.smoothOut,
          builder: (context, progress, _) => Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: NavBar(
                  tabs: tabs,
                  currentIndex: currentIndex,
                  onTap: onTap,
                  isSearching: isSearching,
                  onBack: onSearchClose,
                  progress: progress,
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: NavSearch(
                  key: searchKey,
                  isSearching: isSearching,
                  onOpen: onSearchOpen,
                  onClose: onSearchClose,
                  onChanged: onSearchChanged,
                  progress: progress,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
