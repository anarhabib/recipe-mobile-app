import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/bottom_fade.dart';
import 'package:nush/features/basket/presentation/widgets/basket_layout.dart';

/// Places the shopping list, and under it the share bar, which stays
/// above the tab bar while the list scrolls.
///
/// The list keeps its place in the tree when the bar appears, so the text
/// field in it keeps the keyboard.
class BasketBody extends StatelessWidget {
  const new({required this.list, required this.shareBar, super.key});

  final Widget list;

  /// Null while there is nothing left to buy.
  final Widget? shareBar;

  @override
  Widget build(BuildContext context) {
    // The bottom padding includes the tab bar, and the keyboard while the
    // search field is open. The bar doesn't climb on top of the keyboard.
    final keyboard = MediaQueryData.fromView(View.of(context)).viewInsets;
    final bottom =
        MediaQuery.paddingOf(context).bottom -
        keyboard.bottom +
        AppSpacing.gap12;
    final hasBar = shareBar != null;
    final bar = Padding(
      padding: .fromLTRB(
        BasketLayout.shareSide,
        0,
        BasketLayout.shareSide,
        bottom,
      ),
      child: shareBar,
    );
    // Without the bar, the list itself ends above the tab bar.
    final lastList = Padding(
      padding: .only(bottom: hasBar ? 0 : bottom),
      child: list,
    );

    return Column(
      children: [
        Expanded(
          child: BottomFade(child: SingleChildScrollView(child: lastList)),
        ),
        if (hasBar) bar,
      ],
    );
  }
}
