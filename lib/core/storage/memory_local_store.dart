import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/store_key.dart';

/// Keeps values only until the app closes.
class MemoryLocalStore implements LocalStore {
  /// Starts with [values], or empty.
  new([Map<StoreKey, String> values = const {}]) : _values = {...values};

  final Map<StoreKey, String> _values;

  @override
  String? read(StoreKey key) => _values[key];

  @override
  Future<void> write(StoreKey key, String value) async => _values[key] = value;
}
