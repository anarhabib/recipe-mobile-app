import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_layout.dart';

/// A quiet shape where the chips will be, while the ingredients load.
class PantryLoading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).pantryLoading,
      liveRegion: true,
      child: Container(
        height: PantryLayout.loadingHeight,
        decoration: BoxDecoration(
          color: AppPalette.of(context).track,
          borderRadius: AppRadii.listCardLarge,
        ),
      ),
    );
  }
}
