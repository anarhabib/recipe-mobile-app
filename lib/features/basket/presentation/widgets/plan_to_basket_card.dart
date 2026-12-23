import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/ink_pill_button.dart';
import 'package:nush/features/basket/presentation/widgets/basket_layout.dart';

/// Above the shopping list while the plan needs things that aren't in it:
/// how many dishes and things, and a button that adds them.
class PlanToBasketCard extends StatelessWidget {
  const new({
    required this.dishCount,
    required this.itemCount,
    required this.onAdd,
    super.key,
  });

  final int dishCount;
  final int itemCount;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const .fromLTRB(
        BasketLayout.listSide,
        0,
        BasketLayout.listSide,
        AppSpacing.gap12,
      ),
      child: GlassSurface(
        borderRadius: BasketLayout.listRadius,
        fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
        blurred: false,
        child: Padding(
          padding: const .all(BasketLayout.listInset),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              Icon(Icons.event_outlined, color: colors.primary),
              Expanded(
                child: MergeSemantics(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        texts.planToBasketTitle,
                        style: AppTypography.labelStrong,
                      ),
                      Text(
                        texts.planToBasketText(dishCount, itemCount),
                        style: AppTypography.caption.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              InkPillButton(label: texts.planToBasketAdd, onTap: onAdd),
            ],
          ),
        ),
      ),
    );
  }
}
