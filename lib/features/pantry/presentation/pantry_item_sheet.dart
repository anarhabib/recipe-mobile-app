import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/choice_chip_row.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/domain/entities/pantry_item.dart';
import 'package:nush/features/pantry/domain/services/pantry_overview.dart';
import 'package:nush/features/pantry/presentation/place_name.dart';

/// Where one thing is kept, and a way to say it is gone.
Future<void> showPantryItemSheet(
  BuildContext context, {
  required String ingredientId,
  required String name,
}) {
  return showLightSheet<void>(
    context,
    _ItemSheet(ingredientId: ingredientId, name: name),
    isOverTabs: true,
  );
}

class _ItemSheet extends ConsumerWidget {
  const new({required this.ingredientId, required this.name});

  final String ingredientId;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final item = ref.watch(pantryStoreProvider)[ingredientId];
    if (item == null) return const SizedBox.shrink();

    final store = ref.read(pantryStoreProvider.notifier);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenSideWide)
          .copyWith(bottom: AppSpacing.screenSideWide + bottom),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap14,
        children: [
          Text(name, style: AppTypography.h2),
          Text(texts.pantryWhere, style: AppTypography.body),
          ChoiceChipRow(
            count: PantryPlace.values.length,
            selectedIndex: PantryOverview.placeOf(item).index,
            onSelected: (index) =>
                store.setPlace(ingredientId, PantryPlace.values[index]),
            chipBuilder: (context, index, color) => Text(
              placeName(texts, PantryPlace.values[index]),
              style: AppTypography.label.copyWith(color: color),
            ),
          ),
          WideButton(
            label: texts.pantryRemove,
            onTap: () {
              store.remove(ingredientId);
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
