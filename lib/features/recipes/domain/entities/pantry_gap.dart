import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// What a recipe needs and is not at home.
///
/// `basics` are things like salt. They don't count in `count`, but the card
/// names them.
typedef PantryGap = ({int count, List<Ingredient> basics});
