import 'package:flutter/animation.dart';

/// Motion tokens. RAA motion is subtle and quick; nothing bounces for
/// decoration. Respect `MediaQuery.disableAnimations` in widgets.
abstract final class RaaMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration base = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutQuint;
  static const Curve inOut = Curves.easeInOutCubic;

  /// Stagger between items in an entrance animation.
  static const Duration stagger = Duration(milliseconds: 40);
}
