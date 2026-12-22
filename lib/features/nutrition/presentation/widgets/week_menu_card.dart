import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/ink_pill_button.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/presentation/widgets/dish_circles.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_heading.dart';
import 'package:mise/features/nutrition/presentation/widgets/week_menu_sheet.dart';
import 'package:mise/features/planner/data/week_menu_offer.dart';

/// Offers the automatic week menu on the Diary, while the coming week has
/// free meals. It takes no place for someone who can't use it.
/// Design: `design/screens/WeekMenu.dc.html`, screen 1.
class WeekMenuCard extends ConsumerWidget {
  const new({super.key});

  static Future<void> _start(BuildContext context) async {
    final isReady = await showWeekMenuSheet(context);
    if (!isReady || !context.mounted) return;

    unawaited(context.pushNamed(AppRoute.weekMenu.name));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dishes = ref.watch(weekMenuOfferProvider).value ?? const [];
    if (dishes.isEmpty) return const SizedBox.shrink();

    final texts = AppLocalizations.of(context);
    final surface = Theme.of(context).colorScheme.surface;

    return Padding(
      padding: const .only(top: AppSpacing.gap14),
      child: RiseIn(
        order: 1,
        child: GlassSurface(
          borderRadius: AppRadii.listCardLarge,
          fill: surface.withValues(alpha: AppGlass.meshCardFill),
          // See WeekStrip: no blur on the smooth gradient.
          blurred: false,
          child: Padding(
            padding: const .all(AppSpacing.gap16),
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: AppSpacing.gap10,
              children: [
                const WeekMenuHeading(),
                Text(texts.weekMenuText, style: AppTypography.caption),
                Row(
                  spacing: AppSpacing.gap12,
                  children: [
                    Expanded(child: DishCircles(dishes: dishes)),
                    InkPillButton(
                      label: texts.weekMenuStart,
                      onTap: () => unawaited(_start(context)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
