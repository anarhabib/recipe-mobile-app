import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';

/// Quiet shapes where the first card will be, while
/// the recipes load.
class DiscoverLoading extends StatelessWidget {
  const new({super.key});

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
          child: Container(
            height: DiscoverLayout.cardHeight,
            decoration: BoxDecoration(
              color: shape,
              borderRadius: DiscoverLayout.cardRadius,
            ),
          ),
        ),
      ),
    );
  }
}
