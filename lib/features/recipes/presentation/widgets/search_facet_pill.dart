import 'package:material_ui/material_ui.dart';
import 'package:nush/core/motion/app_curves.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/recipes/presentation/widgets/choice_pill.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';

/// One filter in search: its name, or what is picked in it, and an arrow
/// that turns while its choices are open. It is ink once something is picked.
class SearchFacetPill extends StatelessWidget {
  const new({
    required this.name,
    required this.picked,
    required this.isOpen,
    required this.onTap,
    super.key,
  });

  final String name;

  /// The picked choice, or null.
  final String? picked;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoicePill(
      label: [name, ?picked].join(', '),
      isSelected: picked != null,
      isExpanded: isOpen,
      onTap: onTap,
      height: DiscoverLayout.chipHeight,
      padding: const .only(
        left: DiscoverLayout.chipEnd,
        right: DiscoverLayout.facetEnd,
      ),
      textStyle: AppTypography.labelStrong,
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap6,
        children: [
          Text(picked ?? name),
          _Arrow(isUp: isOpen),
        ],
      ),
    );
  }
}

/// In its own widget, so it finds the pill's text color.
class _Arrow extends StatelessWidget {
  const new({required this.isUp});

  final bool isUp;

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: isUp ? 0.5 : 0,
      duration: ReducedMotion.duration(context, AppDurations.chipSelect),
      curve: AppCurves.smoothOut,
      child: Icon(
        Icons.expand_more_rounded,
        size: DiscoverLayout.facetArrow,
        color: DefaultTextStyle.of(context).style.color,
      ),
    );
  }
}
