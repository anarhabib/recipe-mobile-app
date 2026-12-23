import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/core/widgets/switch_row.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/basket/data/own_items.dart';
import 'package:mise/features/pantry/data/low_items.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/pantry/domain/entities/used_up.dart';
import 'package:mise/features/pantry/presentation/widgets/used_up_chip.dart';
import 'package:mise/features/recipes/domain/entities/ingredient.dart';

/// After cooking: did anything run low or out? Closing it changes nothing.
Future<void> showUsedUpSheet(
  BuildContext context, {
  required List<Ingredient> ingredients,
  required String languageCode,
}) {
  return showLightSheet<void>(
    context,
    _UsedUpSheet(ingredients: ingredients, languageCode: languageCode),
  );
}

class _UsedUpSheet extends ConsumerStatefulWidget {
  const new({required this.ingredients, required this.languageCode});

  final List<Ingredient> ingredients;
  final String languageCode;

  @override
  ConsumerState<_UsedUpSheet> createState() => _UsedUpSheetState();
}

class _UsedUpSheetState extends ConsumerState<_UsedUpSheet> {
  final _said = <String, UsedUp>{};
  var _toBasket = true;

  void _next(String id) {
    final now = _said[id] ?? UsedUp.enough;
    setState(() => _said[id] = UsedUp.values[(now.index + 1) % 3]);
  }

  void _save() {
    widget.ingredients.forEach(_apply);
    Navigator.of(context).pop();
  }

  void _apply(Ingredient ingredient) {
    final name = ingredient.name.resolve(widget.languageCode);
    final store = ref.read(pantryStoreProvider.notifier);

    switch (_said[ingredient.id]) {
      case UsedUp.low when _toBasket:
        ref.read(lowItemsProvider).mark(ingredient.id, name);
      case UsedUp.low:
        store.setLow(ingredient.id, isLow: true);
      case UsedUp.out:
        store.remove(ingredient.id);
        if (_toBasket) ref.read(ownItemsProvider.notifier).add(name);
      case UsedUp.enough || null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.screenSideWide)
          .copyWith(bottom: AppSpacing.screenSideWide + bottom),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap14,
        children: [
          Text(texts.usedUpTitle, style: AppTypography.h2),
          Text(texts.usedUpHint, style: AppTypography.body),
          Wrap(
            spacing: AppSpacing.gap8,
            runSpacing: AppSpacing.gap6,
            children: [
              for (final ingredient in widget.ingredients)
                UsedUpChip(
                  ingredient: ingredient,
                  languageCode: widget.languageCode,
                  said: _said[ingredient.id] ?? UsedUp.enough,
                  onTap: () => _next(ingredient.id),
                ),
            ],
          ),
          SwitchRow(
            icon: Icons.shopping_basket_outlined,
            title: texts.usedUpToBasket,
            detail: texts.usedUpToBasketDetail,
            isOn: _toBasket,
            onTap: () => setState(() => _toBasket = !_toBasket),
          ),
          WideButton(label: texts.ownMealSave, onTap: _save),
        ],
      ),
    );
  }
}
