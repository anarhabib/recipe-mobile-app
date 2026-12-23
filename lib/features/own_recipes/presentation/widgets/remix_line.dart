import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/community/presentation/open_author.dart';
import 'package:mise/features/own_recipes/data/remix_source_of.dart';
import 'package:mise/features/own_recipes/domain/entities/remix_source.dart';
import 'package:mise/features/own_recipes/presentation/widgets/remix_credit.dart';

/// On Recipe detail, whose recipe the remix with [recipeId] was made from. A
/// tap opens the author, or the app's recipe. Nothing for other recipes.
class RemixLine extends ConsumerWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  /// Null when there is nothing to open.
  static VoidCallback? _opener(BuildContext context, RemixSource source) {
    final handle = source.handle;
    if (handle != null) return () => unawaited(openAuthor(context, handle));
    if (!source.isOurs) return null;

    return () => unawaited(
      context.pushNamed(
        AppRoute.recipe.name,
        pathParameters: {'id': source.recipeId},
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final source = ref.watch(remixSourceOfProvider(recipeId));
    if (source == null) return const SizedBox.shrink();

    final onTap = _opener(context, source);
    final line = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
      child: RemixCredit(source: source, canOpen: onTap != null),
    );
    if (onTap == null) return line;

    return Pressable(
      semanticLabel: RemixCredit.textOf(AppLocalizations.of(context), source),
      onTap: onTap,
      child: ExcludeSemantics(child: line),
    );
  }
}
