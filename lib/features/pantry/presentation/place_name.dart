import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/pantry/domain/entities/pantry_item.dart';

String placeName(AppLocalizations texts, PantryPlace place) {
  return switch (place) {
    PantryPlace.fridge => texts.placeFridge,
    PantryPlace.freezer => texts.placeFreezer,
    PantryPlace.shelf => texts.placeShelf,
  };
}
