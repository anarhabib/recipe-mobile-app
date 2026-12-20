import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/step_button.dart';

/// − [amount] + in a glass pill. The amount blurs in from below when it
/// goes up and from above when it goes down (animation 14 in
/// `docs/DESIGN.md`).
class AmountStepper extends StatelessWidget {
  const new({
    required this.amount,
    required this.unit,
    required this.rose,
    required this.lessLabel,
    required this.moreLabel,
    required this.onLess,
    required this.onMore,
    this.amountWidth = 44,
    super.key,
  });

  /// Already formatted, such as `2.000`.
  final String amount;

  /// The small word under the amount.
  final String unit;

  /// Whether the last change went up.
  final bool rose;

  /// What screen readers say for the two buttons.
  final String lessLabel;
  final String moreLabel;

  /// Null when it can't go further.
  final VoidCallback? onLess;
  final VoidCallback? onMore;

  /// The least room for the amount, so the buttons don't move when it gets
  /// another digit.
  final double amountWidth;

  static const _plusFill = 0.86;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      // Blurring the smooth gradient behind it would change nothing.
      blurred: false,
      child: Row(
        mainAxisSize: .min,
        children: [
          StepButton(
            icon: Icons.remove_rounded,
            label: lessLabel,
            onTap: onLess,
            fill: Theme.of(context).scaffoldBackgroundColor,
            iconColor: colors.onSurface,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: amountWidth),
            child: _Amount(amount: amount, unit: unit, rose: rose),
          ),
          StepButton(
            icon: Icons.add_rounded,
            label: moreLabel,
            onTap: onMore,
            fill: colors.inverseSurface.withValues(alpha: _plusFill),
            iconColor: colors.onInverseSurface,
            tinted: true,
          ),
        ],
      ),
    );
  }
}

class _Amount extends StatelessWidget {
  const new({required this.amount, required this.unit, required this.rose});

  final String amount;
  final String unit;
  final bool rose;

  @override
  Widget build(BuildContext context) {
    const shift = AppSpacing.gap8;

    return MergeSemantics(
      child: Column(
        mainAxisSize: .min,
        children: [
          BlurSwap(
            slideFrom: Offset(0, rose ? shift : -shift),
            child: Text(
              amount,
              key: ValueKey(amount),
              style: AppTypography.titleSmall,
            ),
          ),
          Text(
            unit,
            style: AppTypography.micro.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
