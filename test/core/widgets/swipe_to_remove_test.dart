import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/storage/local_store_provider.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/core/widgets/swipe_to_remove.dart';

import '../../app/swipe_away.dart';

/// Three rows, 300 px wide. Tapped and removed ones are written down.
class _Rows extends StatefulWidget {
  const new({required this.tapped, required this.removed});

  final List<String> tapped;
  final List<String> removed;

  @override
  State<_Rows> createState() => _RowsState();
}

class _RowsState extends State<_Rows> {
  final _names = ['a', 'b', 'c'];

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .topCenter,
      child: SizedBox(
        width: 300,
        child: Column(
          children: [
            for (final (index, name) in _names.indexed)
              SwipeToRemove(
                key: ValueKey(name),
                semanticLabel: 'Remove $name',
                showsHint: index == 0,
                onRemove: () {
                  widget.removed.add(name);
                  if (mounted) setState(() => _names.remove(name));
                },
                child: GestureDetector(
                  onTap: () => widget.tapped.add(name),
                  child: SizedBox(
                    key: ValueKey('row $name'),
                    height: 60,
                    width: 300,
                    child: ColoredBox(color: Colors.white, child: Text(name)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

void main() {
  late MemoryLocalStore phone;
  late List<String> tapped;
  late List<String> removed;

  setUp(() {
    phone = MemoryLocalStore();
    tapped = [];
    removed = [];
  });

  Future<void> open(WidgetTester tester, {bool isVisible = true}) {
    return tester.pumpWidget(
      ProviderScope(
        overrides: [localStoreProvider.overrideWithValue(phone)],
        child: MaterialApp(
          home: Material(
            child: TickerMode(
              enabled: isVisible,
              child: _Rows(tapped: tapped, removed: removed),
            ),
          ),
        ),
      ),
    );
  }

  Finder row(String name) => find.byKey(ValueKey('row $name'));
  double leftOf(WidgetTester tester, String name) =>
      tester.getTopLeft(row(name)).dx;

  testWidgets('a short swipe shows the bin, and a tap on it removes', (
    tester,
  ) async {
    await open(tester);
    final start = leftOf(tester, 'b');
    await tester.drag(row('b'), const Offset(-70, 0));
    await tester.pumpAndSettle();
    expect(leftOf(tester, 'b'), start - 60);
    expect(removed, isEmpty);

    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pumpAndSettle();

    expect(removed, ['b']);
    expect(row('b'), findsNothing);
    expect(tester.getTopLeft(row('c')).dy, 60);
    expect(phone.read(StoreKey.removeLearned), '1');
  });

  testWidgets('a tap anywhere else closes an open row', (tester) async {
    await open(tester);
    final start = leftOf(tester, 'b');

    for (final name in ['b', 'c']) {
      await tester.drag(row('b'), const Offset(-70, 0));
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(row(name)) + const Offset(80, 30));
      await tester.pumpAndSettle();
      expect(leftOf(tester, 'b'), start);
    }

    // The open row itself only closes. The other one works as usual.
    expect(tapped, ['c']);
    expect(removed, isEmpty);
  });

  testWidgets('a long swipe removes at once, a tiny one does nothing', (
    tester,
  ) async {
    await open(tester);
    await tester.drag(row('a'), const Offset(-28, 0));
    await tester.pumpAndSettle();
    await tester.drag(row('b'), const Offset(200, 0));
    await tester.pumpAndSettle();
    expect(leftOf(tester, 'a'), leftOf(tester, 'c'));
    expect(leftOf(tester, 'b'), leftOf(tester, 'c'));

    await swipeAway(tester, row('a'));
    expect(removed, ['a']);
  });

  testWidgets('the rows below move up only after the row has left', (
    tester,
  ) async {
    await open(tester);
    await tester.drag(row('a'), const Offset(-240, 0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.getTopLeft(row('b')).dy, 60);

    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 60));
    final between = tester.getTopLeft(row('b')).dy;
    expect(between, greaterThan(0));
    expect(between, lessThan(60));

    await tester.pumpAndSettle();
    expect(removed, ['a']);
    expect(tester.getTopLeft(row('b')).dy, 0);
  });

  testWidgets('a row that is leaving is removed when its list goes away', (
    tester,
  ) async {
    await open(tester);
    await tester.drag(row('a'), const Offset(-240, 0));
    await tester.pump();
    // Only the row's name is written down: the list is gone.
    await tester.pumpWidget(const SizedBox());

    expect(removed, ['a']);
  });

  testWidgets('the first row shows how, until the user knows', (tester) async {
    await open(tester);
    final start = leftOf(tester, 'a');
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 700));
    expect(leftOf(tester, 'a'), closeTo(start - 60, 1));
    expect(leftOf(tester, 'b'), start);

    await tester.pumpAndSettle();
    expect(leftOf(tester, 'a'), start);

    await tester.pumpWidget(const SizedBox());
    await phone.write(StoreKey.removeLearned, '3');
    await open(tester);
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 700));
    expect(leftOf(tester, 'a'), start);
  });

  testWidgets('the hint waits while the rows cannot be seen', (tester) async {
    await open(tester, isVisible: false);
    final start = leftOf(tester, 'a');
    await tester.pump(const Duration(seconds: 5));

    await open(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 700));

    expect(leftOf(tester, 'a'), closeTo(start - 60, 1));
    await tester.pumpAndSettle();
  });
}
