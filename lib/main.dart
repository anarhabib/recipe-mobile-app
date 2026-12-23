import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/app.dart';
import 'package:nush/bootstrap.dart';
import 'package:nush/core/flags/app_version.dart';
import 'package:nush/core/photos/own_photo_files.dart';
import 'package:nush/core/storage/local_store_provider.dart';

Future<void> main() async {
  final (:store, :version, :photos) = await bootstrap();

  runApp(
    ProviderScope(
      // Riverpod would try again by itself and show "loading" for many seconds.
      // Screens say at once what is wrong, and offer to try again.
      retry: (_, _) => null,
      overrides: [
        localStoreProvider.overrideWithValue(store),
        ownPhotoFilesProvider.overrideWithValue(photos),
        appVersionProvider.overrideWithValue(version),
      ],
      child: const App(),
    ),
  );
}
