import 'package:nush/features/recipes/domain/entities/allergen.dart';

/// What a dish has of the things the user doesn't want.
class FoodCheck {
  const new({
    this.contains = const {},
    this.mayContain = const {},
    this.unwantedIds = const {},
    this.isUnknown = false,
    this.isUnchecked = false,
  });

  /// Picked allergens that the dish has.
  final Set<Allergen> contains;

  /// Picked allergens that some brands of an ingredient have.
  final Set<Allergen> mayContain;

  /// Single ingredients the user left out, that the dish has.
  final Set<String> unwantedIds;

  /// An ingredient has no allergen data, so nothing can be said about it.
  final bool isUnknown;

  /// A recipe a person or the AI wrote: its text may name more than its
  /// list of ingredients does.
  final bool isUnchecked;

  /// Has something the user doesn't want, or can't be checked at all.
  bool get isExcluded =>
      contains.isNotEmpty || unwantedIds.isNotEmpty || isUnknown;

  /// Nothing sure against it, but the user has to look at the labels.
  bool get isUncertain => !isExcluded && (mayContain.isNotEmpty || isUnchecked);

  bool get isClear => !isExcluded && !isUncertain;
}
