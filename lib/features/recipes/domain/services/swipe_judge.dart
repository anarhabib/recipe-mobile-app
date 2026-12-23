import 'package:nush/features/recipes/domain/entities/swipe_choice.dart';

/// Decides what a swipe means when the finger lets go of a card.
abstract final class SwipeJudge {
  /// The share of the card's width that counts as a swipe.
  static const distanceShare = 0.28;

  /// A flick faster than this, in pixels per second, counts however short
  /// it was.
  static const flickSpeed = 700.0;

  /// [distance] and [speed] are positive to the right. Null means the card
  /// goes back: the swipe was too short, or flicked back at the end.
  static SwipeChoice? judge({
    required double distance,
    required double speed,
    required double width,
  }) {
    if (speed.abs() >= flickSpeed) {
      final isFlickedBack = distance * speed < 0;

      return isFlickedBack ? null : _towards(speed);
    }
    if (distance.abs() < width * distanceShare) return null;

    return _towards(distance);
  }

  static SwipeChoice _towards(double value) {
    return value > 0 ? SwipeChoice.favorite : SwipeChoice.skip;
  }
}
