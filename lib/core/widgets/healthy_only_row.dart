import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/switch_row.dart';

/// "Only healthy dishes" with its switch, on Profile and after Welcome.
class HealthyOnlyRow extends StatelessWidget {
  const new({required this.isOn, required this.onTap, super.key});

  final bool isOn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return SwitchRow(
      icon: Icons.eco_outlined,
      title: texts.healthyOnly,
      detail: texts.healthyOnlyMore,
      isOn: isOn,
      onTap: onTap,
    );
  }
}
