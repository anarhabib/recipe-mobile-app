import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/domain/entities/friend_recipe.dart';
import 'package:nush/features/community/domain/entities/hidden_reason.dart';
import 'package:nush/features/community/domain/entities/people_list.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/domain/entities/report.dart';
import 'package:nush/features/community/domain/repositories/community_repository.dart';

/// A server with some other users. Following and blocking change it, and
/// only recipes of followed people are given.
class FakeCommunityRepository implements CommunityRepository {
  new({this.profiles = const [], this.posts = const []});

  List<AuthorProfile> profiles;
  List<FriendRecipe> posts;
  final Set<String> followed = {};
  final Set<String> blocked = {};
  final List<Report> reports = [];

  /// What others don't see of the user of the app.
  Map<String, HiddenReason> hidden = {};

  /// When it is set, every request fails with it.
  Failure? failure;

  /// The recipes the app asked to keep the last time.
  Set<String> keptIds = {};

  /// What the app saved about the user: the name and the words.
  (String, String)? saved;

  Result<T> _answer<T>(T Function() value) {
    final failure = this.failure;

    return failure == null ? Ok(value()) : Err(failure);
  }

  AuthorProfile _seen(AuthorProfile profile) {
    return profile.copyWith(isFollowing: followed.contains(profile.id));
  }

  Iterable<Person> get _people => profiles
      .where((profile) => !blocked.contains(profile.id))
      .map((profile) => _seen(profile).person);

  @override
  Future<Result<AuthorProfile>> profile(String handle) async {
    for (final profile in profiles) {
      if (profile.handle != handle || blocked.contains(profile.id)) continue;

      return _answer(() => _seen(profile));
    }

    return const Err(NotFoundFailure('profile'));
  }

  @override
  Future<Result<List<Person>>> findPeople(String query) async {
    return _answer(
      () => _people.where((it) => it.handle.contains(query)).toList(),
    );
  }

  @override
  Future<Result<List<Person>>> people(PeopleList list) async {
    return _answer(
      () => switch (list) {
        .following => _people.where((it) => it.isFollowing).toList(),
        .followers => const [],
        .blocked => [
          for (final profile in profiles)
            if (blocked.contains(profile.id)) profile.person,
        ],
      },
    );
  }

  @override
  Future<Result<List<FriendRecipe>>> friendRecipes(Set<String> keepIds) async {
    keptIds = keepIds;

    return _answer(
      () => [
        for (final post in posts)
          if (followed.contains(post.authorId) &&
              !reports.any((it) => it.recipeId == post.recipe.id))
            post,
      ],
    );
  }

  @override
  Future<Result<void>> follow(String userId) async =>
      _answer(() => followed.add(userId));

  @override
  Future<Result<void>> unfollow(String userId) async =>
      _answer(() => followed.remove(userId));

  @override
  Future<Result<void>> block(String userId) async => _answer(() {
    blocked.add(userId);
    followed.remove(userId);
  });

  @override
  Future<Result<void>> unblock(String userId) async =>
      _answer(() => blocked.remove(userId));

  @override
  Future<Result<void>> report(Report report) async => _answer(() {
    reports.add(report);
    if (report.recipeId != Report.wholeProfile) return;

    blocked.add(report.authorId);
    followed.remove(report.authorId);
  });

  @override
  Future<Result<Map<String, HiddenReason>>> hiddenContent() async =>
      _answer(() => hidden);

  @override
  Future<Result<void>> saveProfile({
    required String displayName,
    required String bio,
  }) async => _answer(() => saved = (displayName, bio));
}
