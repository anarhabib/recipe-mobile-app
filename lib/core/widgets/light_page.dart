import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/mesh_background.dart';

/// A scrolling page on the shared gradient, for screens above the tabs. They
/// don't get the tabs' background, so they bring their own.
class LightPage extends StatelessWidget {
  const new({
    required this.children,
    this.side = AppSpacing.screenSide,
    super.key,
  });

  final List<Widget> children;

  /// The padding on the left and right.
  final double side;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap22;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Dark status bar icons on the light background.
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        // Fills the screen also when there is little to show.
        body: SizedBox.expand(
          child: MeshBackground(
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                // Scrolling puts the keyboard of a search field away.
                keyboardDismissBehavior: .onDrag,
                padding: .fromLTRB(side, AppSpacing.screenTop, side, bottom),
                child: Column(
                  crossAxisAlignment: .stretch,
                  spacing: AppSpacing.gap18,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
