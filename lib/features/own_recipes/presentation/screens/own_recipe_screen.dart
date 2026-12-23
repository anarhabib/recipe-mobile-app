import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/community/data/can_share_recipes.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/nutrition/presentation/widgets/own_meal_name_field.dart';
import 'package:mise/features/own_recipes/data/own_recipes.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/presentation/ask_before_losing.dart';
import 'package:mise/features/own_recipes/presentation/ask_own_photo.dart';
import 'package:mise/features/own_recipes/presentation/own_recipe_problem.dart';
import 'package:mise/features/own_recipes/presentation/say_about_recipe.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_audience.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_ending.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_form.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_photo_field.dart';

/// Where the user writes a recipe, or changes the one with [recipeId]. Its
/// numbers come from the ingredients at once.
///
/// Leaving an unfinished recipe keeps it as a draft. Leaving a finished one
/// with changes asks first. Gives true when the recipe was deleted.
/// Design: `design/screens/OwnRecipe.dc.html`, screens 2 to 4.
class OwnRecipeScreen extends ConsumerStatefulWidget {
  const new({this.recipeId, super.key});

  final String? recipeId;

  @override
  ConsumerState<OwnRecipeScreen> createState() => _OwnRecipeScreenState();
}

class _OwnRecipeScreenState extends ConsumerState<OwnRecipeScreen> {
  static const _firstKitchenId = 'az';

  /// The recipe as it is saved, or null for a new one.
  late final OwnRecipe? _saved = _recipes.byId(widget.recipeId);
  late OwnRecipe _recipe = _saved ?? _recipes.start(kitchenId: _firstKitchenId);
  late final _name = TextEditingController(text: _recipe.name);

  /// Kept here until the recipe is saved, so leaving changes nothing.
  Uint8List? _newPhoto;

  /// Problems are named only after the first try.
  var _showsProblem = false;
  var _isLeaving = false;

  OwnRecipes get _recipes => ref.read(ownRecipesProvider.notifier);

  /// Whether leaving now would lose something.
  bool get _hasChanges {
    final saved = _saved;
    if (_newPhoto != null) return true;

    return saved == null ? !_recipe.isEmpty : _recipe != saved;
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

  String? get _problem => OwnRecipeProblem.textOf(
    AppLocalizations.of(context),
    _recipe,
    hasNewPhoto: _newPhoto != null,
  );

  void _change(OwnRecipe Function(OwnRecipe recipe) change) {
    setState(() => _recipe = change(_recipe));
  }

  void _pop({bool isDeleted = false}) {
    if (context.canPop()) return context.pop(isDeleted);

    context.goNamed(AppRoute.profile.name);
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

    if (!_recipe.isComplete) sayRecipeIsDraft(context);
    _pop();
  }

  Future<void> _save() async {
    if (_problem != null) return setState(() => _showsProblem = true);

    await _keep();
  }

  Future<void> _leave() async {
    if (!_hasChanges) return _pop();
    if (!(_saved?.isComplete ?? false)) return await _keep();

    if (await askToLeaveRecipe(context) && mounted) _pop();
  }

  Future<void> _delete() async {
    if (!await askToDeleteRecipe(context) || !mounted) return;

    _recipes.delete(_recipe.id);
    _pop(isDeleted: true);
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
          RiseIn(
            child: TwoLineTitle(
              light: isNew ? texts.ownRecipeNewLight : texts.ownRecipeEditLight,
              bold: isNew ? texts.ownRecipeNewBold : texts.ownRecipeEditBold,
            ),
          ),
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
          // One that is shared can always be taken back.
          if (_recipe.isShared || ref.watch(canShareRecipesProvider))
            RiseIn(
              order: 8,
              child: OwnRecipeAudience(
                audience: _recipe.audience,
                onChanged: (audience) =>
                    _change((recipe) => recipe.copyWith(audience: audience)),
              ),
            ),
          RiseIn(
            order: 8,
            child: OwnRecipeEnding(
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
