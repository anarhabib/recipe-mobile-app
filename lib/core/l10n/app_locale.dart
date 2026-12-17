import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_locale.g.dart';

/// The language the app shows. It always starts as Azerbaijani, whatever
/// language the phone uses.
///
/// Task 2.9 turns this into a notifier with a setter for the language switch.
@Riverpod(keepAlive: true)
Locale appLocale(Ref ref) => const Locale('az');
