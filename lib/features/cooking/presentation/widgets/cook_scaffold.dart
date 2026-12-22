import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The dark page of How to make.
class CookScaffold extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the dark screen.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.inverseSurface,
        body: child,
      ),
    );
  }
}
