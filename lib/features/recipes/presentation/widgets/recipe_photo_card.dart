import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/community/data/friend_cards.dart';
import 'package:nush/features/community/presentation/shared_line.dart';
import 'package:nush/features/recipes/data/food_preferences_store.dart';
import 'package:nush/features/recipes/domain/entities/kitchen.dart';
import 'package:nush/features/recipes/domain/entities/other_kitchen.dart';
import 'package:nush/features/recipes/domain/entities/pantry_gap.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/domain/services/food_safety.dart';
import 'package:nush/features/recipes/domain/services/nutrition_calculator.dart';
import 'package:nush/features/recipes/presentation/food_texts.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_layout.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_face.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_frame.dart';
import 'package:nush/features/recipes/presentation/widgets/photo_card_heart.dart';

/// A large photo card for one dish on Discover. The whole card is a button
/// that opens the recipe. Its numbers are per serving and worked out from
/// the recipe's ingredients.
///
/// A friend's recipe says who shared it and when, in place of the kitchen.
class RecipePhotoCard extends ConsumerStatefulWidget {
  const new({
    required this.recipe,
    required this.kitchen,
    required this.languageCode,
    required this.height,
    required this.index,
    required this.onTap,
    this.missing,
    this.note,
    this.isFavorite = false,
    this.onFavorite,
    super.key,
  });

  final Recipe recipe;
  final Kitchen? kitchen;
  final String languageCode;
  final double height;

  /// The card's place in the column. Later cards come in later.
  final int index;
  final VoidCallback onTap;

  /// What is not at home. When it is set, the card says
  /// this in place of the kitchen.
  final PantryGap? missing;

  /// Something more important to say in the kitchen's place, such as why
  /// others can't see the recipe.
  final String? note;

  final bool isFavorite;

  /// Adds the recipe to the favorites or removes it, with a heart button on
  /// the card. Null in the swipe deck, which has its own heart button.
  final VoidCallback? onFavorite;

  @override
  ConsumerState<RecipePhotoCard> createState() => _RecipePhotoCardState();
}

class _RecipePhotoCardState extends ConsumerState<RecipePhotoCard> {
  var _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final title = widget.recipe.title.resolve(widget.languageCode);
    final subtitle = _subtitle(context);
    final meta = _metaLine(context);
    final onFavorite = widget.onFavorite;

    return RiseIn(
      order: widget.index,
      scaleFrom: DiscoverLayout.cardEnterScale,
      // The heart is next to the card's button, not inside it, so a tap on
      // it never opens the recipe.
      child: Stack(
        children: [
          Pressable(
            semanticLabel: [title, ?subtitle, meta].join(', '),
            onTap: widget.onTap,
            onPressedChanged: (isPressed) =>
                setState(() => _isPressed = isPressed),
            pressedScale: DiscoverLayout.cardPressScale,
            child: ExcludeSemantics(
              child: PhotoCardFrame(
                height: widget.height,
                child: PhotoCardFace(
                  recipe: widget.recipe,
                  title: title,
                  subtitle: subtitle,
                  meta: meta,
                  isPressed: _isPressed,
                  hasHeart: onFavorite != null,
                ),
              ),
            ),
          ),
          if (onFavorite != null)
            Positioned(
              right: DiscoverLayout.heartInset,
              bottom: DiscoverLayout.heartInset,
              child: PhotoCardHeart(
                title: title,
                isFavorite: widget.isFavorite,
                onTap: onFavorite,
              ),
            ),
        ],
      ),
    );
  }

  String? _subtitle(BuildContext context) {
    final texts = AppLocalizations.of(context);
    if (widget.note case final note?) return note;

    // A warning matters more than anything else the line could say.
    final preferences = ref.watch(foodPreferencesStoreProvider);
    if (FoodSafety.leaveOut(widget.recipe, preferences) case final left?) {
      return texts.allergyCookWithout(left.name.resolve(widget.languageCode));
    }

    final warnings = FoodTexts.warnings(
      texts,
      FoodSafety.check(widget.recipe, preferences),
      [for (final line in widget.recipe.ingredients) line.ingredient],
      widget.languageCode,
    );
    if (warnings.isNotEmpty) return '⚠ ${warnings.first}';

    final missing = widget.missing;
    if (missing != null) return _missingLine(texts, missing);

    final post = ref.watch(friendPostProvider(widget.recipe.id));
    if (post != null) {
      return SharedLine.textOf(texts, post, ref.watch(clockProvider)());
    }

    final name = widget.kitchen?.name.resolve(widget.languageCode);
    if (name == null || widget.kitchen == OtherKitchen.kitchen) return null;

    return texts.discoverCardKitchen(name);
  }

  /// Such as "Hamısı evdədir", "Duz yoxdur" or "1 məhsul çatmır · Duz
  /// yoxdur".
  String _missingLine(AppLocalizations texts, PantryGap missing) {
    final names = [
      for (final basic in missing.basics)
        basic.name.resolve(widget.languageCode),
    ];

    return [
      if (missing.count > 0 || names.isEmpty)
        texts.pantryMissing(missing.count),
      if (names.isNotEmpty) texts.pantryNoBasics(names.join(', ')),
    ].join(' · ');
  }

  String _metaLine(BuildContext context) {
    final serving = NutritionCalculator.perServing(widget.recipe);

    final texts = AppLocalizations.of(context);
    final meta = texts.discoverCardMeta(
      serving.calories.round(),
      widget.recipe.timeMinutes,
      serving.protein.round(),
    );

    return widget.recipe.isApproximate ? texts.approxBefore(meta) : meta;
  }
}
