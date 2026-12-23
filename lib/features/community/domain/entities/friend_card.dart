import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';

/// Somebody else's recipe with its ingredients looked up, ready for a photo
/// card: who shared it and when, and the dish.
typedef FriendCard = ({FriendRecipe post, Recipe recipe});
