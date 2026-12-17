import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs before every test file.
///
/// Tests normally draw every letter as a square box, much wider than real
/// letters. Loading our real fonts makes "does it fit?" tests measure the
/// text people will see.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await _loadFont('Onest', 'assets/fonts/Onest.ttf');
  await _loadFont('Inter', 'assets/fonts/Inter.ttf');
  await testMain();
}

Future<void> _loadFont(String family, String asset) async {
  final loader = FontLoader(family)..addFont(rootBundle.load(asset));
  await loader.load();
}
