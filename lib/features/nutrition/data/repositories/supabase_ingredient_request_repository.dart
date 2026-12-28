import 'package:logging/logging.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Writes a name into a table of requests, which only we can read.
class SupabaseIngredientRequestRepository
    implements IngredientRequestRepository {
  const new(this._client, {this._table = 'ingredient_requests'});

  static final _log = Logger('SupabaseIngredientRequestRepository');

  static const _timeout = Duration(seconds: 15);

  final SupabaseClient _client;
  final String _table;

  @override
  Future<Result<void>> send(String name, {required String languageCode}) async {
    try {
      await _client
          .from(_table)
          .insert({'name': name.trim(), 'language_code': languageCode})
          .timeout(_timeout);
    } on PostgrestException catch (error) {
      _log.warning('The server refused the request', error);

      return Err(DataFailure(error));
    } on Exception catch (error) {
      return Err(NetworkFailure(error));
    }

    return const Ok(null);
  }
}
