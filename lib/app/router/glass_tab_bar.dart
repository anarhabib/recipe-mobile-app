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

    // Laid out at the design's width; narrower phones shrink it as a whole,
    // so the circles stay round and the gaps stay even.
    return FittedBox(
      fit: .scaleDown,
      child: SizedBox(
        width: NavLayout.rowWidth,
        height: NavLayout.height,
        // One value drives every width, so the parts stay in step even when
        // the spring overshoots.
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: _isSearching ? 1 : 0),
          duration: ReducedMotion.duration(context, AppDurations.searchMorph),
          curve: AppCurves.softSpring,
          builder: (context, progress, _) => Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                child: NavBar(
                  tabs: tabs,
                  currentIndex: widget.currentIndex,
                  onTap: widget.onTap,
                  isSearching: _isSearching,
                  onBack: () => _setSearching(false),
                  progress: progress,
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: NavSearch(
                  isSearching: _isSearching,
                  onOpen: () => _setSearching(true),
                  onClose: () => _setSearching(false),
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
