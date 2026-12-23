import 'dart:async';

import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/data/friend_sync.dart';
import 'package:nush/features/community/data/my_family.dart';
import 'package:nush/features/community/data/repositories/family_repository_provider.dart';
import 'package:nush/features/community/domain/repositories/family_repository.dart';
import 'package:nush/features/own_recipes/data/own_recipes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'family_actions.g.dart';

/// What the user does with their family. After each change that worked, the
/// family and its recipes are asked for again.
class FamilyActions {
  const new(this._ref);

  final Ref _ref;

  FamilyRepository get _repository => _ref.read(familyRepositoryProvider);

  Future<Result<void>> create(String name) => _do(_repository.create(name));

  Future<Result<void>> join(String code) => _do(_repository.join(code));

  Future<Result<void>> remove(String userId) => _do(_repository.remove(userId));

  Future<Result<void>> leave() async {
    final result = await _do(_repository.leave());
    // The server did the same, so a next family never sees them.
    if (result is Ok) _ref.read(ownRecipesProvider.notifier).takeFromFamily();

    return result;
  }

  Future<Result<void>> _do(Future<Result<void>> change) async {
    final result = await change;
    if (result is! Ok) return result;

    _ref.invalidate(myFamilyProvider);
    unawaited(_ref.read(friendSyncProvider.notifier).load());

    return result;
  }
}

@Riverpod(keepAlive: true)
FamilyActions familyActions(Ref ref) => FamilyActions(ref);
