import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/add_choice_row.dart';
import 'package:mise/core/widgets/glass_search_field.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/pantry/presentation/providers/pantry_ingredients.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_chips.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_error.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_header.dart';
import 'package:mise/features/pantry/presentation/widgets/pantry_loading.dart';

/// My pantry: tap the ingredients that are at home. Every recipe then
/// starts with them ticked. Opened from Profile.
class PantryScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PantryScreen> createState() => _PantryScreenState();
}

class _PantryScreenState extends ConsumerState<PantryScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  // Opened from a link there is nothing to go back to, so Profile opens.
  void _goBack() {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.profile.name);
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = ref.watch(pantryIngredientsProvider);
    final atHomeIds = ref.watch(pantryStoreProvider);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    final texts = AppLocalizations.of(context);
    final canPhoto = ref.watch(
      featureFlagsProvider.select((flags) => flags.isOn(Feature.fridgePhoto)),
    );

    return LightPage(
      onBack: _goBack,
      children: [
        const RiseIn(child: PantryHeader()),
        if (canPhoto)
          RiseIn(
            order: 1,
            child: AddChoiceRow(
              icon: Icons.photo_camera_outlined,
              title: texts.fridgePhoto,
              text: texts.fridgePhotoText,
              isPlus: true,
              onTap: () =>
                  unawaited(context.pushNamed(AppRoute.fridgePhoto.name)),
            ),
          ),
        RiseIn(
          order: 1,
          child: GlassSearchField(
            controller: _search,
            hint: texts.pantrySearch,
          ),
        ),
        RiseIn(
          order: 2,
          child: ingredients.when(
            data: (all) => ValueListenableBuilder(
              valueListenable: _search,
              builder: (context, search, _) => PantryChips(
                ingredients: all,
                query: search.text,
                languageCode: languageCode,
                atHomeIds: atHomeIds,
                onToggle: ref.read(pantryStoreProvider.notifier).toggle,
              ),
            ),
            loading: () => const PantryLoading(),
            error: (_, _) => PantryError(
              onRetry: () => ref.invalidate(pantryIngredientsProvider),
            ),
          ),
        ),
      ],
    );
  }
}
