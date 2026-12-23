import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/own_recipes/domain/entities/remix_source.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_layout.dart';

/// "Remix: @leyla" with an icon.
class RemixCredit extends StatelessWidget {
  const new({required this.source, this.canOpen = false, super.key});

  final RemixSource source;

  /// Whether an arrow says that a tap opens something.
  final bool canOpen;

  static String textOf(AppLocalizations texts, RemixSource source) {
    final handle = source.handle;
    if (handle != null) return texts.remixOfPerson(handle);

    return source.isOurs ? texts.remixOfNush : texts.remixOfOther;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap6,
      children: [
        const Icon(Icons.shuffle_rounded, size: OwnRecipeLayout.pillIcon),
        Flexible(
          child: Text(
            textOf(AppLocalizations.of(context), source),
            maxLines: 1,
            overflow: .ellipsis,
            style: AppTypography.captionStrong,
          ),
        ),
        if (canOpen) const Icon(Icons.chevron_right_rounded),
      ],
    );
  }
}
