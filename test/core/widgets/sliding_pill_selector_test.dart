import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/sliding_pill_selector.dart';

void main() {
  const labels = ['One', 'Two', 'Three', 'Four'];

  Future<void> pumpSelector(
    WidgetTester tester, {
    required int selectedIndex,
    ValueChanged<int>? onSelected,
    bool disableAnimations = true,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: Directionality(
          textDirection: .ltr,
          child: Center(
            child: SizedBox(
              width: 400,
              child: SlidingPillSelector(
                itemCount: labels.length,
                selectedIndex: selectedIndex,
                onSelected: onSelected ?? (_) {},
                labelOf: (index) => labels[index],
                pillColor: AppColors.oliveLight,
                pillRadius: AppRadii.pill,
                itemBuilder: (context, index, isSelected) => SizedBox(
                  height: 48,
                  child: Center(child: Text(labels[index])),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  double pillLeft(WidgetTester tester) {
    return tester.getTopLeft(find.byType(AnimatedPositioned)).dx -
        tester.getTopLeft(find.byType(SlidingPillSelector)).dx;
  }

  testWidgets('the pill sits under the picked slot', (tester) async {
    await pumpSelector(tester, selectedIndex: 2);

    expect(pillLeft(tester), 200);
    expect(tester.getSize(find.byType(AnimatedPositioned)).width, 100);
  });

  testWidgets('tapping a slot reports its index', (tester) async {
    int? picked;
    await pumpSelector(
      tester,
      selectedIndex: 0,
      onSelected: (index) => picked = index,
    );

    await tester.tap(find.text('Four'));

    expect(picked, 3);
  });

  testWidgets('the pill slides to a newly picked slot', (tester) async {
    await pumpSelector(tester, selectedIndex: 0, disableAnimations: false);

    await pumpSelector(tester, selectedIndex: 3, disableAnimations: false);
    await tester.pump(const Duration(milliseconds: 100));
    final middle = pillLeft(tester);
    await tester.pumpAndSettle();

    expect(middle, greaterThan(0));
    expect(middle, lessThan(300));
    expect(pillLeft(tester), 300);
  });

  testWidgets('says which slot is picked to screen readers', (tester) async {
    await pumpSelector(tester, selectedIndex: 1);

    expect(
      tester.getSemantics(find.bySemanticsLabel('Two')),
      isSemantics(isButton: true, isSelected: true, hasTapAction: true),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('One')),
      isSemantics(isButton: true, isSelected: false, hasTapAction: true),
    );
  });
}
