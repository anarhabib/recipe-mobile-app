import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/presentation/widgets/fridge_chips.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_button.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_note.dart';
import 'package:nush/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';

/// What the AI saw, ticked, and what it isn't sure of, unticked. The user
/// corrects the list, takes more photos and puts it into My pantry.
/// Design: `design/screens/AiPhoto.dc.html`, screen 6.
class FridgeFound extends ConsumerWidget {
  const new({
    required this.scan,
    required this.picked,
    required this.languageCode,
    required this.onToggle,
    required this.onAnotherPhoto,
    required this.onAddByHand,
    required this.onAdd,
    super.key,
  });

  final FridgeScan scan;

  /// Also what was added by hand.
  final Set<String> picked;
  final String languageCode;
  final ValueChanged<String> onToggle;
  final VoidCallback onAnotherPhoto;
  final VoidCallback onAddByHand;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final all = ref.watch(allIngredientsProvider).value ?? const [];
    final unsure = scan.unsureIds;
    final listed = {...scan.seenIds, ...picked}.difference(unsure);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 1,
          child: TwoLineTitle(
            light: texts.fridgeFoundLight,
            bold: texts.fridgeFoundBold,
          ),
        ),
        RiseIn(order: 2, child: QuietNote(texts.fridgeFoundNote)),
        RiseIn(
          order: 3,
          child: FridgeChips(
            ingredients: [
              for (final one in all)
                if (listed.contains(one.id)) one,
            ],
            picked: picked,
            languageCode: languageCode,
            onToggle: onToggle,
          ),
        ),
        if (unsure.isNotEmpty) ...[
          RiseIn(order: 3, child: QuietNote(texts.fridgeUnsure)),
          RiseIn(
            order: 3,
            child: FridgeChips(
              ingredients: [
                for (final one in all)
                  if (unsure.contains(one.id)) one,
              ],
              picked: picked,
              languageCode: languageCode,
              onToggle: onToggle,
            ),
          ),
        ],
        RiseIn(
          order: 4,
          child: QuietButton(
            label: texts.fridgeAnotherPhoto,
            onTap: onAnotherPhoto,
          ),
        ),
        RiseIn(
          order: 4,
          child: QuietButton(label: texts.fridgeAddByHand, onTap: onAddByHand),
        ),
        if (picked.isNotEmpty)
          RiseIn(
            order: 4,
            child: WideButton(
              label: texts.fridgeAdd(picked.length),
              onTap: onAdd,
            ),
          ),
      ],
    );
  }
}
