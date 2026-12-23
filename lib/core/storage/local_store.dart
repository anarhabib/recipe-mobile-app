import 'package:nush/core/storage/store_key.dart';

/// Saves texts on the phone. Lists and objects are saved as JSON text.
///
/// Reading is instant, because everything is loaded when the app starts.
abstract interface class LocalStore {
  /// What is saved under [key], or null when nothing is.
  String? read(StoreKey key);

  /// Saves [value] under [key]. [read] returns it at once; the future ends
  /// when it is on the phone's disk.
  Future<void> write(StoreKey key, String value);
}
