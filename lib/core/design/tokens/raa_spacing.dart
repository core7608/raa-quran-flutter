import 'package:material_ui/material_ui.dart';

/// Spacing scale, a 4-point grid. Use these instead of magic numbers.
abstract final class RaaSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double huge = 48;
  static const double giant = 64;

  /// Horizontal page padding used by almost every screen.
  static const EdgeInsets screen = EdgeInsets.symmetric(horizontal: md);

  /// Comfortable gap between major sections.
  static const double sectionGap = xxl;
}

/// Corner radii. RAA leans on soft, generous rounding, following the
/// concentric iOS 27 scale used across the design.
abstract final class RaaRadii {
  static const double xs = 10;
  static const double sm = 14;
  static const double md = 18;
  static const double lg = 26;
  static const double xl = 32;
  static const double xxl = 36;
  static const double pill = 999;

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius sheet = BorderRadius.vertical(
    top: Radius.circular(xxl),
  );
  static const BorderRadius field = BorderRadius.all(Radius.circular(md));
  static const BorderRadius button = BorderRadius.all(Radius.circular(pill));
}

/// Dimension tokens for controls and navigation.
abstract final class RaaSizes {
  static const double iconSm = 18;
  static const double icon = 22;
  static const double iconLg = 26;
  static const double minTapTarget = 44;
  static const double buttonHeight = 52;
  static const double fieldHeight = 52;
  static const double navBarHeight = 64;
  static const double imageCardHeight = 168;
  static const double avatar = 44;
}
