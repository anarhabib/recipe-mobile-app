import 'package:logging/logging.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Writes into the table `ingredient_requests`, which only we can read.
class SupabaseIngredientRequestRepository
    implements IngredientRequestRepository {
  const new(this._client);

  static final _log = Logger('SupabaseIngredientRequestRepository');

  static const _timeout = Duration(seconds: 15);

  final SupabaseClient _client;

  @override
  Future<Result<void>> send(String name, {required String languageCode}) async {
    try {
      await _client
          .from('ingredient_requests')
          .insert({'name': name.trim(), 'language_code': languageCode})
          .timeout(_timeout);
    } on PostgrestException catch (error) {
      _log.warning('The server refused the ingredient request', error);

      return Err(DataFailure(error));
    } on Exception catch (error) {
      return Err(NetworkFailure(error));
    }

    return const Ok(null);
  }
}
