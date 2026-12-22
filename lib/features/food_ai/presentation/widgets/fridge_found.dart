import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/at_home_chip.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/food_ai/presentation/widgets/quiet_note.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/nutrition/data/all_ingredients.dart';

/// What the AI saw in the fridge, all ticked. The user takes out what is
/// wrong and puts the rest into My pantry.
/// Design: `design/screens/AiPhoto.dc.html`, screen 6.
class FridgeFound extends ConsumerStatefulWidget {
  const new({
    required this.ingredientIds,
    required this.languageCode,
    required this.onAdd,
    super.key,
  });

  final Set<String> ingredientIds;
  final String languageCode;
  final ValueChanged<Set<String>> onAdd;

  @override
  ConsumerState<FridgeFound> createState() => _FridgeFoundState();
}

class _FridgeFoundState extends ConsumerState<FridgeFound> {
  late final Set<String> _picked = {...widget.ingredientIds};

  void _toggle(String id) {
    setState(() {
      if (!_picked.remove(id)) _picked.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final all = ref.watch(allIngredientsProvider).value ?? const [];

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
          child: Wrap(
            spacing: AppSpacing.gap8,
            runSpacing: AppSpacing.gap6,
            children: [
              for (final ingredient in all)
                if (widget.ingredientIds.contains(ingredient.id))
                  AtHomeChip(
                    key: ValueKey(ingredient.id),
                    name: ingredient.name.resolve(widget.languageCode),
                    icon: ingredient.icon,
                    color: Color(ingredient.color),
                    isAtHome: _picked.contains(ingredient.id),
                    onTap: () => _toggle(ingredient.id),
                  ),
            ],
          ),
        ),
        if (_picked.isNotEmpty)
          RiseIn(
            order: 4,
            child: WideButton(
              label: texts.fridgeAdd(_picked.length),
              onTap: () => widget.onAdd(_picked),
            ),
          ),
      ],
    );
  }
}
