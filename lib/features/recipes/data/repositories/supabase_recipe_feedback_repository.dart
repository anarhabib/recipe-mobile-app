import 'package:logging/logging.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/recipes/domain/entities/recipe_feedback.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_feedback_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Writes feedback into the table `recipe_feedback`, which only we can read.
class SupabaseRecipeFeedbackRepository implements RecipeFeedbackRepository {
  const new(this._client);

  static final _log = Logger('SupabaseRecipeFeedbackRepository');

  static const _timeout = Duration(seconds: 15);

  final SupabaseClient _client;

  @override
  Future<Result<void>> send(RecipeFeedback feedback) async {
    final note = feedback.note.trim();

    try {
      await _client
          .from('recipe_feedback')
          .insert({
            'recipe_id': feedback.recipeId,
            'kind': feedback.kind.code,
            'note': note.isEmpty ? null : note,
            'language_code': feedback.languageCode,
          })
          .timeout(_timeout);
    } on PostgrestException catch (error) {
      _log.warning('The server refused the feedback', error);

      return Err(DataFailure(error));
    } on Exception catch (error) {
      return Err(NetworkFailure(error));
    }

    return const Ok(null);
  }
}
