import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/app.dart';
import 'package:mise/bootstrap.dart';

Future<void> main() async {
  await bootstrap();

  runApp(const ProviderScope(child: App()));
}
