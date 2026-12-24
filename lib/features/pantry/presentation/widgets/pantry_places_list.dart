import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/widgets/swipe_to_remove.dart';
import 'package:nush/features/pantry/data/low_items.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/domain/entities/pantry_item.dart';
import 'package:nush/features/pantry/domain/services/pantry_overview.dart';
import 'package:nush/features/pantry/presentation/pantry_item_sheet.dart';
import 'package:nush/features/pantry/presentation/place_name.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_group.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_row.dart';
import 'package:nush/features/pantry/presentation/widgets/use_soon_card.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/presentation/providers/discover_controller.dart';

/// What should be used soon, then the things by where they are kept.
class PantryPlacesList extends ConsumerWidget {
  const new({
    required this.ingredients,
    required this.items,
    required this.languageCode,
    super.key,
  });

  /// Those at home, in alphabetical order.
  final List<Ingredient> ingredients;
  final Map<String, PantryItem> items;
  final String languageCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final now = ref.watch(clockProvider)();
    final soon = [
      for (final ingredient in ingredients)
        if (PantryOverview.isDueSoon(items[ingredient.id]!, now))
          ingredient.name.resolve(languageCode),
    ];

    final first = PantryPlace.values.expand(_at).firstOrNull;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
      children: [
        if (soon.isNotEmpty)
          UseSoonCard(names: soon, onCook: () => _cook(context, ref)),
        for (final place in PantryPlace.values)
          if (_at(place) case final there when there.isNotEmpty)
            PantryGroup(
              title: placeName(texts, place),
              rows: [
                for (final ingredient in there)
                  _row(
                    context,
                    ref,
                    ingredient,
                    now,
                    showsHint: ingredient == first,
                  ),
              ],
            ),
      ],
    );
  }

  List<Ingredient> _at(PantryPlace place) {
    return [
      for (final ingredient in ingredients)
        if (PantryOverview.placeOf(items[ingredient.id]!) == place) ingredient,
    ];
  }

  Widget _row(
    BuildContext context,
    WidgetRef ref,
    Ingredient ingredient,
    DateTime now, {
    required bool showsHint,
  }) {
    // Every ingredient in the list is in [items].
    final item = items[ingredient.id]!;
    final name = ingredient.name.resolve(languageCode);
    final low = ref.read(lowItemsProvider);

    return SwipeToRemove(
      key: ValueKey(ingredient.id),
      semanticLabel: '${AppLocalizations.of(context).pantryRemove}: $name',
      isClipped: true,
      showsHint: showsHint,
      onRemove: () =>
          ref.read(pantryStoreProvider.notifier).remove(ingredient.id),
      child: PantryRow(
        item: item,
        ingredient: ingredient,
        languageCode: languageCode,
        now: now,
        onTap: () => showPantryItemSheet(
          context,
          ingredientId: ingredient.id,
          name: name,
        ),
        onLevelTap: () => item.isLow
            ? low.unmark(ingredient.id, name)
            : low.mark(ingredient.id, name),
      ),
    );
  }

  void _cook(BuildContext context, WidgetRef ref) {
    ref
        .read(discoverControllerProvider.notifier)
        .selectCategory(MealCategory.pantry);
    context.goNamed(AppRoute.discover.name);
  }
}
