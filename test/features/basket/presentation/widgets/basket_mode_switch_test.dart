import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_theme.dart';
import 'package:nush/features/basket/presentation/widgets/basket_mode_switch.dart';

void main() {
  testWidgets('the "To buy" side shows how many things to buy', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('az'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: BasketModeSwitch(
            toBuyCount: 6,
            showsHome: false,
            onChanged: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Alınacaqlar · 6'), findsWidgets);
  });
}
