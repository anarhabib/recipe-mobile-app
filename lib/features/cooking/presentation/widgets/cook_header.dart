import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_progress_bar.dart';

/// The top of How to make: the progress bar over the [topBar].
class CookHeader extends StatelessWidget {
  const new({required this.session, required this.topBar, super.key});

  /// Null while the recipe loads or when it failed.
  final CookingSession? session;
  final Widget topBar;

  @override
  Widget build(BuildContext context) {
    final session = this.session;

    return Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.screenTop,
        AppSpacing.screenSide,
        0,
      ),
      child: Column(
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          if (session != null) CookProgressBar(session: session),
          topBar,
        ],
      ),
    );
  }
}
