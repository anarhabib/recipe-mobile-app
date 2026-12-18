import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:logging/logging.dart';

final _log = Logger('bootstrap');

/// Prepares everything the app needs before the first frame.
///
/// Later tasks add Hive (Phase 3) and Supabase (Phase 4) here.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  _setUpLogging();
  _catchErrors();
  registerFontLicenses();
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
