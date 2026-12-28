import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/recipes/domain/services/kitchen_shortlist.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_list_sheet.dart';
import 'package:nush/features/recipes/presentation/widgets/section_group.dart';
import 'package:nush/features/recipes/presentation/widgets/section_icon.dart';
import 'package:nush/features/recipes/presentation/widgets/section_picture.dart';
import 'package:nush/features/recipes/presentation/widgets/section_sheet.dart';
import 'package:nush/features/recipes/presentation/widgets/section_tile.dart';

/// The sheet's group of world kitchens. With many of them, a few stand here
/// and the last circle opens the list of all.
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

  void _pick(String kitchenId) {
    onSelected((category: .kitchens, kitchenId: kitchenId));
  }

  Future<void> _openList(BuildContext context) async {
    final kitchenId = await showKitchenList(
      context,
      state: state,
      languageCode: languageCode,
    );

    if (kitchenId != null && context.mounted) _pick(kitchenId);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final open = state.category == .kitchens ? state.openKitchenId : null;
    final kitchens = state.offeredKitchens;

    return SectionGroup(
      title: texts.sectionsKitchens,
      tiles: [
        for (final kitchen in KitchenShortlist.pick(
          kitchens: kitchens,
          recipes: state.offered,
          openId: open,
        ))
          SectionTile(
            label: kitchen.shortName.resolve(languageCode),
            picture: SectionPicture(
              category: .kitchens,
              cover: state.kitchenCoverOf(kitchen.id),
              size: SectionTile.pictureSize,
            ),
            isSelected: kitchen.id == open,
            onTap: () => _pick(kitchen.id),
          ),
        if (KitchenShortlist.isNeeded(kitchens))
          SectionTile(
            label: texts.sectionsAllKitchens,
            picture: const SectionIcon(
              icon: Icons.public_rounded,
              size: SectionTile.pictureSize,
            ),
            isSelected: false,
            onTap: () => unawaited(_openList(context)),
          ),
      ],
    );
  }
}
