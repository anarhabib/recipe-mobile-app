import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/motion/reduced_motion.dart';

void main() {
  Future<BuildContext> pumpWithSetting(
    WidgetTester tester, {
    required bool disableAnimations,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimations),
        child: const SizedBox(),
      ),
    );

    return tester.element(find.byType(SizedBox));
  }

  testWidgets('keeps the duration when animations are on', (tester) async {
    final context = await pumpWithSetting(tester, disableAnimations: false);

    expect(ReducedMotion.isOn(context), isFalse);
    expect(
      ReducedMotion.duration(context, AppDurations.press),
      AppDurations.press,
    );
  });

  testWidgets('returns zero when animations are off', (tester) async {
    final context = await pumpWithSetting(tester, disableAnimations: true);

    expect(ReducedMotion.isOn(context), isTrue);
    expect(ReducedMotion.duration(context, AppDurations.press), Duration.zero);
  });
}
