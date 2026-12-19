import 'package:material_ui/material_ui.dart';

/// The approved RAA brand palette.
///
/// These six colors come from the approved visual identity. Every other
/// tone used by the app is a documented derivative of them (see
/// `DESIGN_SYSTEM.md`).
abstract final class RaaPalette {
  static const Color warmIvory = Color(0xFFF5F4EE);
  static const Color softSage = Color(0xFFDDE1D4);
  static const Color mutedSage = Color(0xFFA8B19F);
  static const Color forest = Color(0xFF344238);
  static const Color charcoal = Color(0xFF242923);
  static const Color white = Color(0xFFFFFFFF);

  /// Deep forest used for dark-mode surfaces and pressed states.
  static const Color deepForest = Color(0xFF232C26);

  /// Dark-mode background, a shade darker than [deepForest].
  static const Color night = Color(0xFF171B18);

  /// Warm neutral used for secondary text on light surfaces.
  static const Color stone = Color(0xFF6E746C);

  /// Muted earth tone used for error and warning accents so they stay
  /// inside the RAA palette instead of falling back to saturated reds.
  static const Color clay = Color(0xFF9B4D3F);
  static const Color amber = Color(0xFF9A6B2F);
  static const Color moss = Color(0xFF4C6B50);

  /// Light color scheme: warm ivory canvas with white cards.
  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: forest,
    onPrimary: white,
    primaryContainer: softSage,
    onPrimaryContainer: forest,
    secondary: mutedSage,
    onSecondary: charcoal,
    secondaryContainer: softSage,
    onSecondaryContainer: charcoal,
    tertiary: stone,
    onTertiary: white,
    tertiaryContainer: warmIvory,
    onTertiaryContainer: charcoal,
    error: clay,
    onError: white,
    errorContainer: Color(0xFFF3DCD6),
    onErrorContainer: Color(0xFF3F130C),
    surface: white,
    onSurface: charcoal,
    onSurfaceVariant: stone,
    surfaceContainerLowest: warmIvory,
    surfaceContainerLow: Color(0xFFEFEEE6),
    surfaceContainer: Color(0xFFE9E8DF),
    surfaceContainerHigh: Color(0xFFE3E2D8),
    surfaceContainerHighest: Color(0xFFDDDCD2),
    outline: Color(0xFFC9C8BE),
    outlineVariant: Color(0xFFE4E3DA),
    shadow: Color(0x1A242923),
    scrim: Color(0x66242923),
    inverseSurface: charcoal,
    onInverseSurface: warmIvory,
    inversePrimary: softSage,
    surfaceTint: forest,
  );

  /// Dark color scheme: deep forest canvas with lifted sage accents.
  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFC9D2C0),
    onPrimary: Color(0xFF1D2A22),
    primaryContainer: Color(0xFF3A463D),
    onPrimaryContainer: Color(0xFFE4E9DE),
    secondary: mutedSage,
    onSecondary: Color(0xFF1D2A22),
    secondaryContainer: Color(0xFF343F37),
    onSecondaryContainer: Color(0xFFDDE1D4),
    tertiary: Color(0xFFB9BDB4),
    onTertiary: Color(0xFF242923),
    tertiaryContainer: Color(0xFF2E352F),
    onTertiaryContainer: Color(0xFFEDECE4),
    error: Color(0xFFE8A79C),
    onError: Color(0xFF4A1610),
    errorContainer: Color(0xFF5C241B),
    onErrorContainer: Color(0xFFF3DCD6),
    surface: Color(0xFF1E231F),
    onSurface: Color(0xFFEDECE4),
    onSurfaceVariant: Color(0xFFB9BDB4),
    surfaceContainerLowest: night,
    surfaceContainerLow: Color(0xFF1B201C),
    surfaceContainer: Color(0xFF242A25),
    surfaceContainerHigh: Color(0xFF2B322C),
    surfaceContainerHighest: Color(0xFF323A34),
    outline: Color(0xFF4A514B),
    outlineVariant: Color(0xFF343B35),
    shadow: Color(0x66000000),
    scrim: Color(0x99000000),
    inverseSurface: warmIvory,
    onInverseSurface: charcoal,
    inversePrimary: forest,
    surfaceTint: mutedSage,
  );
}

/// Brand colors that are not part of the Material [ColorScheme] roles,
/// exposed through a [ThemeExtension] so widgets can reach them from any
/// [BuildContext].
@immutable
class RaaColors extends ThemeExtension<RaaColors> {
  const RaaColors({
    required this.ivory,
    required this.sage,
    required this.mutedSage,
    required this.forest,
    required this.charcoal,
    required this.success,
    required this.warning,
    required this.imageOverlay,
  });

  final Color ivory;
  final Color sage;
  final Color mutedSage;
  final Color forest;
  final Color charcoal;
  final Color success;
  final Color warning;

  /// Gradient overlay placed above photography so titles stay legible.
  final List<Color> imageOverlay;

  static const RaaColors light = RaaColors(
    ivory: RaaPalette.warmIvory,
    sage: RaaPalette.softSage,
    mutedSage: RaaPalette.mutedSage,
    forest: RaaPalette.forest,
    charcoal: RaaPalette.charcoal,
    success: RaaPalette.moss,
    warning: RaaPalette.amber,
    imageOverlay: [Color(0x00242923), Color(0xB3242923)],
  );

  static const RaaColors dark = RaaColors(
    ivory: Color(0xFFEDECE4),
    sage: Color(0xFF343F37),
    mutedSage: RaaPalette.mutedSage,
    forest: Color(0xFFC9D2C0),
    charcoal: Color(0xFFEDECE4),
    success: Color(0xFF9DBFA0),
    warning: Color(0xFFD6B078),
    imageOverlay: [Color(0x00000000), Color(0xCC0B0E0B)],
  );

  @override
  RaaColors copyWith({
    Color? ivory,
    Color? sage,
    Color? mutedSage,
    Color? forest,
    Color? charcoal,
    Color? success,
    Color? warning,
    List<Color>? imageOverlay,
  }) {
    return RaaColors(
      ivory: ivory ?? this.ivory,
      sage: sage ?? this.sage,
      mutedSage: mutedSage ?? this.mutedSage,
      forest: forest ?? this.forest,
      charcoal: charcoal ?? this.charcoal,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      imageOverlay: imageOverlay ?? this.imageOverlay,
    );
  }

  @override
  RaaColors lerp(RaaColors? other, double t) {
    if (other is! RaaColors) return this;
    return RaaColors(
      ivory: Color.lerp(ivory, other.ivory, t)!,
      sage: Color.lerp(sage, other.sage, t)!,
      mutedSage: Color.lerp(mutedSage, other.mutedSage, t)!,
      forest: Color.lerp(forest, other.forest, t)!,
      charcoal: Color.lerp(charcoal, other.charcoal, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      imageOverlay: <Color>[
        Color.lerp(imageOverlay.first, other.imageOverlay.first, t)!,
        Color.lerp(imageOverlay.last, other.imageOverlay.last, t)!,
      ],
    );
  }
}
