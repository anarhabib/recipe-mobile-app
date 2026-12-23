import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/dish_photo.dart';
import 'package:nush/core/widgets/ingredient_tile.dart';
import 'package:nush/core/widgets/own_meal_stand_in.dart';
import 'package:nush/features/nutrition/domain/entities/diary_dish.dart';
import 'package:nush/features/nutrition/presentation/widgets/diary_layout.dart';

/// A dish's photo as a small rounded square. An own meal has its colors
/// instead, and a single food its icon.
class MealPhoto extends StatelessWidget {
  const new({required this.dish, super.key});

  final DiaryDish dish;

  // Most photos are wider than tall and the square is cut from the middle,
  // so more than the square's own width must be decoded to stay sharp.
  static const _photoShape = 1.5;

  @override
  Widget build(BuildContext context) {
    const size = DiaryLayout.mealPhoto;
    final pixels = size * _photoShape * MediaQuery.devicePixelRatioOf(context);

    return ClipRRect(
      borderRadius: DiaryLayout.mealPhotoRadius,
      child: SizedBox.square(
        dimension: size,
        child: switch (dish) {
          RecipeDiaryDish(:final recipe) => DishPhoto(
            recipe: recipe,
            decodeWidth: pixels.round(),
          ),
          OwnDiaryDish(:final summary) => OwnMealStandIn(summary: summary),
          FoodDiaryDish(:final ingredient) => IngredientTile(
            icon: ingredient.icon,
            color: Color(ingredient.color),
            dimension: size,
          ),
        },
      ),
    );
  }
}
