import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/alphabet_order.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/features/recipes/domain/services/kitchen_shortlist.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_list_row.dart';

/// Every world kitchen, from below. Gives the picked kitchen's id, or null.
Future<String?> showKitchenList(
  BuildContext context, {
  required DiscoverState state,
  required String languageCode,
}) {
  return showLightSheet<String>(
    context,
    KitchenListSheet(state: state, languageCode: languageCode),
    isOverTabs: true,
  );
}

/// The world kitchens by the alphabet, each with how many recipes it has.
class KitchenListSheet extends StatelessWidget {
  const new({required this.state, required this.languageCode, super.key});

  final DiscoverState state;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final open = state.category == .kitchens ? state.openKitchenId : null;
    final counts = KitchenShortlist.counts(state.offered);
    final kitchens = [...state.offeredKitchens]
      ..sort(
        (first, second) => compareInAlphabet(
          first.shortName.resolve(languageCode),
          second.shortName.resolve(languageCode),
          languageCode,
        ),
      );

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        const _Header(),
        Flexible(
          child: RiseIn(
            child: ListView.builder(
              shrinkWrap: true,
              padding: .fromLTRB(
                AppSpacing.screenSide,
                0,
                AppSpacing.screenSide,
                MediaQuery.paddingOf(context).bottom + AppSpacing.gap18,
              ),
              itemCount: kitchens.length,
              itemBuilder: (context, index) {
                final kitchen = kitchens[index];

                return KitchenListRow(
                  name: kitchen.shortName.resolve(languageCode),
                  count: texts.searchResults(counts[kitchen.id] ?? 0),
                  cover: state.kitchenCoverOf(kitchen.id),
                  isSelected: kitchen.id == open,
                  onTap: () => Navigator.of(context).pop(kitchen.id),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Stays in place while the list scrolls.
class _Header extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap12,
        AppSpacing.screenSide,
        AppSpacing.gap10,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap16,
        children: [
          const SheetGrab(),
          Text(
            AppLocalizations.of(context).sectionsAllKitchensTitle,
            style: AppTypography.h2,
          ),
        ],
      ),
    );
  }
}
