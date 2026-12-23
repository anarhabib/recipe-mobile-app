import 'package:nush/core/errors/result.dart';
import 'package:nush/features/community/data/can_share_recipes.dart';
import 'package:nush/features/community/data/repositories/community_repository_provider.dart';
import 'package:nush/features/community/domain/entities/hidden_reason.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'hidden_content.g.dart';

/// What others don't see of the user's own things, and why, by the recipe's
/// id. `Report.wholeProfile` is the profile. Empty without an answer: then
/// the app says nothing about it.
@riverpod
Future<Map<String, HiddenReason>> hiddenContent(Ref ref) async {
  if (!ref.watch(canShareRecipesProvider)) return const {};

  final result = await ref.watch(communityRepositoryProvider).hiddenContent();

  return switch (result) {
    Ok(:final value) => value,
    Err() => const {},
  };
}
