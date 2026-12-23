/// A badge on a profile. It is there once it is earned, and nothing shows
/// the ones that aren't.
enum ProfileBadge {
  /// Cooked a first dish and shared its photo.
  firstCook,

  /// Cooked ten dishes.
  tenCooks,

  /// Shared a first recipe.
  firstRecipe,

  /// Others cooked their recipes ten times.
  popular;

  static const _many = 10;

  /// The badges earned by somebody who cooked [cooks] dishes and shares
  /// [recipes], which others cooked [cookedByOthers] times. A number that
  /// isn't known yet is null and earns nothing.
  static List<ProfileBadge> earned({
    required int recipes,
    int? cooks,
    int? cookedByOthers,
  }) {
    return [
      if ((cooks ?? 0) >= 1) firstCook,
      if ((cooks ?? 0) >= _many) tenCooks,
      if (recipes >= 1) firstRecipe,
      if ((cookedByOthers ?? 0) >= _many) popular,
    ];
  }
}
