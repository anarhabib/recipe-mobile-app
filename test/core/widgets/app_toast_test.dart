import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/layout/app_layout.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_theme.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/toast_island.dart';

Future<void> _pumpButton(WidgetTester tester, {bool still = false}) {
  return tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: child ?? const SizedBox.shrink(),
      ),
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () =>
              AppToast.show(context, title: 'Saved.', message: 'For later.'),
          child: const Text('Show'),
        ),
      ),
    ),
  );
}

void main() {
  for (final still in [false, true]) {
    testWidgets('shows, then leaves by itself (still: $still)', (tester) async {
      await _pumpButton(tester, still: still);
      await tester.tap(find.text('Show'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Saved. For later.', findRichText: true), findsOne);

      await tester.pump(const Duration(milliseconds: 2000));
      expect(find.byType(ToastIsland), findsOne);

      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
      expect(find.byType(ToastIsland), findsNothing);
    });
  }

  testWidgets('the check is dark on its white circle in dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const ToastIsland(
          animation: AlwaysStoppedAnimation(1),
          title: 'Saved.',
          message: 'For later.',
        ),
      ),
    );

    final check = tester.widget<Icon>(find.byIcon(Icons.check_rounded));
    expect(check.color, AppColors.ink);
  });

  testWidgets('stretches from a small capsule to the full width', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpButton(tester);
    await tester.tap(find.text('Show'));
    await tester.pump();
    final capsule = find.descendant(
      of: find.byType(ToastIsland),
      matching: find.byType(ClipRRect),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final start = tester.getSize(capsule);
    await tester.pump(const Duration(milliseconds: 900));
    final end = tester.getSize(capsule);

    expect(end.width, 390 - 32);
    expect(start.width, lessThan(end.width / 3));
    expect(start.height, end.height);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets('stays narrow in the middle of a wide screen', (tester) async {
    await _pumpButton(tester, still: true);
    await tester.tap(find.text('Show'));
    await tester.pump();

    final toast = tester.getRect(find.byType(ToastIsland));
    expect(toast.width, AppLayout.toastMax);
    expect(toast.center.dx, 400);

    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a new toast replaces the old one', (tester) async {
    await _pumpButton(tester);
    await tester.tap(find.text('Show'));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Show'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ToastIsland), findsOne);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(ToastIsland), findsNothing);
  });

  testWidgets('closing the app while a toast shows is fine', (tester) async {
    await _pumpButton(tester);
    await tester.tap(find.text('Show'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());

    await _pumpButton(tester);
    await tester.tap(find.text('Show'));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(find.byType(ToastIsland), findsOne);

    await tester.pumpWidget(const SizedBox());
  });
}
