import 'package:flutter/widgets.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/features/cooking/domain/cooking_session.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_header.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:mise/features/cooking/presentation/widgets/cook_photo.dart';

/// How to make in one column: the photo behind, then the progress bar, the
/// top bar and the body.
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

    return Stack(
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
          child: ContentWidth(
            child: Column(
              children: [
                CookHeader(session: session, topBar: topBar),
                Expanded(child: body),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
