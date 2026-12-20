import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/nutrition/data/dtos/body_profile_dto.dart';
import 'package:mise/features/nutrition/domain/entities/body_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'body_profile_store.g.dart';

/// The user's body, or null until they tell it.
///
/// Only on this phone, on purpose: it is health data, and the account needs
/// only the goals made from it.
@Riverpod(keepAlive: true)
class BodyProfileStore extends _$BodyProfileStore {
  @override
  BodyProfile? build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.bodyProfile);
    if (saved == null) return null;

    try {
      return BodyProfileDto.read(jsonDecode(saved));
    } on FormatException {
      // Without the error: it would write the user's body into the log.
      Logger('BodyProfileStore').warning('Could not read the body profile');

      return null;
    }
  }

  void save(BodyProfile body) {
    state = body;
    unawaited(
      ref
          .read(localStoreProvider)
          .write(StoreKey.bodyProfile, jsonEncode(BodyProfileDto.toJson(body))),
    );
  }
}
