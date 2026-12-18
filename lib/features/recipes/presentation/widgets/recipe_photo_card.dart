import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:mise/features/recipes/presentation/widgets/card_reveal.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_face.dart';
import 'package:mise/features/recipes/presentation/widgets/photo_card_motion.dart';

/// A large photo card for one dish on Discover. The whole card is a button
/// that opens the recipe. Its numbers are per serving and worked out from
/// the recipe's ingredients.
class RecipePhotoCard extends StatefulWidget {
  const new({
    required this.recipe,
    required this.kitchen,
    required this.languageCode,
    required this.height,
    required this.index,
    required this.onTap,
    this.missing,
    this.showHeart = false,
    super.key,
  });

  final Recipe recipe;
  final Kitchen? kitchen;
  final String languageCode;
  final double height;

  /// The card's place in the column. Later cards come in later.
  final int index;
  final VoidCallback onTap;

  /// How many ingredients are not at home. When it is set, the card says
  /// this in place of the kitchen.
  final int? missing;

  /// Whether the card says that the recipe is a favorite. Not used in the
  /// swipe deck, which has its own heart button.
  final bool showHeart;

  @override
  State<RecipePhotoCard> createState() => _RecipePhotoCardState();
}

class _RecipePhotoCardState extends State<RecipePhotoCard>
    with SingleTickerProviderStateMixin {
  late final PhotoCardMotion _motion;
  var _isPressed = false;

  @override
  void initState() {
    super.initState();
    _motion = PhotoCardMotion(vsync: this, index: widget.index);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _motion.start(still: ReducedMotion.isOn(context));
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.recipe.title.resolve(widget.languageCode);
    final subtitle = _subtitle(context);
    final meta = _metaLine(context);
    final favorite = widget.showHeart
        ? AppLocalizations.of(context).favoriteButton
        : null;

    return Pressable(
      semanticLabel: [title, ?subtitle, meta, ?favorite].join(', '),
      onTap: widget.onTap,
      onPressedChanged: (isPressed) => setState(() => _isPressed = isPressed),
      pressedScale: DiscoverLayout.cardPressScale,
      duration: AppDurations.cardPress,
      child: ExcludeSemantics(
        child: CardReveal(
          progress: _motion.card,
          height: widget.height,
          child: PhotoCardFace(
            recipe: widget.recipe,
            title: title,
            subtitle: subtitle,
            meta: meta,
            motion: _motion,
            isPressed: _isPressed,
            showHeart: widget.showHeart,
          ),
        ),
      ),
    );
  }

  String? _subtitle(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final missing = widget.missing;
    if (missing != null) return texts.pantryMissing(missing);

    final name = widget.kitchen?.name.resolve(widget.languageCode);
    if (name == null) return null;

    return texts.discoverCardKitchen(name);
  }

  String _metaLine(BuildContext context) {
    final serving = NutritionCalculator.perServing(widget.recipe);

    return AppLocalizations.of(context).discoverCardMeta(
      serving.calories.round(),
      widget.recipe.timeMinutes,
      serving.protein.round(),
    );
  }
}
