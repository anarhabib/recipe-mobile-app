import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/planner/domain/entities/menu_choices.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'menu_choices_store.g.dart';

/// The user's choices for the week menu, saved on the phone for the next
/// one.
@Riverpod(keepAlive: true)
class MenuChoicesStore extends _$MenuChoicesStore {
  static const _diet = 'diet';
  static const _cooksAhead = 'cooks_ahead';
  static const _usesPantry = 'uses_pantry';
  static const _avoidsRepeats = 'avoids_repeats';

  @override
  MenuChoices build() {
    final saved = ref.watch(localStoreProvider).read(StoreKey.menuChoices);
    if (saved == null) return const MenuChoices();

    try {
      return _decode(jsonDecode(saved));
    } on FormatException catch (error) {
      Logger('MenuChoicesStore').warning('Could not read them', error);

      return const MenuChoices();
    }
  }

  void pickDiet(Diet? diet) => _save(state.copyWith(diet: diet));

  void toggleCooksAhead() {
    _save(state.copyWith(cooksAhead: !state.cooksAhead));
  }

  void toggleAvoidsRepeats() {
    _save(state.copyWith(avoidsRepeats: !state.avoidsRepeats));
  }

  void setUsesPantry({required bool isOn}) {
    _save(state.copyWith(usesPantry: isOn));
  }

  void _save(MenuChoices choices) {
    state = choices;
    final json = {
      _diet: choices.diet?.code,
      _cooksAhead: choices.cooksAhead,
      _usesPantry: choices.usesPantry,
      _avoidsRepeats: choices.avoidsRepeats,
    };

    unawaited(
      ref
          .read(localStoreProvider)
          .write(StoreKey.menuChoices, jsonEncode(json)),
    );
  }

  static MenuChoices _decode(Object? json) {
    if (json is! Map<String, Object?>) return const MenuChoices();

    final diet = json[_diet];

    return MenuChoices(
      diet: diet is String ? Diet.fromCode(diet) : null,
      cooksAhead: json[_cooksAhead] != false,
      usesPantry: json[_usesPantry] == true,
      avoidsRepeats: json[_avoidsRepeats] == true,
    );
  }
}
