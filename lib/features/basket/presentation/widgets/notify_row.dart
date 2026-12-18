import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/bounce_switch.dart';

/// "Tell me when Wolt is connected" with its switch. The whole row can be
/// tapped.
class NotifyRow extends StatelessWidget {
  const new({required this.isOn, required this.onTap, super.key});

  final bool isOn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Semantics(
        toggled: isOn,
        child: GestureDetector(
          onTap: onTap,
          behavior: .opaque,
          child: Container(
            constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
            padding: const .only(
              left: AppSpacing.gap10,
              right: AppSpacing.gap6,
            ),
            child: Row(
              spacing: AppSpacing.gap12,
              children: [
                Expanded(
                  child: Text(
                    AppLocalizations.of(context).basketNotify,
                    style: AppTypography.caption,
                  ),
                ),
                BounceSwitch(isOn: isOn),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
