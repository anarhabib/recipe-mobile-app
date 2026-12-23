import 'dart:async';

import 'package:mise/core/errors/result.dart';
import 'package:mise/features/community/data/friend_sync.dart';
import 'package:mise/features/community/data/people.dart';
import 'package:mise/features/community/data/repositories/community_repository_provider.dart';
import 'package:mise/features/community/domain/repositories/community_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'community_actions.g.dart';

/// What the user does with other people. After each change that worked, the
/// profiles, the lists and the friends' recipes are asked for again. Every
/// method gives true when the server agreed.
class CommunityActions {
  const new(this._ref);

  final Ref _ref;

  CommunityRepository get _repository => _ref.read(communityRepositoryProvider);

  Future<bool> follow(String userId) => _do(_repository.follow(userId));

  Future<bool> unfollow(String userId) => _do(_repository.unfollow(userId));

  Future<bool> block(String userId) => _do(_repository.block(userId));

  Future<bool> unblock(String userId) => _do(_repository.unblock(userId));

  Future<bool> saveProfile({required String displayName, required String bio}) {
    return _do(_repository.saveProfile(displayName: displayName, bio: bio));
  }

  Future<bool> _do(Future<Result<void>> change) async {
    if (await change is! Ok) return false;

    _ref
      ..invalidate(authorProfileProvider)
      ..invalidate(peopleProvider)
      ..invalidate(foundPeopleProvider);
    unawaited(_ref.read(friendSyncProvider.notifier).load());

    return true;
  }
}

@Riverpod(keepAlive: true)
CommunityActions communityActions(Ref ref) => CommunityActions(ref);
