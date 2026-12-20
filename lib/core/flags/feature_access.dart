/// What the user may do with a feature.
enum FeatureAccess {
  /// Not ready, or not for this app version. Show nothing of it.
  off,

  /// It works, but only with Nush Plus.
  needsPlus,

  /// The user may use it.
  on,
}
