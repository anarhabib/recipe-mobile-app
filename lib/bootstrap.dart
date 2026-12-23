import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/env/env.dart';
import 'package:nush/core/flags/app_version.dart';
import 'package:nush/core/photos/own_photo_files.dart';
import 'package:nush/core/storage/hive_local_store.dart';
import 'package:nush/core/storage/local_store.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

final _log = Logger('bootstrap');

/// Prepares everything the app needs before the first frame, and returns
/// the store with everything saved on the phone, the app's version, and the
/// user's photos.
Future<({LocalStore store, AppVersion version, OwnPhotoFiles photos})>
bootstrap() async {
  Env.check();
  WidgetsFlutterBinding.ensureInitialized();

  _setUpLogging();
  _catchErrors();
  registerFontLicenses();
  await _connect();

  return (
    store: await _openStore(),
    version: await _readVersion(),
    photos: OwnPhotoFiles(await _findPhotoFolder()),
  );
}

/// The version in `pubspec.yaml`, which the phone knows. Without it the app
/// still works, only features that ask for a version stay off.
Future<AppVersion> _readVersion() async {
  try {
    final info = await PackageInfo.fromPlatform();

    return AppVersion.tryParse(info.version) ?? AppVersion.unknown;
  } on Object catch (error, stack) {
    _log.severe('Could not read the app version', error, stack);

    return AppVersion.unknown;
  }
}

/// The folder for the photos of the user's own recipes. If the phone gives
/// none, they are forgotten when the app closes.
Future<Directory?> _findPhotoFolder() async {
  try {
    final folder = await getApplicationSupportDirectory();

    return Directory('${folder.path}/own_photos');
  } on Object catch (error, stack) {
    _log.severe('Could not find a folder for photos', error, stack);

    return null;
  }
}

/// Prepares the connection to our server. Nothing is sent yet, so it also
/// works without internet.
Future<void> _connect() async {
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );
}

/// Opens the saved data. If the phone can't open it, the app still works,
/// but forgets changes when it closes.
Future<LocalStore> _openStore() async {
  try {
    await Hive.initFlutter();

    return await HiveLocalStore.open();
  } on Object catch (error, stack) {
    _log.severe('Could not open the local storage', error, stack);

    return MemoryLocalStore();
  }
}

/// Sends every log line to the debug console, with its level and source.
void _setUpLogging() {
  Logger.root.level = kReleaseMode ? Level.WARNING : Level.ALL;
  Logger.root.onRecord.listen((record) {
    developer.log(
      record.message,
      name: record.loggerName,
      level: record.level.value,
      error: record.error,
      stackTrace: record.stackTrace,
    );
  });
}

/// Logs errors that would otherwise only print, or get lost.
void _catchErrors() {
  // Errors while building or drawing widgets.
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    _log.severe('Flutter error', details.exception, details.stack);
  };

  // Errors in async code that nothing caught, such as a failed Future.
  PlatformDispatcher.instance.onError = (error, stack) {
    _log.severe('Uncaught error', error, stack);

    return true;
  };
}

/// Adds the Onest and Inter licenses to Flutter's licenses page.
///
/// The OFL license of both fonts says it must ship with the app.
void registerFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    final onest = await rootBundle.loadString('assets/fonts/Onest-OFL.txt');
    final inter = await rootBundle.loadString('assets/fonts/Inter-OFL.txt');

    yield LicenseEntryWithLineBreaks(['Onest'], onest);
    yield LicenseEntryWithLineBreaks(['Inter'], inter);

    // The ingredient icons come from these two sets.
    for (final name in ['Lucide', 'Tabler']) {
      final license = await rootBundle.loadString(
        'assets/icons/ingredients/$name-LICENSE.txt',
      );

      yield LicenseEntryWithLineBreaks(['$name icons'], license);
    }
  });
}
