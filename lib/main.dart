import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/bootstrap.dart';
import 'package:mise/core/storage/local_store_provider.dart';

Future<void> main() async {
  final store = await bootstrap();

  runApp(
    ProviderScope(
      overrides: [localStoreProvider.overrideWithValue(store)],
      child: const App(),
    ),
  );
}
