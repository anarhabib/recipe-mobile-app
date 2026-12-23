import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/dish_photo.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/arrow_knob.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_frame.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_shade.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_title.dart';

/// The card of a recipe that isn't finished: like a photo card, with
/// "Draft" in place of the numbers. A tap goes on with it.
class OwnRecipeDraftCard extends StatefulWidget {
  const new({
    required this.recipe,
    required this.index,
    required this.languageCode,
    required this.onTap,
    super.key,
  });

  /// The draft as a recipe, for its name, photo and colors.
  final Recipe recipe;

  /// The card's place in the column. Later cards come in later.
  final int index;
  final String languageCode;
  final VoidCallback onTap;

  @override
  State<OwnRecipeDraftCard> createState() => _OwnRecipeDraftCardState();
}

class _OwnRecipeDraftCardState extends State<OwnRecipeDraftCard> {
  var _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final name = widget.recipe.title.resolve(widget.languageCode).trim();
    final title = name.isEmpty ? texts.ownRecipeNoName : name;

    return RiseIn(
      order: widget.index,
      scaleFrom: DiscoverLayout.cardEnterScale,
      child: Pressable(
        semanticLabel: '$title, ${texts.ownRecipeDraft}',
        onTap: widget.onTap,
        onPressedChanged: (isPressed) => setState(() => _isPressed = isPressed),
        pressedScale: DiscoverLayout.cardPressScale,
        child: ExcludeSemantics(
          child: PhotoCardFrame(
            height: DiscoverLayout.cardHeight,
            child: Stack(
              fit: .expand,
              children: [
                DishPhoto(recipe: widget.recipe),
                const PhotoCardShade(),
                Positioned(
                  left: DiscoverLayout.titleLeft,
                  top: DiscoverLayout.titleTop,
                  right: DiscoverLayout.titleRight,
                  child: PhotoCardTitle(title: title, subtitle: null),
                ),
                Positioned(
                  right: DiscoverLayout.knobInset,
                  top: DiscoverLayout.knobInset,
                  child: ArrowKnob(isPressed: _isPressed),
                ),
                Positioned(
                  left: DiscoverLayout.pillInset,
                  bottom: DiscoverLayout.pillInset,
                  child: _DraftPill(texts.ownRecipeDraft),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Draft" on white, so it isn't taken for the numbers of a finished dish.
/// The same in both modes, because it lies on a photo.
class _DraftPill extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: DiscoverLayout.pillHeight),
      padding: const .symmetric(horizontal: AppSpacing.gap14),
      decoration: const BoxDecoration(
        color: AppColors.onDark,
        borderRadius: AppRadii.pill,
      ),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          text,
          style: AppTypography.captionStrong.copyWith(color: AppColors.ink),
        ),
      ),
    );
  }
}
