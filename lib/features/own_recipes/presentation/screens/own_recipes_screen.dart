import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_icon_button.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/own_recipes/data/own_recipe_cards.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_layout.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_list.dart';

/// The recipes the user wrote, the newest first, with the unfinished ones.
/// Design: `design/screens/OwnRecipe.dc.html`, screen 1.
class OwnRecipesScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final isEmpty = ref.watch(ownRecipeCountProvider) == 0;
    void startNew() => unawaited(context.pushNamed(AppRoute.ownRecipe.name));

    return LightPage(
      // The cards stand side by side on a wide screen.
      maxWidth: double.infinity,
      onBack: () => context.canPop()
          ? context.pop()
          : context.goNamed(AppRoute.profile.name),
      trailing: GlassIconButton(
        icon: Icons.add_rounded,
        semanticLabel: texts.ownRecipeNew,
        onTap: startNew,
        isInk: true,
      ),
      children: [
        RiseIn(
          child: Column(
            crossAxisAlignment: .start,
            spacing: AppSpacing.gap6,
            children: [
              TwoLineTitle(
                light: texts.ownRecipesLight,
                bold: texts.ownRecipesBold,
              ),
              const _OnlyYou(),
            ],
          ),
        ),
        if (isEmpty) ...[
          RiseIn(
            order: 1,
            child: Text(texts.ownRecipesEmpty, style: AppTypography.body),
          ),
          RiseIn(
            order: 2,
            child: WideButton(label: texts.ownRecipeNew, onTap: startNew),
          ),
        ] else
          const OwnRecipeList(),
      ],
    );
  }
}

/// A lock and "Only you can see them".
class _OnlyYou extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Row(
      spacing: AppSpacing.gap6,
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: OwnRecipeLayout.lockIcon,
          color: muted,
        ),
        Expanded(
          child: Text(
            AppLocalizations.of(context).ownRecipesPrivate,
            style: AppTypography.caption.copyWith(color: muted),
          ),
        ),
      ],
    );
  }
}
