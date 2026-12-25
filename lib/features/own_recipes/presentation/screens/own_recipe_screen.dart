import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_name_field.dart';
import 'package:nush/features/own_recipes/data/food_check.dart';
import 'package:nush/features/own_recipes/data/own_recipes.dart';
import 'package:nush/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:nush/features/own_recipes/presentation/ask_before_losing.dart';
import 'package:nush/features/own_recipes/presentation/ask_own_photo.dart';
import 'package:nush/features/own_recipes/presentation/open_own_recipe.dart';
import 'package:nush/features/own_recipes/presentation/own_recipe_problem.dart';
import 'package:nush/features/own_recipes/presentation/say_about_recipe.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_ending.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_form.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_photo_field.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_title.dart';
import 'package:nush/features/recipes/domain/entities/other_kitchen.dart';

/// Where the user writes a recipe, changes the one with [recipeId], or makes
/// a [remix]. Its numbers come from the ingredients at once.
///
/// Leaving an unfinished recipe keeps it as a draft. Leaving a finished one
/// with changes asks first. Gives true when the recipe was deleted.
/// Design: `design/screens/OwnRecipe.dc.html`, screens 2 to 4.
class OwnRecipeScreen extends ConsumerStatefulWidget {
  const new({this.recipeId, this.remix, super.key});

  final String? recipeId;

  /// Somebody else's recipe as the user's own, which isn't saved yet.
  final OwnRecipe? remix;

  @override
  ConsumerState<OwnRecipeScreen> createState() => _OwnRecipeScreenState();
}

class _OwnRecipeScreenState extends ConsumerState<OwnRecipeScreen> {
  /// The recipe as it is saved, or null for a new one.
  late final OwnRecipe? _saved = _recipes.byId(widget.recipeId);

  /// What the form was filled with, or null when it began empty.
  late final OwnRecipe? _first = _saved ?? widget.remix;
  late OwnRecipe _recipe =
      _first ?? _recipes.start(kitchenId: OtherKitchen.kitchen.id);
  late final _name = TextEditingController(text: _recipe.name);

  /// Kept here until the recipe is saved, so leaving changes nothing.
  Uint8List? _newPhoto;

  /// Problems are named only after the first try.
  var _showsProblem = false;
  var _isLeaving = false;

  /// The photo that the phone saw no food in.
  Object? _noFoodIn;

  OwnRecipes get _recipes => ref.read(ownRecipesProvider.notifier);

  /// Whether leaving now would lose something.
  bool get _hasChanges {
    final first = _first;
    if (_newPhoto != null) return true;

    return first == null ? !_recipe.isEmpty : _recipe != first;
  }

  @override
  void initState() {
    super.initState();
    _name.addListener(
      () => _change((recipe) => recipe.copyWith(name: _name.text)),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Object? get _photo => _newPhoto ?? _recipe.photo;

  String? get _problem => OwnRecipeProblem.textOf(
    AppLocalizations.of(context),
    _recipe,
    hasNewPhoto: _newPhoto != null,
    hasFood: _photo == null || _photo != _noFoodIn,
  );

  void _change(OwnRecipe Function(OwnRecipe recipe) change) {
    setState(() => _recipe = change(_recipe));
  }

  Future<void> _askPhoto() async {
    final photo = await askOwnPhoto(context, ref);
    if (photo != null && mounted) setState(() => _newPhoto = photo);
  }

  /// Saves the recipe and leaves. It stays open when the phone couldn't.
  Future<void> _keep() async {
    if (_isLeaving) return;

    _isLeaving = true;
    try {
      await _recipes.save(
        _recipe.copyWith(name: _recipe.name.trim()),
        newPhoto: _newPhoto,
      );
    } on FileSystemException {
      _isLeaving = false;
      if (!mounted) return;

      return sayRecipeNotSaved(context);
    }
    if (!mounted) return;

    final isNewRemix = _saved == null && _recipe.remixOf != null;
    sayRecipeIsKept(context, _recipe, isNewRemix: isNewRemix);
    closeOwnRecipe(context);
  }

  Future<void> _save() async {
    final check = ref.read(foodCheckProvider);
    if (_problem == null && !await check.passes(_recipe, _saved, _newPhoto)) {
      _noFoodIn = _photo;
    }
    if (!mounted) return;
    if (_problem != null) return setState(() => _showsProblem = true);

    await _keep();
  }

  Future<void> _leave() async {
    if (!_hasChanges) return closeOwnRecipe(context);
    if (!(_first?.isComplete ?? false)) return await _keep();

    if (await askToLeaveRecipe(context) && mounted) closeOwnRecipe(context);
  }

  Future<void> _delete() async {
    if (!await askToDeleteRecipe(context) || !mounted) return;

    _recipes.delete(_recipe.id);
    closeOwnRecipe(context, isDeleted: true);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final isNew = _saved == null;

    return PopScope(
      canPop: !_hasChanges,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_leave());
      },
      child: LightPage(
        onBack: () => unawaited(_leave()),
        children: [
          OwnRecipeTitle(isNew: isNew, remixOf: _recipe.remixOf),
          RiseIn(
            order: 1,
            child: OwnRecipePhotoField(
              newPhoto: _newPhoto,
              file: _recipe.photo,
              onTap: _askPhoto,
            ),
          ),
          RiseIn(
            order: 2,
            child: OwnMealNameField(
              controller: _name,
              label: texts.ownRecipeName,
              hint: texts.ownRecipeNameHint,
            ),
          ),
          OwnRecipeForm(recipe: _recipe, onChanged: _change),
          RiseIn(
            order: 8,
            child: OwnRecipeEnding(
              recipe: _recipe,
              onAudience: (audience) =>
                  _change((recipe) => recipe.copyWith(audience: audience)),
              problem: _showsProblem ? _problem : null,
              onSave: () => unawaited(_save()),
              onDelete: isNew ? null : () => unawaited(_delete()),
            ),
          ),
        ],
      ),
    );
  }
}
