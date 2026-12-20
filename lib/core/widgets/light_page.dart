import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_back_button.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/core/widgets/rise_in.dart';

/// A scrolling page on the shared gradient, for screens above the tabs. They
/// don't get the tabs' background, so they bring their own.
///
/// With [onBack], a Back button stays at the top left while the page
/// scrolls below it, so a long list never takes it away.
class LightPage extends StatelessWidget {
  const new({
    required this.children,
    this.onBack,
    this.side = AppSpacing.screenSide,
    super.key,
  });

  final List<Widget> children;

  /// Null for a page that has another way out, such as Search.
  final VoidCallback? onBack;

  /// The padding on the left and right.
  final double side;

  @override
  Widget build(BuildContext context) {
    final onBack = this.onBack;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Dark status bar icons on the light background.
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        // Fills the screen also when there is little to show.
        body: SizedBox.expand(
          child: MeshBackground(
            child: SafeArea(
              bottom: false,
              child: Stack(
                children: [
                  Positioned.fill(child: _content(context)),
                  if (onBack != null)
                    Positioned(
                      left: side,
                      top: AppSpacing.screenTop,
                      child: RiseIn(child: GlassBackButton(onTap: onBack)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap22;
    // The page starts below the Back button.
    final top = onBack == null
        ? AppSpacing.screenTop
        : AppSpacing.screenTop + AppSpacing.tapTarget + AppSpacing.gap10;

    return SingleChildScrollView(
      // Scrolling puts the keyboard of a search field away.
      keyboardDismissBehavior: .onDrag,
      padding: .fromLTRB(side, top, side, bottom),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap18,
        children: children,
      ),
    );
  }
}
