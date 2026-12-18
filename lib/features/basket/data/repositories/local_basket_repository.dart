import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/basket/data/dtos/basket_entry_dto.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/basket/domain/repositories/basket_repository.dart';

/// The basket saved on the phone as one JSON list.
class LocalBasketRepository implements BasketRepository {
  const new(this._store);

  static final _log = Logger('LocalBasketRepository');

  final LocalStore _store;

  /// A basket that can't be read starts empty. An error here would come
  /// back on every start, and the user couldn't fix it.
  @override
  Future<Result<List<BasketEntry>>> entries() async {
    final text = _store.read(StoreKey.basket);
    if (text == null) return const Ok([]);

    try {
      return Ok(_decode(text));
    } on FormatException catch (error) {
      _log.warning('Could not read the saved basket', error);
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the saved basket', error);
    }

    return const Ok([]);
  }

  @override
  Future<Result<void>> save(List<BasketEntry> entries) async {
    final dtos = [
      for (final entry in entries) BasketEntryDto.fromEntity(entry),
    ];

    try {
      await _store.write(StoreKey.basket, jsonEncode(dtos));

      return const Ok(null);
    } on Object catch (error) {
      // Not only exceptions: Hive throws a HiveError, which is an Error.
      _log.warning('Could not save the basket', error);

      return Err(DataFailure(error));
    }
  }

  static List<BasketEntry> _decode(String text) {
    final json = jsonDecode(text);
    if (json is! List<Object?>) {
      throw FormatException('The basket is not a list', text);
    }

    return [for (final item in json) _entryFrom(item)];
  }

  static BasketEntry _entryFrom(Object? json) {
    if (json is! Map<String, Object?>) {
      throw FormatException('A basket entry is not an object', json);
    }

    return BasketEntryDto.fromJson(json).toEntity();
  }
}
