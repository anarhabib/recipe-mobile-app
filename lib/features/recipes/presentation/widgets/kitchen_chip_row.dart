import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/presentation/widgets/choice_pill.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The row of world kitchens under the categories. It rises in when it
/// first appears (animation 34) and scrolls sideways.
class KitchenChipRow extends StatelessWidget {
  const new({
    required this.kitchens,
    required this.selectedId,
    required this.languageCode,
    required this.onSelected,
    super.key,
  });

  final List<Kitchen> kitchens;
  final String selectedId;
  final String languageCode;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: ReducedMotion.duration(context, AppDurations.kitchenRowReveal),
      curve: AppCurves.smoothOut,
      builder: (context, shown, row) => Opacity(
        opacity: shown,
        child: Transform.translate(
          offset: Offset(0, DiscoverLayout.riseDistance * (1 - shown)),
          child: row,
        ),
      ),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        label: AppLocalizations.of(context).discoverWorldKitchens,
        child: SingleChildScrollView(
          scrollDirection: .horizontal,
          padding: const .symmetric(horizontal: AppSpacing.screenSide),
          child: Row(
            spacing: AppSpacing.gap6,
            children: [for (final kitchen in kitchens) _chip(kitchen)],
          ),
        ),
      ),
    );
  }

  ChoicePill _chip(Kitchen kitchen) {
    final name = kitchen.shortName.resolve(languageCode);

    return ChoicePill(
      label: name,
      isSelected: kitchen.id == selectedId,
      onTap: () => onSelected(kitchen.id),
      height: DiscoverLayout.kitchenChipHeight,
      padding: const .symmetric(horizontal: DiscoverLayout.kitchenChipSide),
      textStyle: AppTypography.captionStrong,
      child: Center(widthFactor: 1, heightFactor: 1, child: Text(name)),
    );
  }
}
