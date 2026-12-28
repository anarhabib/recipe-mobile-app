import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_request_sheet.dart';
import 'package:nush/features/today/data/dish_request_repository_provider.dart';

/// "I want this dish": the user names it, and we add it after checking it.
class WantDishButton extends ConsumerWidget {
  const new({super.key});

  Future<void> _ask(BuildContext context, WidgetRef ref) async {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.read(appLocaleProvider).languageCode;
    final requests = ref.read(dishRequestRepositoryProvider);

    final isSent = await showLightSheet<bool>(
      context,
      IngredientRequestSheet(
        name: '',
        title: texts.dishRequestTitle,
        label: texts.dishRequestName,
        onSend: (name) async {
          final result = await requests.send(name, languageCode: languageCode);

          return result is Ok<void>;
        },
      ),
    );
    if (isSent != true || !context.mounted) return;

    AppToast.show(
      context,
      title: texts.dishRequestSentTitle,
      message: texts.dishRequestSentText,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WideButton(
      label: AppLocalizations.of(context).todayWant,
      onTap: () => _ask(context, ref),
    );
  }
}
