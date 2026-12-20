import 'dart:async';
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flag.dart';
import 'package:mise/core/flags/flag_source.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'saved_flags.g.dart';

/// The switches of the features this app knows. Widgets don't read it: they
/// ask `featureFlagsProvider`.
///
/// Starts with the ones saved on the phone, or with none. The server is
/// asked once per start, and its answer is used at once, so switching a
/// broken feature off helps immediately.
@Riverpod(keepAlive: true)
class SavedFlags extends _$SavedFlags {
  static final _log = Logger('SavedFlags');

  @override
  Map<Feature, FeatureFlag> build() {
    unawaited(_refresh());

    return _readSaved();
  }

  Future<void> _refresh() async {
    try {
      final rows = await ref.read(flagSourceProvider)();
      if (!ref.mounted) return;

      state = _parse(rows);
      await ref
          .read(localStoreProvider)
          .write(StoreKey.featureFlags, jsonEncode(rows));
    } on Exception catch (error) {
      _log.info('Kept the saved feature flags', error);
    }
  }

  Map<Feature, FeatureFlag> _readSaved() {
    final text = ref.read(localStoreProvider).read(StoreKey.featureFlags);
    if (text == null) return const {};

    try {
      final json = jsonDecode(text);

      return json is List<Object?> ? _parse(json) : const {};
    } on FormatException catch (error) {
      _log.warning('Could not read the saved feature flags', error);

      return const {};
    }
  }

  static Map<Feature, FeatureFlag> _parse(List<Object?> rows) {
    final flags = <Feature, FeatureFlag>{};

    for (final row in rows.whereType<Map<String, Object?>>()) {
      final flag = _parseRow(row);
      if (flag == null) continue;

      final feature = Feature.fromCode(flag.key);
      if (feature != null) flags[feature] = flag;
    }

    return flags;
  }

  /// Null for a row this app can't read, such as one with a newer plan. Its
  /// feature is then off, and the other rows still count.
  static FeatureFlag? _parseRow(Map<String, Object?> row) {
    try {
      return FeatureFlag.fromJson(row);
    } on CheckedFromJsonException catch (error) {
      _log.warning('Skipped a feature flag', error);

      return null;
    }
  }
}
