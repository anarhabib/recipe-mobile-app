import 'package:flutter/widgets.dart';

/// Keeps every tab alive and shows the one at [currentIndex].
///
/// The hidden tabs don't animate, and their photos don't fly. Search over
/// the Diary can show a dish that is also in Discover's hidden deck, and two
/// photos with one Hero tag would break the flight.
class TabStack extends StatelessWidget {
  const new({required this.currentIndex, required this.tabs, super.key});

  final int currentIndex;
  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: currentIndex,
      children: [
        for (final (index, tab) in tabs.indexed)
          TickerMode(
            enabled: index == currentIndex,
            child: HeroMode(enabled: index == currentIndex, child: tab),
          ),
      ],
    );
  }
}
