import 'dart:async';
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/capitalize_first.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/features/basket/data/dtos/own_item_dto.dart';
import 'package:mise/features/basket/domain/entities/own_item.dart';
import 'package:mise/features/basket/domain/services/own_item_parser.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_items.g.dart';

/// What the user typed into the basket, newest first. Saved on the phone,
/// apart from the recipes' basket.
@Riverpod(keepAlive: true)
class OwnItems extends _$OwnItems {
  static final _log = Logger('OwnItems');

  @override
  List<OwnItem> build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.ownItems);
    if (saved == null) return const [];

    try {
      return _decode(saved);
    } on FormatException catch (error) {
      _log.warning('Could not read the own items', error);
    } on CheckedFromJsonException catch (error) {
      _log.warning('Could not read the own items', error);
    }

    return const [];
  }

  /// Puts what the user typed, such as `2 çörək`, first on the list.
  /// Something that is there already is not listed twice: it moves up with
  /// the new amount and has to be bought again.
  void add(String text) {
    if (text.trim().isEmpty) return;

    final typed = OwnItemParser.parse(text);
    final language = ref.read(appLocaleProvider).languageCode;
    final name = capitalizeFirst(typed.name, language);

    _save([
      typed.copyWith(name: name),
      for (final item in state)
        if (!item.isNamed(name)) item,
    ]);
  }

  /// Ticks [tapped] as bought, or unticks it.
  void toggle(OwnItem tapped) {
    _save([
      for (final item in state)
        if (item == tapped) item.copyWith(isBought: !item.isBought) else item,
    ]);
  }

  void remove(OwnItem removed) {
    _save([
      for (final item in state)
        if (item != removed) item,
    ]);
  }

  void clear() => _save(const []);

  /// Takes over the list from the account.
  void replaceAll(List<OwnItem> items) => _save(items);

  void _save(List<OwnItem> items) {
    state = items;
    final dtos = [for (final item in items) OwnItemDto.fromEntity(item)];

    unawaited(
      ref.read(localStoreProvider).write(StoreKey.ownItems, jsonEncode(dtos)),
    );
  }

  static List<OwnItem> _decode(String text) {
    final json = jsonDecode(text);
    if (json is! List<Object?>) {
      throw FormatException('The own items are not a list', text);
    }

    return [
      for (final item in json.whereType<Map<String, Object?>>())
        OwnItemDto.fromJson(item).toEntity(),
    ];
  }
}
