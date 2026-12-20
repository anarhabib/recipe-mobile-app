import 'package:flutter/widgets.dart';

/// Tells the content below whether it may come in yet. While the opening
/// covers the screen the gate is closed: the screen is built and loads, but
/// every `RiseIn` waits. Without a gate nothing waits.
class EntranceGate extends InheritedWidget {
  const new({
    required this.isOpen,
    required this.isLogoLanded,
    required super.child,
    super.key,
  });

  final bool isOpen;

  /// False while the opening's logo is still on its way. The badge on the
  /// screen stays hidden until then, or there would be two logos.
  final bool isLogoLanded;

  static bool isOpenOf(BuildContext context) {
    final gate = context.dependOnInheritedWidgetOfExactType<EntranceGate>();

    return gate?.isOpen ?? true;
  }

  static bool isLogoLandedOf(BuildContext context) {
    final gate = context.dependOnInheritedWidgetOfExactType<EntranceGate>();

    return gate?.isLogoLanded ?? true;
  }

  @override
  bool updateShouldNotify(EntranceGate oldWidget) =>
      isOpen != oldWidget.isOpen || isLogoLanded != oldWidget.isLogoLanded;
}
