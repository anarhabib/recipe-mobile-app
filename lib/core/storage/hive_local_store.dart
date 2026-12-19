import 'package:hive_ce/hive_ce.dart';
import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/storage/store_key.dart';

/// Saves values in a Hive *box*: a small file that works like a map.
class HiveLocalStore implements LocalStore {
  const new(this._box);

  // The app's old name. Renaming the box would lose what people saved.
  static const _boxName = 'mise';

  final Box<String> _box;

  /// Opens the box and loads it. `Hive` must know its folder first.
  static Future<HiveLocalStore> open() async {
    return HiveLocalStore(await Hive.openBox<String>(_boxName));
  }

  @override
  String? read(StoreKey key) => _box.get(key.name);

  @override
  Future<void> write(StoreKey key, String value) => _box.put(key.name, value);
}
