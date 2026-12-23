import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Calls the database functions of the community, and turns what goes wrong
/// into failures.
class CommunityServer {
  const new(this._client);

  static final _log = Logger('CommunityServer');
  static const _timeout = Duration(seconds: 15);

  /// What a function says about a blocked word.
  static const _badWords = 'bad_words';

  final SupabaseClient _client;

  /// The rows that [function] gives.
  Future<Result<List<T>>> rows<T>(
    String function,
    T Function(Map<String, Object?> row) read, {
    Map<String, Object?> params = const {},
  }) {
    return _run(() async {
      final rows = await _client.rpc<List<Object?>>(function, params: params);

      return [
        for (final row in rows.whereType<Map<String, Object?>>()) read(row),
      ];
    });
  }

  /// The one text that [function] gives.
  Future<Result<String>> text(String function) {
    return _run(() => _client.rpc<String>(function));
  }

  /// Calls a [function] that only changes something.
  Future<Result<void>> change(
    String function, {
    Map<String, Object?> params = const {},
  }) {
    return _run(() => _client.rpc<void>(function, params: params));
  }

  Future<Result<T>> _run<T>(Future<T> Function() ask) async {
    try {
      return Ok(await ask().timeout(_timeout));
    } on PostgrestException catch (error) {
      _log.warning('The server refused a community request', error);

      return Err(
        error.message == _badWords
            ? BadWordsFailure(error)
            : DataFailure(error),
      );
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the answer', error);

      return Err(DataFailure(error));
    } on Exception catch (error) {
      return Err(NetworkFailure(error));
    }
  }
}
