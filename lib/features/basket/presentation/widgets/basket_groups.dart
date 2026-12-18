import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/basket/domain/entities/basket_item.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/basket_group_card.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';
import 'package:mise/features/basket/presentation/widgets/basket_rise.dart';

/// The shopping list: one card per recipe.
class BasketGroups extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onItemTap,
    super.key,
  });

  final BasketState state;
  final String languageCode;
  final ValueChanged<BasketItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(
        BasketLayout.listSide,
        0,
        BasketLayout.listSide,
        AppSpacing.gap12,
      ),
      child: Column(
        spacing: AppSpacing.gap12,
        children: [
          for (final (index, group) in state.groups.indexed)
            BasketRise(
              order: index + 1,
              child: BasketGroupCard(
                group: group,
                languageCode: languageCode,
                onItemTap: onItemTap,
              ),
            ),
        ],
      ),
    );
  }
}
