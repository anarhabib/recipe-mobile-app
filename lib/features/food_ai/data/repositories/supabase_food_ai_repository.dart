import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/utils/jpeg_metadata.dart';
import 'package:nush/features/food_ai/data/food_answers.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:nush/features/food_ai/domain/repositories/food_ai_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Asks the AI through our Edge Function, which has the key and the limits.
class SupabaseFoodAiRepository implements FoodAiRepository {
  const new(this._functions);

  static final _log = Logger('SupabaseFoodAiRepository');

  static const _function = 'food-ai';

  /// The server asks two models, one after the other, 25 seconds each.
  static const _timeout = Duration(seconds: 60);

  final FunctionsClient _functions;

  @override
  Future<Result<PlateGuess>> plate(
    Uint8List photo, {
    required String languageCode,
  }) {
    return _askWithPhoto(
      'plate_photo',
      photo,
      FoodAnswers.plate,
      languageCode: languageCode,
    );
  }

  @override
  Future<Result<PlateGuess>> fixPlate(
    Uint8List photo, {
    required String note,
    required List<GuessedLine> lines,
    required String languageCode,
  }) async {
    final clean = JpegMetadata.strip(photo);
    if (clean == null) {
      return const Err(DataFailure('The photo is not a JPEG'));
    }

    final body = {
      'photo': base64Encode(clean),
      'note': note,
      'lines': [
        for (final line in lines)
          {'ingredient_id': line.ingredientId, 'grams': line.grams},
      ],
    };

    return await _ask(
      'plate_photo',
      body,
      FoodAnswers.plate,
      languageCode: languageCode,
    );
  }

  @override
  Future<Result<FridgeScan>> fridge(Uint8List photo) {
    return _askWithPhoto('fridge_photo', photo, FoodAnswers.fridge);
  }

  /// The place and time that a camera writes into a photo stay on the phone.
  Future<Result<T>> _askWithPhoto<T extends Object>(
    String kind,
    Uint8List photo,
    T? Function(Object? json) read, {
    String? languageCode,
  }) async {
    final clean = JpegMetadata.strip(photo);
    if (clean == null) {
      return const Err(DataFailure('The photo is not a JPEG'));
    }

    return await _ask(kind, clean, read, languageCode: languageCode);
  }

  Future<Result<T>> _ask<T extends Object>(
    String kind,
    Object body,
    T? Function(Object? json) read, {
    String? languageCode,
  }) async {
    final FunctionResponse response;
    try {
      response = await _functions
          .invoke(
            _function,
            body: body,
            queryParameters: {'kind': kind, 'language': ?languageCode},
          )
          .timeout(_timeout);
    } on FunctionsFetchException catch (error) {
      return Err(NetworkFailure(error));
    } on TimeoutException catch (error) {
      return Err(NetworkFailure(error));
    } on FunctionException catch (error) {
      _log.warning('The AI gave no answer', error);

      return Err(FoodAiFailure(_problemIn(error.details), error));
    }

    final answer = read(response.data);
    if (answer == null) {
      return const Err(FoodAiFailure(FoodAiProblem.busy, 'Unknown answer'));
    }

    return Ok(answer);
  }

  static FoodAiProblem _problemIn(Object? details) {
    return FoodAiProblem.fromCode(
      details is Map<Object?, Object?> ? details['error'] : null,
    );
  }
}
