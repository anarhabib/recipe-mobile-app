import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';

/// The kitchen of an own recipe that fits none of the app's kitchens. The
/// server doesn't have it, because none of its recipes need it. It stands
/// where a kitchen's name does, so it says whose recipe it is.
abstract final class OtherKitchen {
  static const _name = LocalizedText(
    az: 'Öz reseptim',
    ru: 'Мой рецепт',
    en: 'My recipe',
  );

  static const kitchen = Kitchen(id: 'other', name: _name, shortName: _name);
}
