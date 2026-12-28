import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/status_bar.dart';
import 'package:nush/core/widgets/bottom_fade.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/glass_back_button.dart';
import 'package:nush/core/widgets/mesh_background.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/nutrition/presentation/widgets/photo_meal_layout.dart';

/// The photo across the top, the numbers on a sheet over it, and the main
/// button that stays at the bottom. Back stays while the page scrolls.
class PhotoMealPage extends StatelessWidget {
  const new({
    required this.photo,
    required this.onBack,
    required this.footer,
    required this.children,
    super.key,
  });

  final Uint8List photo;
  final VoidCallback onBack;
  final Widget footer;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarFor(context),
      child: Scaffold(
        body: MeshBackground(
          child: ContentWidth(
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    Expanded(
                      child: BottomFade(
                        child: _Scroll(photo: photo, children: children),
                      ),
                    ),
                    Padding(
                      padding: .fromLTRB(
                        AppSpacing.screenSide,
                        0,
                        AppSpacing.screenSide,
                        padding.bottom + AppSpacing.gap8,
                      ),
                      child: footer,
                    ),
                  ],
                ),
                Positioned(
                  left: AppSpacing.screenSide,
                  top: padding.top + AppSpacing.screenTop,
                  child: RiseIn(child: GlassBackButton(onTap: onBack)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The photo and the sheet that lies over its lower edge.
class _Scroll extends StatelessWidget {
  const new({required this.photo, required this.children});

  final Uint8List photo;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    const top = PhotoMealLayout.photoHeight - PhotoMealLayout.overlap;

    return SingleChildScrollView(
      child: Stack(
        children: [
          Image.memory(
            photo,
            height: PhotoMealLayout.photoHeight,
            width: double.infinity,
            fit: .cover,
            gaplessPlayback: true,
            excludeFromSemantics: true,
          ),
          Padding(
            padding: const .only(top: top),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: AppRadii.sheet,
              ),
              child: Padding(
                padding: const .all(AppSpacing.screenSide),
                child: Column(
                  crossAxisAlignment: .stretch,
                  spacing: AppSpacing.gap14,
                  children: children,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
