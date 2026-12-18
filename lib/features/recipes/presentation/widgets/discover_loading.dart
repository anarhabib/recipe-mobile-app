import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// Quiet shapes where the category chips and the first card will be, while
/// the recipes load.
class DiscoverLoading extends StatelessWidget {
  const new({super.key});

  static const _chipCount = 3;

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
            AppSpacing.gap18,
            AppSpacing.screenSide,
            0,
          ),
          child: Column(
            spacing: AppSpacing.gap14,
            children: [
              Row(
                spacing: AppSpacing.gap8,
                children: [
                  for (var index = 0; index < _chipCount; index++)
                    Expanded(
                      child: Container(
                        height: DiscoverLayout.chipHeight,
                        decoration: BoxDecoration(
                          color: shape,
                          borderRadius: AppRadii.pill,
                        ),
                      ),
                    ),
                ],
              ),
              Container(
                height: DiscoverLayout.cardHeight,
                decoration: BoxDecoration(
                  color: shape,
                  borderRadius: DiscoverLayout.cardRadius,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
