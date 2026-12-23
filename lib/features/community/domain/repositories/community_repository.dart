import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/community/domain/entities/hidden_reason.dart';
import 'package:nush/features/community/domain/entities/people_list.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/domain/entities/report.dart';

/// Other users and what they share. Everything needs an account with a
/// picked `@name`.
abstract interface class CommunityRepository {
  /// Gives `NotFoundFailure` for a name nobody has, and also when one of
  /// the two has blocked the other.
  Future<Result<AuthorProfile>> profile(String handle);

  Future<Result<List<Person>>> findPeople(String query);

  Future<Result<List<Person>>> people(PeopleList list);

  /// The newest recipes of the people the user follows, and those among
  /// [keepIds] that are still shared.
  Future<Result<List<FriendRecipe>>> friendRecipes(Set<String> keepIds);

  Future<Result<void>> follow(String userId);

  Future<Result<void>> unfollow(String userId);

  /// Neither follows the other any more, and neither finds the other.
  Future<Result<void>> block(String userId);

  Future<Result<void>> unblock(String userId);

  /// Tells us about a recipe or a profile. The user doesn't see it any more,
  /// and a reported person is also blocked.
  Future<Result<void>> report(Report report);

  /// What others don't see of the user, and why, by the recipe's id.
  /// `Report.wholeProfile` is the profile.
  Future<Result<Map<String, HiddenReason>>> hiddenContent();

  /// What others read about the user. Empty texts are taken away. Gives
  /// `BadWordsFailure` for a word that isn't allowed.
  Future<Result<void>> saveProfile({
    required String displayName,
    required String bio,
  });
}
