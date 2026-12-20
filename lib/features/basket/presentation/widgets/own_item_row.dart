import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/own_amount_label.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/draw_check.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/swipe_to_remove.dart';
import 'package:mise/features/basket/domain/entities/own_item.dart';
import 'package:mise/features/basket/presentation/widgets/basket_item_name.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// Something the user typed in. A tap ticks it off, and a swipe to
/// the left removes it. A new one rises in (animation 41).
class OwnItemRow extends StatelessWidget {
  const new({
    required this.item,
    required this.onTap,
    required this.onRemove,
    this.showsHint = false,
    super.key,
  });

  final OwnItem item;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  /// Whether this row shows how it is removed.
  final bool showsHint;

  @override
  Widget build(BuildContext context) {
    return RiseIn(
      child: SwipeToRemove(
        semanticLabel: AppLocalizations.of(context).ownItemRemove(item.name),
        onRemove: onRemove,
        showsHint: showsHint,
        isClipped: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: AppPalette.of(context).track),
            ),
          ),
          child: _Tick(item: item, onTap: onTap),
        ),
      ),
    );
  }
}

/// The tick, the name and the amount: one button.
class _Tick extends StatelessWidget {
  const new({required this.item, required this.onTap});

  final OwnItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final amount = item.amount;

    return MergeSemantics(
      child: Pressable(
        onTap: onTap,
        toggled: item.isBought,
        pressedScale: BasketLayout.rowPressedScale,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          padding: const .symmetric(vertical: AppSpacing.gap8),
          child: Row(
            spacing: AppSpacing.gap12,
            children: [
              DrawCheck(
                checked: item.isBought,
                color: colors.primary,
                markColor: colors.onPrimary,
              ),
              Expanded(
                child: BasketItemName(item.name, isBought: item.isBought),
              ),
              if (amount != null)
                Text(
                  ownAmountLabel(AppLocalizations.of(context), amount),
                  style: AppTypography.captionStrong,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
