import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/food_ai_problem.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/food_ai/data/repositories/supabase_food_ai_repository.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/domain/entities/guessed_line.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show FunctionsClient;

void main() {
  /// The smallest JPEG the app sends, with an Exif part.
  final photo = Uint8List.fromList([
    ...[0xFF, 0xD8, 0xFF, 0xE1, 0x00, 0x03, 7],
    ...[0xFF, 0xDA, 0x00, 0x02, 5],
  ]);

  SupabaseFoodAiRepository serverThat(
    Future<Response> Function(Request request) answer,
  ) {
    return SupabaseFoodAiRepository(
      FunctionsClient(
        'https://nush.test/functions/v1',
        const {},
        httpClient: MockClient(answer),
      ),
    );
  }

  Response json(Object body, [int status = 200]) {
    return Response.bytes(
      utf8.encode(jsonEncode(body)),
      status,
      headers: {'content-type': 'application/json'},
    );
  }

  test('a plate is asked in the language, without the Exif part', () async {
    late Request sent;
    final server = serverThat((request) async {
      sent = request;

      return json({
        'recipe_id': null,
        'portion': 1,
        'name': 'Qarabaşaq',
        'lines': [
          {'ingredient_id': 'cooked-buckwheat', 'grams': 180},
        ],
      });
    });

    final result = await server.plate(photo, languageCode: 'ru');

    expect(sent.url.queryParameters, {'kind': 'plate_photo', 'language': 'ru'});
    expect(sent.bodyBytes, [0xFF, 0xD8, 0xFF, 0xDA, 0x00, 0x02, 5]);
    expect(
      (result as Ok<PlateGuess>).value,
      const PlateGuess(
        recipeId: null,
        portion: 1,
        name: 'Qarabaşaq',
        lines: [GuessedLine(ingredientId: 'cooked-buckwheat', grams: 180)],
      ),
    );
  });

  test('the ids at home are sent as JSON', () async {
    late Request sent;
    final server = serverThat((request) async {
      sent = request;

      return json({'error': 'daily_limit'}, 429);
    });

    await server.idea({'eggs'}, languageCode: 'az');

    expect(jsonDecode(sent.body), {
      'ingredient_ids': ['eggs'],
    });

    await server.idea({'eggs'}, languageCode: 'az', avoidIds: {'butter'});

    expect(jsonDecode(sent.body), {
      'ingredient_ids': ['eggs'],
      'avoid_ids': ['butter'],
    });
  });

  test("the server's codes become problems", () async {
    Future<FoodAiProblem> problemOf(Response response) async {
      final result = await serverThat((_) async => response).fridge(photo);

      return FoodAiProblem.of((result as Err<FridgeScan>).failure);
    }

    expect(
      await problemOf(json({'error': 'daily_limit'}, 429)),
      FoodAiProblem.dailyLimit,
    );
    expect(
      await problemOf(json({'error': 'not_found'}, 422)),
      FoodAiProblem.notFound,
    );
    expect(
      await problemOf(json({'error': 'needs_plus'}, 403)),
      FoodAiProblem.notAllowed,
    );
    expect(await problemOf(json({'message': 'x'}, 500)), FoodAiProblem.busy);
    expect(await problemOf(json({'other': 1})), FoodAiProblem.busy);
  });

  test('no internet is its own problem', () async {
    final server = serverThat((_) => throw ClientException('offline'));
    final result = await server.fridge(photo);

    expect((result as Err<FridgeScan>).failure, isA<NetworkFailure>());
  });

  test('a photo that is not a JPEG is never sent', () async {
    final server = serverThat((_) => fail('It was sent'));
    final result = await server.fridge(Uint8List.fromList([1, 2, 3, 4]));

    expect((result as Err<FridgeScan>).failure, isA<DataFailure>());
  });
}
