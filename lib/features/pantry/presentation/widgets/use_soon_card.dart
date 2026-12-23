import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/ink_pill_button.dart';

/// Names what should be used soon, with a way to what can be cooked.
class UseSoonCard extends StatelessWidget {
  const new({required this.names, required this.onCook, super.key});

  final List<String> names;
  final VoidCallback onCook;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return GlassSurface(
      borderRadius: AppRadii.listCardLarge,
      blurred: false,
      child: Padding(
        padding: const .all(AppSpacing.gap14),
        child: Row(
          spacing: AppSpacing.gap10,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(texts.pantryUseSoon, style: AppTypography.labelStrong),
                  Text(names.join(', '), style: AppTypography.caption),
                ],
              ),
            ),
            InkPillButton(label: texts.pantryWhatCook, onTap: onCook),
          ],
        ),
      ),
    );
  }
}
