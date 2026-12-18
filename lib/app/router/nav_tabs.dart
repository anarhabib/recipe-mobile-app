import 'package:material_ui/material_ui.dart';

/// A tab of the glass tab bar: its outline icon and its name for screen
/// readers.
typedef NavTabInfo = ({IconData icon, String label});

/// Where the Basket tab is in [navTabs].
const basketTabIndex = 2;

/// The 4 tabs in the same order as the branches in `app_router.dart`.
List<NavTabInfo> navTabs({
  required String discover,
  required String diary,
  required String basket,
  required String profile,
}) {
  return [
    (icon: Icons.explore_outlined, label: discover),
    (icon: Icons.article_outlined, label: diary),
    (icon: Icons.shopping_basket_outlined, label: basket),
    (icon: Icons.person_outline, label: profile),
  ];
}
