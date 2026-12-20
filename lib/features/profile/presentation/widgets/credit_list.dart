import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/profile/domain/entities/dish_credit.dart';
import 'package:mise/features/profile/presentation/widgets/credit_card.dart';

/// Every photo's card, rising in one after another.
class CreditList extends StatelessWidget {
  const new({
    required this.dishes,
    required this.languageCode,
    required this.onLinkTap,
    super.key,
  });

  final List<DishCredit> dishes;
  final String languageCode;
  final ValueChanged<Uri> onLinkTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        for (final (index, dish) in dishes.indexed)
          RiseIn(
            order: index + 1,
            child: CreditCard(
              credit: dish.credit,
              image: dish.image,
              name: dish.nameIn(languageCode),
              onLinkTap: onLinkTap,
            ),
          ),
      ],
    );
  }
}
