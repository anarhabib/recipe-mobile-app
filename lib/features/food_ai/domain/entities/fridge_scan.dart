/// What the AI saw on the photos of the fridge. A photo only adds: what it
/// doesn't show may still be there.
class FridgeScan {
  const new({this.seenIds = const {}, this.unsureIds = const {}});

  final Set<String> seenIds;

  /// Probably there. The user checks these.
  final Set<String> unsureIds;

  /// Both photos together.
  FridgeScan plus(FridgeScan other) {
    final seen = {...seenIds, ...other.seenIds};

    return FridgeScan(
      seenIds: seen,
      unsureIds: {...unsureIds, ...other.unsureIds}.difference(seen),
    );
  }
}
