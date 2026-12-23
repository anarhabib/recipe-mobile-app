import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/features/nutrition/data/all_ingredients.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_pick_row.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_search_field.dart';
import 'package:nush/features/nutrition/presentation/widgets/missing_ingredient_link.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';
import 'package:nush/features/pantry/domain/services/ingredient_search.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// Lets the user find any of the server's ingredients by name, in any of
/// the three languages (`design/screens/OwnMeal.dc.html`, screen 3). Gives
/// the one tapped, or null. Those with an id in [first] lead the list, in
/// that order.
Future<Ingredient?> showIngredientPicker(
  BuildContext context, {
  List<String> first = const [],
}) {
  return showLightSheet<Ingredient>(
    context,
    IngredientPickerSheet(first: first),
  );
}

class IngredientPickerSheet extends ConsumerStatefulWidget {
  const new({this.first = const [], super.key});

  final List<String> first;

  @override
  ConsumerState<IngredientPickerSheet> createState() =>
      _IngredientPickerSheetState();
}

class _IngredientPickerSheetState extends ConsumerState<IngredientPickerSheet> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).height;
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: .only(bottom: keyboard),
      child: SizedBox(
        height: screen * OwnMealLayout.sheetMaxShare - keyboard,
        child: Padding(
          padding: const .fromLTRB(
            AppSpacing.screenSide,
            AppSpacing.gap10,
            AppSpacing.screenSide,
            0,
          ),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap12,
            children: [
              const SheetGrab(),
              IngredientSearchField(controller: _query),
              Expanded(
                // Rebuilds only the list while the user types.
                child: ValueListenableBuilder(
                  valueListenable: _query,
                  builder: (context, value, _) =>
                      _Results(query: value.text, first: widget.first),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The ingredients whose name starts like [query], in the alphabet's order.
class _Results extends ConsumerWidget {
  const new({required this.query, required this.first});

  final String query;
  final List<String> first;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final all = ref.watch(allIngredientsProvider).value ?? const [];
    final found = IngredientSearch.find(
      all,
      query: query,
      languageCode: languageCode,
      first: first,
    );
    final bottom = MediaQuery.paddingOf(context).bottom;

    final missing = MissingIngredientLink(
      query: query,
      languageCode: languageCode,
    );

    if (found.isEmpty) {
      return Column(
        spacing: AppSpacing.gap10,
        children: [
          Text(
            AppLocalizations.of(context).ownMealNotFound,
            textAlign: .center,
            style: AppTypography.body,
          ),
          missing,
        ],
      );
    }

    return ListView.builder(
      keyboardDismissBehavior: .onDrag,
      padding: .only(bottom: AppSpacing.gap22 + bottom),
      // The link comes after the last ingredient.
      itemCount: found.length + 1,
      itemBuilder: (context, index) {
        if (index == found.length) return missing;

        return IngredientPickRow(
          ingredient: found[index],
          languageCode: languageCode,
          onTap: () => Navigator.of(context).pop(found[index]),
        );
      },
    );
  }
}
