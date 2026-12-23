import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/cooked/domain/entities/cooked_post.dart';

part 'recipe_cooks.freezed.dart';
part 'recipe_cooks.g.dart';

/// Who cooked a recipe.
@freezed
abstract class RecipeCooks with _$RecipeCooks {
  const factory({
    /// How many people cooked it. More than [posts] when the user doesn't
    /// follow all of them.
    @Default(0) int count,

    /// The photos the user may see: their own first, then the newest.
    @Default(<CookedPost>[]) List<CookedPost> posts,
  }) = _RecipeCooks;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$RecipeCooksFromJson(json);

  /// The user's own photo, or null while they have none here.
  CookedPost? get mine => posts.where((post) => post.isMine).firstOrNull;

  /// Whether some people's photos aren't shown to the user.
  bool get hasUnseen => count > posts.length;
}
