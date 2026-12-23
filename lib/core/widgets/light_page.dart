import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/layout/app_layout.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/status_bar.dart';
import 'package:mise/core/widgets/bottom_fade.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/core/widgets/glass_back_button.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/core/widgets/page_scroll.dart';
import 'package:mise/core/widgets/rise_in.dart';

/// A scrolling page on the shared gradient, for screens above the tabs. They
/// don't get the tabs' background, so they bring their own.
///
/// With [onBack], a Back button stays at the top left while the page
/// scrolls below it, so a long list never takes it away.
class LightPage extends StatelessWidget {
  const new({
    required this.children,
    this.lowChildren = const [],
    this.onBack,
    this.trailing,
    this.footer,
    this.side = AppSpacing.screenSide,
    this.maxWidth = AppLayout.contentMax,
    super.key,
  });

  final List<Widget> children;

  /// Content that sits at the bottom of the screen, within reach of a thumb.
  /// When there isn't room, it follows [children] and the page scrolls.
  final List<Widget> lowChildren;

  /// Null for a page that has another way out, such as Search.
  final VoidCallback? onBack;

  /// A round button that stays at the top right, across from Back.
  final Widget? trailing;

  /// Buttons that stay at the bottom while the page scrolls above them.
  final Widget? footer;

  /// The padding on the left and right.
  final double side;

  /// On a wide screen the content stays in the middle, at most this wide.
  /// Pages with a grid of cards use the whole width.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final onBack = this.onBack;
    final trailing = this.trailing;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarFor(context),
      child: Scaffold(
        // Fills the screen also when there is little to show.
        body: SizedBox.expand(
          child: MeshBackground(
            child: SafeArea(
              bottom: false,
              child: ContentWidth(
                maxWidth: maxWidth,
                child: Stack(
                  children: [
                    Positioned.fill(child: _body(context)),
                    if (onBack != null)
                      Positioned(
                        left: side,
                        top: AppSpacing.screenTop,
                        child: RiseIn(child: GlassBackButton(onTap: onBack)),
                      ),
                    if (trailing != null)
                      Positioned(
                        right: side,
                        top: AppSpacing.screenTop,
                        child: RiseIn(child: trailing),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The content, with the footer under it.
  Widget _body(BuildContext context) {
    final footer = this.footer;
    if (footer == null) return _content(context);

    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap8;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Expanded(child: BottomFade(child: _content(context))),
        Padding(padding: .fromLTRB(side, 0, side, bottom), child: footer),
      ],
    );
  }

  Widget _content(BuildContext context) {
    // Above a footer, the footer keeps clear of the phone's bottom edge.
    final bottom =
        (footer == null ? MediaQuery.paddingOf(context).bottom : 0) +
        AppSpacing.gap22;
    // The page starts below the Back button.
    final top = onBack == null
        ? AppSpacing.screenTop
        : AppSpacing.screenTop + AppSpacing.tapTarget + AppSpacing.gap10;

    return PageScroll(
      padding: .fromLTRB(side, top, side, bottom),
      lowChildren: lowChildren,
      children: children,
    );
  }
}
