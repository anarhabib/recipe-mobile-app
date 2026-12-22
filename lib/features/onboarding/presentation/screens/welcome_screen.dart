import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';
import 'package:mise/features/onboarding/presentation/welcome_pages.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_footer.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_page.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_photos.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_top_bar.dart';

/// The first start: three pages that show what Nush does, each over a
/// full-screen dish photo (`docs/DESIGN.md` §5).
class WelcomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final _pages = PageController();
  var _openPage = 0;

  // `go`, not `push`: the back button should not return to Welcome.
  void _finish() {
    ref.read(welcomeSeenProvider.notifier).markSeen();
    // The goals are asked once, and that page leads to Discover.
    context.goNamed(
      AppRoute.body.name,
      queryParameters: {AppRoute.firstStart: 'true'},
    );
  }

  void _next() {
    if (ReducedMotion.isOn(context)) return _pages.jumpToPage(_openPage + 1);

    _pages.nextPage(
      duration: AppDurations.welcomePage,
      curve: AppCurves.smoothOut,
    );
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = welcomePages(AppLocalizations.of(context));
    final isLast = _openPage == pages.length - 1;

    // Light status bar icons over the dark photo.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.inverseSurface,
        body: Stack(
          children: [
            Positioned.fill(
              child: WelcomePhotos(pages: _pages, openPage: _openPage),
            ),
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.screenTop),
                  WelcomeTopBar(onSkip: _finish),
                  const SizedBox(height: AppSpacing.gap14),
                  Expanded(child: RiseIn(child: _pageView(pages))),
                  RiseIn(
                    order: 1,
                    child: ContentWidth(
                      child: WelcomeFooter(
                        count: pages.length,
                        openPage: _openPage,
                        onTap: isLast ? _finish : _next,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pageView(List<WelcomePageTexts> pages) {
    return PageView(
      controller: _pages,
      onPageChanged: (page) => setState(() => _openPage = page),
      children: [
        for (final page in pages) ContentWidth(child: WelcomePage(texts: page)),
      ],
    );
  }
}
