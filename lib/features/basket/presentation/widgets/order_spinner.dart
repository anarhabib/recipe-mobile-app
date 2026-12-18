import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// Three quarters of a ring, turning. Only shown with animations on.
class OrderSpinner extends StatefulWidget {
  const new({required this.color, super.key});

  final Color color;

  @override
  State<OrderSpinner> createState() => _OrderSpinnerState();
}

class _OrderSpinnerState extends State<OrderSpinner>
    with SingleTickerProviderStateMixin {
  static const _arc = 0.75;

  late final AnimationController _turn;

  @override
  void initState() {
    super.initState();
    _turn = AnimationController(
      vsync: this,
      duration: AppDurations.orderSpinLoop,
    )..repeat();
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _turn,
      child: SizedBox.square(
        dimension: BasketLayout.spinner,
        child: CircularProgressIndicator(
          value: _arc,
          color: widget.color,
          strokeWidth: BasketLayout.spinnerStroke,
          strokeCap: .round,
        ),
      ),
    );
  }
}
