import 'package:mise/features/community/domain/entities/author_profile.dart';
import 'package:mise/features/community/domain/entities/friend_recipe.dart';
import 'package:mise/features/own_recipes/domain/entities/recipe_audience.dart';

import '../own_recipes/example_own_recipe.dart';

const leyla = AuthorProfile(
  id: 'leyla-id',
  handle: 'leyla',
  displayName: 'Leyla Məmmədova',
  bio: 'Nənəmin reseptlərini bişirirəm.',
  recipeCount: 1,
  followerCount: 12,
  followingCount: 5,
);

const murad = AuthorProfile(id: 'murad-id', handle: 'murad_b');

/// The noon the example day is on.
final exampleNoon = DateTime.utc(2026, 12, 23, 12);

/// Shared by [leyla], two hours before [exampleNoon].
final leylasPorridge = FriendRecipe(
  authorId: leyla.id,
  handle: leyla.handle,
  displayName: leyla.displayName,
  sharedAt: DateTime.utc(2026, 12, 23, 10),
  recipe: ownPorridge.copyWith(
    name: 'Leylanın yulafı',
    photo: 'porridge-1.jpg',
    audience: RecipeAudience.followers,
  ),
);
