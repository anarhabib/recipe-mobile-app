import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/section_group.dart';
import 'package:nush/features/recipes/presentation/widgets/section_picture.dart';
import 'package:nush/features/recipes/presentation/widgets/section_sheet.dart';
import 'package:nush/features/recipes/presentation/widgets/section_tile.dart';

/// The sheet's group of world kitchens.
class KitchenSectionGroup extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onSelected,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<SectionChoice> onSelected;

  @override
  Widget build(BuildContext context) {
    final open = state.category == .kitchens ? state.openKitchenId : null;

    return SectionGroup(
      title: AppLocalizations.of(context).sectionsKitchens,
      tiles: [
        for (final kitchen in state.offeredKitchens)
          SectionTile(
            label: kitchen.shortName.resolve(languageCode),
            picture: SectionPicture(
              category: .kitchens,
              cover: state.kitchenCoverOf(kitchen.id),
              size: SectionTile.pictureSize,
            ),
            isSelected: kitchen.id == open,
            onTap: () =>
                onSelected((category: .kitchens, kitchenId: kitchen.id)),
          ),
      ],
    );
  }
}
