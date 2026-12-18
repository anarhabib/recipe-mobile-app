import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/basket_target.dart';
import 'package:mise/core/widgets/fly_to_target.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The saffron tinted-glass + next to Cook this. A dot flies from it to the
/// basket in the tab bar (animation 10).
///
/// Only the flight is built now. Adding the ingredients to a real basket,
/// and the badge with their count, come in Phase 3.
class QuickAddButton extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saffron = AppPalette.of(context).saffron;

    return Pressable(
      semanticLabel: AppLocalizations.of(context).discoverAddToBasket,
      pressedScale: 0.94,
      onTap: () => unawaited(
        FlyToTarget.fly(
          context,
          to: ref.read(basketTargetProvider),
          color: saffron,
        ),
      ),
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Center(
          child: GlassSurface(
            borderRadius: AppRadii.pill,
            fill: saffron.withValues(alpha: DiscoverLayout.plusFill),
            tinted: true,
            shadows: AppShadows.glassTinted,
            child: SizedBox.square(
              dimension: AppSpacing.iconButton,
              child: Icon(
                Icons.add,
                size: DiscoverLayout.plusIcon,
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
