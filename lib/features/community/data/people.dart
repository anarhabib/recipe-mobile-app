import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/data/repositories/community_repository_provider.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/domain/entities/people_list.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/domain/services/profile_rules.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'people.g.dart';

/// The public profile of the user called [handle].
@riverpod
Future<AuthorProfile> authorProfile(Ref ref, String handle) async {
  return await _valueOf(ref.watch(communityRepositoryProvider).profile(handle));
}

/// One of the user's own lists of people, the newest first.
@riverpod
Future<List<Person>> people(Ref ref, PeopleList list) async {
  return await _valueOf(ref.watch(communityRepositoryProvider).people(list));
}

/// People whose name fits [query]. Nobody for a text that is too short.
@riverpod
Future<List<Person>> foundPeople(Ref ref, String query) async {
  if (query.length < ProfileRules.minSearchLength) return const [];

  return await _valueOf(
    ref.watch(communityRepositoryProvider).findPeople(query),
  );
}

Future<T> _valueOf<T>(Future<Result<T>> result) async {
  return switch (await result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
}
