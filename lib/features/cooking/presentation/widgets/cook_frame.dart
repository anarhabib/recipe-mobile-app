import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_photo.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_progress_bar.dart';

/// The dark screen of How to make: the photo behind, then the progress bar,
/// the top bar and the body.
class CookFrame extends StatelessWidget {
  const new({
    required this.session,
    required this.topBar,
    required this.body,
    super.key,
  });

  /// Null while the recipe loads or when it failed.
  final CookingSession? session;
  final Widget topBar;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final session = this.session;

    final header = Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.screenTop,
        AppSpacing.screenSide,
        0,
      ),
      child: Column(
        spacing: AppSpacing.gap14,
        children: [
          if (session != null) CookProgressBar(session: session),
          topBar,
        ],
      ),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the dark screen.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.inverseSurface,
        body: Stack(
          fit: .expand,
          children: [
            if (session != null)
              FractionallySizedBox(
                alignment: .topCenter,
                heightFactor: CookLayout.photoShare,
                child: CookPhoto(image: session.recipe.image),
              ),
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(child: body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
