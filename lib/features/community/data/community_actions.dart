import 'dart:async';

import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/data/friend_sync.dart';
import 'package:nush/features/community/data/people.dart';
import 'package:nush/features/community/data/repositories/community_repository_provider.dart';
import 'package:nush/features/community/domain/entities/report.dart';
import 'package:nush/features/community/domain/repositories/community_repository.dart';
import 'package:nush/features/cooked/data/recipe_cooks_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'community_actions.g.dart';

/// What the user does with other people. After each change that worked, the
/// profiles, the lists, the friends' recipes and their photos are asked for
/// again. Every method gives true when the server agreed.
class CommunityActions {
  const new(this._ref);

  final Ref _ref;

  CommunityRepository get _repository => _ref.read(communityRepositoryProvider);

  Future<bool> follow(String userId) => _do(_repository.follow(userId));

  Future<bool> unfollow(String userId) => _do(_repository.unfollow(userId));

  Future<bool> block(String userId) => _do(_repository.block(userId));

  Future<bool> unblock(String userId) => _do(_repository.unblock(userId));

  Future<bool> report(Report report) => _do(_repository.report(report));

  /// Gives the answer itself: it can be a word that isn't allowed.
  Future<Result<void>> saveProfile({
    required String displayName,
    required String bio,
  }) async {
    final result = await _repository.saveProfile(
      displayName: displayName,
      bio: bio,
    );
    if (result is Ok) _refresh();

    return result;
  }

  Future<bool> _do(Future<Result<void>> change) async {
    if (await change is! Ok) return false;

    _refresh();

    return true;
  }

  void _refresh() {
    _ref
      ..invalidate(authorProfileProvider)
      ..invalidate(peopleProvider)
      ..invalidate(foundPeopleProvider)
      ..invalidate(recipeCooksProvider);
    unawaited(_ref.read(friendSyncProvider.notifier).load());
  }
}

@Riverpod(keepAlive: true)
CommunityActions communityActions(Ref ref) => CommunityActions(ref);
