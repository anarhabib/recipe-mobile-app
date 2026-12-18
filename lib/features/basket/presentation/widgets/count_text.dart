import 'package:flutter/widgets.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// A count followed by its words, such as "10 items to buy". When the count
/// changes, only the number swaps, up or down (animation 37).
class CountText extends StatelessWidget {
  const new({
    required this.count,
    required this.words,
    required this.rose,
    required this.style,
    super.key,
  });

  final int count;

  /// Already in the right form for [count].
  final String words;

  /// Whether the count last went up.
  final bool rose;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    const shift = BasketLayout.numberShift;

    return Semantics(
      label: '$count $words',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          BlurSwap(
            slideFrom: Offset(0, rose ? shift : -shift),
            child: Text('$count ', key: ValueKey(count), style: style),
          ),
          Flexible(child: Text(words, style: style)),
        ],
      ),
    );
  }
}
