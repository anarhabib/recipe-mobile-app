import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_icon_button.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/count_text.dart';

/// The screen's title, and how much is still to buy.
class BasketHeader extends StatelessWidget {
  const new({required this.state, required this.onClear, super.key});

  /// Null while the basket loads.
  final BasketState? state;

  /// Asks to empty the basket.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return RiseIn(
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.screenSide,
          AppSpacing.screenTop,
          AppSpacing.screenSide,
          AppSpacing.gap14,
        ),
        child: _Title(state: state, onClear: onClear),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const new({required this.state, required this.onClear});

  final BasketState? state;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final state = this.state;

    // The bin stands beside both lines, so it doesn't make the header taller.
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap6,
            children: [
              Semantics(
                header: true,
                child: Text(texts.navBasket, style: AppTypography.h1),
              ),
              if (state != null && !state.isEmpty)
                // Ink, not muted: a strong glow is behind it.
                CountText(
                  count: state.leftCount,
                  words: texts.basketSummary(
                    state.leftCount,
                    state.recipeCount,
                  ),
                  rose: state.leftRose,
                  style: AppTypography.caption,
                ),
            ],
          ),
        ),
        _ClearButton(isShown: state != null && !state.isEmpty, onTap: onClear),
      ],
    );
  }
}

/// The bin that empties the basket, only while there is something to remove.
/// Its width is kept without it, so the title's lines don't change.
class _ClearButton extends StatelessWidget {
  const new({required this.isShown, required this.onTap});

  final bool isShown;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSpacing.tapTarget,
      child: BlurSwap(
        child: isShown
            ? GlassIconButton(
                key: const ValueKey('clear'),
                icon: Icons.delete_outline,
                semanticLabel: AppLocalizations.of(context).basketClear,
                onTap: onTap,
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
