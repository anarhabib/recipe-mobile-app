import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/basket/presentation/widgets/basket_layout.dart';

/// Shares the list with any app: a glass circle as tall as the WhatsApp
/// button next to it.
class ShareListButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Pressable(
      onTap: onTap,
      semanticLabel: AppLocalizations.of(context).shareList,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: surface.withValues(alpha: AppGlass.meshCardFill),
        // See ShoppingListCard: no blur on the smooth gradient.
        blurred: false,
        child: const SizedBox.square(
          dimension: AppSpacing.ctaHeight,
          child: Icon(Icons.share_outlined, size: BasketLayout.shareIcon),
        ),
      ),
    );
  }
}
