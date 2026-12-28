import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/core/widgets/switch_row.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/presentation/widgets/allergen_pills.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_preference_pills.dart';
import 'package:nush/features/recipes/presentation/widgets/unwanted_pills.dart';

/// Where the user says what they don't want to eat, for an allergy or a
/// dislike.
class FoodPreferencesScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final preferences = ref.watch(foodPreferencesStoreProvider);
    final store = ref.read(foodPreferencesStoreProvider.notifier);

    return LightPage(
      onBack: () => context.canPop()
          ? context.pop()
          : context.goNamed(AppRoute.profile.name),
      children: [
        RiseIn(
          child: Semantics(
            header: true,
            child: Text(texts.allergyTitle, style: AppTypography.h1),
          ),
        ),
        const SizedBox(height: AppSpacing.gap8),
        RiseIn(
          order: 1,
          child: Text(texts.allergyIntro, style: AppTypography.body),
        ),
        const SizedBox(height: AppSpacing.gap14),
        RiseIn(
          order: 2,
          child: SwitchRow(
            icon: Icons.visibility_off_outlined,
            title: texts.allergyHideUncertain,
            detail: texts.allergyHideUncertainMore,
            isOn: preferences.hidesUncertain,
            onTap: store.toggleHidesUncertain,
          ),
        ),
        const SizedBox(height: AppSpacing.gap22),
        RiseIn(order: 3, child: SectionTitle(texts.allergyAllergens)),
        const SizedBox(height: AppSpacing.gap10),
        const RiseIn(order: 4, child: AllergenPills()),
        const SizedBox(height: AppSpacing.gap22),
        RiseIn(order: 5, child: SectionTitle(texts.allergyOthers)),
        const SizedBox(height: AppSpacing.gap10),
        const RiseIn(order: 6, child: UnwantedPills()),
        const SizedBox(height: AppSpacing.gap22),
        RiseIn(order: 7, child: SectionTitle(texts.sectionsKitchens)),
        const SizedBox(height: AppSpacing.gap10),
        const RiseIn(order: 8, child: KitchenPreferencePills()),
      ],
    );
  }
}
