import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// A sentence with one button, for an empty basket or one that can't be
/// read.
class BasketMessage extends StatelessWidget {
  const new({
    required this.text,
    required this.action,
    required this.onAction,
    super.key,
  });

  final String text;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const .fromLTRB(
        AppSpacing.screenSide,
        BasketLayout.stateTop,
        AppSpacing.screenSide,
        0,
      ),
      child: Column(
        spacing: AppSpacing.gap18,
        children: [
          Text(text, textAlign: .center, style: AppTypography.body),
          Pressable(
            onTap: onAction,
            child: Container(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.tapTarget,
              ),
              padding: const .symmetric(horizontal: AppSpacing.gap22),
              decoration: BoxDecoration(
                color: colors.inverseSurface,
                borderRadius: AppRadii.pill,
              ),
              // As wide as its text, and centered in the 48 px height.
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(
                  action,
                  style: AppTypography.labelStrong.copyWith(
                    color: colors.onInverseSurface,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
