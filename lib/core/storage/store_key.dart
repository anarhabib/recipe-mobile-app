/// Everything the app saves on the phone, one value per key.
///
/// The value's own name is the key in storage. Renaming one makes the app
/// forget what was saved under the old name.
enum StoreKey {
  /// The language code, such as `ru`.
  language,

  /// Whether Welcome was finished once.
  welcomeSeen,

  /// The shopping basket, as JSON.
  basket,

  /// Whether to tell the user when Wolt Market can be used.
  notifyMe,
}
