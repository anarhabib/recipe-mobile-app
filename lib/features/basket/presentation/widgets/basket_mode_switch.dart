import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/sliding_pill_selector.dart';

/// "To buy" and "At home" on one glass capsule with a sliding ink pill.
///
/// It is left out while the keyboard is open, so the list has the room.
class BasketModeSwitch extends StatefulWidget {
  const new({
    required this.toBuyCount,
    required this.showsHome,
    required this.onChanged,
    super.key,
  });

  final int toBuyCount;
  final bool showsHome;
  final ValueChanged<bool> onChanged;

  @override
  State<BasketModeSwitch> createState() => _BasketModeSwitchState();
}

// `View.of` doesn't rebuild when the keyboard moves. Without the observer, a
// rebuild while the add sheet's keyboard is open leaves the switch hidden.
class _BasketModeSwitchState extends State<BasketModeSwitch>
    with WidgetsBindingObserver {
  static const _inset = 4.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final labels = [
      if (widget.toBuyCount == 0)
        texts.pantryTabToBuy
      else
        '${texts.pantryTabToBuy} · ${widget.toBuyCount}',
      texts.pantryTabHome,
    ];

    final keyboard = MediaQueryData.fromView(View.of(context)).viewInsets;
    if (keyboard.bottom > 0) return const SizedBox.shrink();

    return RiseIn(
      order: 1,
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.screenSide,
          0,
          AppSpacing.screenSide,
          AppSpacing.gap14,
        ),
        child: GlassSurface(
          borderRadius: AppRadii.pill,
          fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
          blurred: false,
          child: SizedBox(
            height: AppSpacing.tapTarget,
            child: SlidingPillSelector(
              itemCount: labels.length,
              selectedIndex: widget.showsHome ? 1 : 0,
              onSelected: (index) => widget.onChanged(index == 1),
              pillColor: colors.inverseSurface,
              pillRadius: AppRadii.pill,
              pillMargin: const .all(_inset),
              labelOf: (index) => labels[index],
              itemBuilder: (context, index, isSelected) => Center(
                child: Text(
                  labels[index],
                  style: AppTypography.labelStrong.copyWith(
                    color: isSelected
                        ? colors.onInverseSurface
                        : colors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
