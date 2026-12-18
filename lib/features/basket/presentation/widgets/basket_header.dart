import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/basket/presentation/providers/basket_state.dart';
import 'package:mise/features/basket/presentation/widgets/basket_rise.dart';
import 'package:mise/features/basket/presentation/widgets/count_text.dart';
import 'package:mise/features/basket/presentation/widgets/share_list_button.dart';

/// The screen's title, how much is still to buy, and the share button.
class BasketHeader extends StatelessWidget {
  const new({required this.state, required this.onShare, super.key});

  /// Null while the basket loads.
  final BasketState? state;

  /// Gets the share button's place on the screen.
  final ValueChanged<Rect?> onShare;

  @override
  Widget build(BuildContext context) {
    final state = this.state;

    return BasketRise(
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.screenSide,
          AppSpacing.screenTop,
          AppSpacing.screenSide,
          AppSpacing.gap14,
        ),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            Expanded(child: _Title(state: state)),
            // With nothing left to buy there is nothing to send.
            if (state != null && state.leftCount > 0)
              ShareListButton(onShare: onShare),
          ],
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const new({required this.state});

  final BasketState? state;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final state = this.state;

    return Column(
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
            words: texts.basketSummary(state.leftCount, state.recipeCount),
            rose: state.leftRose,
            style: AppTypography.caption,
          ),
      ],
    );
  }
}
