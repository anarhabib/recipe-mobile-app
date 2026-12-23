import 'dart:async';

import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:mise/core/photos/own_photo_files.dart';
import 'package:mise/features/own_recipes/domain/entities/own_recipe.dart';
import 'package:mise/features/own_recipes/domain/services/food_labels.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_check.g.dart';

/// Names what is in a JPEG, with how sure the phone is, from 0 to 1. Null
/// when the phone can't tell.
typedef PhotoLabeler = Future<Map<String, double>?> Function(Uint8List jpeg);

/// The phone looks at the photo itself, without internet: `PhotoLabels.kt`
/// on Android (Google's ML Kit) and `PhotoLabels.swift` on iOS (Apple's
/// Vision). A provider, so tests need no phone.
@riverpod
PhotoLabeler photoLabeler(Ref ref) => _label;

const _channel = MethodChannel('nush/photo_labels');
const _timeout = Duration(seconds: 5);
final _log = Logger('FoodCheck');

Future<Map<String, double>?> _label(Uint8List jpeg) async {
  try {
    return await _channel
        .invokeMapMethod<String, double>('label', jpeg)
        .timeout(_timeout);
  } on Exception catch (error) {
    // No Google services, or the model isn't on the phone yet.
    _log.info('The phone could not look at the photo', error);

    return null;
  }
}

/// Whether the photo of a recipe may be shown to others: a new one, or else
/// the saved one. Only a photo without any food is refused. One the phone
/// can't look at passes, and people can still report it.
class FoodCheck {
  const new(this._label, this._files);

  final PhotoLabeler _label;
  final OwnPhotoFiles _files;

  /// [before] is the recipe as it was saved. A photo that others see already
  /// isn't looked at again, and a private one never.
  Future<bool> passes(
    OwnRecipe recipe,
    OwnRecipe? before,
    Uint8List? newPhoto,
  ) async {
    final isSeen = newPhoto == null && (before?.isPublished ?? false);
    if (!recipe.isShared || isSeen) return true;

    final file = recipe.photo;
    final jpeg = newPhoto ?? (file == null ? null : await _files.read(file));

    return jpeg == null || await showsFood(jpeg);
  }

  /// Also true for a photo the phone can't look at.
  Future<bool> showsFood(Uint8List jpeg) async {
    final labels = await _label(jpeg);

    return labels == null || FoodLabels.showFood(labels);
  }
}

@riverpod
FoodCheck foodCheck(Ref ref) {
  return FoodCheck(
    ref.watch(photoLabelerProvider),
    ref.watch(ownPhotoFilesProvider),
  );
}
