import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/section_title.dart';

/// "14 people cooked it ›" over the strip. Without [onTap] there is nothing
/// to open, and no arrow.
class CookedStripTitle extends StatelessWidget {
  const new({required this.text, required this.onTap, super.key});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final onTap = this.onTap;
    final title = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
      child: Row(
        children: [
          Flexible(child: SectionTitle(text)),
          if (onTap != null) const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );

    return onTap == null ? title : Pressable(onTap: onTap, child: title);
  }
}
