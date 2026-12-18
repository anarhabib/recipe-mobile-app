import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// Quiet shapes where the kitchens and tonight's card will be, while the
/// recipes load.
class DiscoverLoading extends StatelessWidget {
  const new({super.key});

  static const _kitchenCount = 5;

  @override
  Widget build(BuildContext context) {
    final shape = AppPalette.of(context).track;

    return Semantics(
      label: AppLocalizations.of(context).discoverLoading,
      liveRegion: true,
      child: ExcludeSemantics(
        child: Padding(
          padding: const .fromLTRB(
            AppSpacing.screenSide,
            DiscoverLayout.stateTop,
            AppSpacing.screenSide,
            0,
          ),
          child: Column(
            spacing: DiscoverLayout.loadingGap,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  for (var index = 0; index < _kitchenCount; index++)
                    Container(
                      width: DiscoverLayout.kitchenIcon,
                      height: DiscoverLayout.kitchenIcon,
                      decoration: BoxDecoration(color: shape, shape: .circle),
                    ),
                ],
              ),
              Container(
                height: DiscoverLayout.cardHeight,
                decoration: BoxDecoration(
                  color: shape,
                  borderRadius: AppRadii.card,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
