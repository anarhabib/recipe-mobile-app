import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/recipes/data/repositories/supabase_recipe_repository.dart';
import 'package:nush/features/recipes/data/sources/recipe_remote_source.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show PostgrestException;

import '../seed_fixture.dart';

/// A server that sends [answer], or throws it when it is an exception.
class _FakeServer implements RecipeRemoteSource {
  new(this.answer);

  Object answer;
  int requests = 0;
  int version = 1;
  int stepRequests = 0;

  @override
  Future<int> loadVersion() async {
    final current = answer;
    if (current is Exception) throw current;

    return version;
  }

  @override
  Future<List<Json>> loadSteps(String recipeId) async {
    stepRequests++;
    final current = answer;
    if (current is Exception) throw current;

    return [
      {...stepJson(), 'timer_seconds': version},
    ];
  }

  @override
  Future<Json> loadCatalog() async {
    requests++;
    final current = answer;
    if (current is Exception) throw current;

    return {...current as Json, 'version': version};
  }
}

const _noInternet = SocketException('No internet');

void main() {
  late _FakeServer server;
  late MemoryLocalStore store;

  setUp(() {
    server = _FakeServer(seedJson());
    store = MemoryLocalStore();
  });

  // Each call is a new start of the app.
  SupabaseRecipeRepository start() {
    return SupabaseRecipeRepository(source: server, store: store);
  }

  Future<List<String>> recipeIds(SupabaseRecipeRepository repository) async {
    return switch (await repository.recipes()) {
      Ok(:final value) => [for (final recipe in value) recipe.id],
      Err(:final failure) => fail('Expected Ok, got $failure'),
    };
  }

  Future<Failure> failureOf(SupabaseRecipeRepository repository) async {
    return switch (await repository.recipes()) {
      Ok() => fail('Expected a failure'),
      Err(:final failure) => failure,
    };
  }

  test('the server is asked once for many requests', () async {
    final repository = start();

    expect(await recipeIds(repository), ['test-wrap']);
    await repository.kitchens();
    await repository.ingredients();

    expect(server.requests, 1);
  });

  test('an unknown id gives a NotFoundFailure', () async {
    final result = await start().recipeById('nope');

    expect((result as Err).failure, isA<NotFoundFailure>());
  });

  group('the first start', () {
    test('without internet gives a NetworkFailure, then tries again', () async {
      server.answer = _noInternet;
      final repository = start();
      expect(await failureOf(repository), isA<NetworkFailure>());

      server.answer = seedJson();
      expect(await recipeIds(repository), ['test-wrap']);
    });

    test('a refusing server gives a DataFailure', () async {
      server.answer = const PostgrestException(message: 'no');

      expect(await failureOf(start()), isA<DataFailure>());
    });

    test('an unknown code gives a DataFailure and is not saved', () async {
      server.answer = seedJson(ingredient: ingredientJson(unit: 'cup'));

      expect(await failureOf(start()), isA<DataFailure>());
      expect(store.read(StoreKey.recipeCatalog), isNull);
    });
  });

  group('later starts', () {
    setUp(() async => await recipeIds(start()));

    test('show the saved recipes without internet', () async {
      server.answer = _noInternet;

      expect(await recipeIds(start()), ['test-wrap']);
    });

    test('download nothing while the version is the same', () async {
      await recipeIds(start());
      await pumpEventQueue();

      expect(server.requests, 1);
    });

    test('show new recipes one start later', () async {
      server
        ..version = 2
        ..answer = {
          ...seedJson(),
          'recipes': [
            {...recipeJson(), 'id': 'new-wrap'},
          ],
        };

      expect(await recipeIds(start()), ['test-wrap']);
      await pumpEventQueue();
      expect(await recipeIds(start()), ['new-wrap']);
    });

    test('broken new recipes never replace the saved ones', () async {
      server
        ..version = 2
        ..answer = {...seedJson(), 'recipes': 'none'};
      await recipeIds(start());
      await pumpEventQueue();

      expect(await recipeIds(start()), ['test-wrap']);
    });

    test('unreadable saved recipes are downloaded again', () async {
      await store.write(StoreKey.recipeCatalog, '{oops');

      expect(await recipeIds(start()), ['test-wrap']);
      final saved = store.read(StoreKey.recipeCatalog);
      expect(jsonDecode(saved ?? ''), isA<Json>());
    });
  });

  group('the steps of a recipe', () {
    // The fake server uses the version as the timer's seconds.
    Future<int?> timerOf(SupabaseRecipeRepository repository) async {
      return switch (await repository.recipeSteps('test-wrap')) {
        Ok(:final value) => value.single.timer?.inSeconds,
        Err(:final failure) => fail('Expected Ok, got $failure'),
      };
    }

    test('are downloaded once, and then work without internet', () async {
      expect(await timerOf(start()), 1);
      expect(await timerOf(start()), 1);
      expect(server.stepRequests, 1);

      server.answer = _noInternet;
      expect(await timerOf(start()), 1);
    });

    test('without internet and never opened give a NetworkFailure', () async {
      await recipeIds(start());
      server.answer = _noInternet;

      final result = await start().recipeSteps('test-wrap');
      expect((result as Err).failure, isA<NetworkFailure>());
    });

    test('are downloaded again after the recipes have changed', () async {
      await timerOf(start());
      server.version = 2;
      await recipeIds(start());
      await pumpEventQueue();

      final repository = start();
      expect(await timerOf(repository), 1);
      await pumpEventQueue();
      expect(await timerOf(repository), 2);
      expect(server.stepRequests, 2);
    });
  });
}
