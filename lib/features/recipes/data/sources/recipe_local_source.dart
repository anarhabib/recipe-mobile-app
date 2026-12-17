import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mise/features/recipes/data/dtos/seed_dto.dart';

/// Reads the seed recipes from the app's bundled files.
class RecipeLocalSource {
  /// Tests pass their own [bundle] to feed in broken JSON.
  new({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const seedPath = 'assets/seed/recipes.json';

  final AssetBundle _bundle;

  /// Throws a [FormatException] or `CheckedFromJsonException` when the file
  /// is not the shape `assets/seed/README.md` describes.
  Future<SeedDto> loadSeed() async {
    final text = await _bundle.loadString(seedPath);
    final json = jsonDecode(text);
    if (json is! Map<String, Object?>) {
      throw const FormatException('The seed file must hold a JSON object');
    }

    return SeedDto.fromJson(json);
  }
}
