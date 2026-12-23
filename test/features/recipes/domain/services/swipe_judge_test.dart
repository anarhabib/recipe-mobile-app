import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/recipes/domain/entities/swipe_choice.dart';
import 'package:nush/features/recipes/domain/services/swipe_judge.dart';

void main() {
  SwipeChoice? judge(double distance, {double speed = 0}) {
    return SwipeJudge.judge(distance: distance, speed: speed, width: 350);
  }

  test('a long swipe counts: right saves, left skips', () {
    expect(judge(120), SwipeChoice.favorite);
    expect(judge(-120), SwipeChoice.skip);
  });

  test('a short slow swipe goes back', () {
    expect(judge(60), isNull);
    expect(judge(-60), isNull);
    expect(judge(0), isNull);
  });

  test('a fast flick counts even when it is short', () {
    expect(judge(20, speed: 900), SwipeChoice.favorite);
    expect(judge(-20, speed: -900), SwipeChoice.skip);
  });

  test('flicking the card back cancels a long swipe', () {
    expect(judge(200, speed: -900), isNull);
    expect(judge(-200, speed: 900), isNull);
  });
}
