import 'package:material_ui/material_ui.dart';

/// Immutable snapshot of the user's app-level settings.
@immutable
class AppSettings {
  const AppSettings({
    this.onboardingCompleted = false,
    this.locale,
    this.themeMode = ThemeMode.light,
    this.textScale = 1.0,
    this.notificationsEnabled = false,
  });

  /// Whether the onboarding flow has been finished.
  final bool onboardingCompleted;

  /// `null` follows the device language.
  final Locale? locale;

  final ThemeMode themeMode;

  /// User multiplier applied on top of the system text scale.
  final double textScale;

  final bool notificationsEnabled;

  bool get isArabic => locale?.languageCode == 'ar';

  AppSettings copyWith({
    bool? onboardingCompleted,
    Locale? locale,
    bool clearLocale = false,
    ThemeMode? themeMode,
    double? textScale,
    bool? notificationsEnabled,
  }) {
    return AppSettings(
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      locale: clearLocale ? null : (locale ?? this.locale),
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AppSettings &&
        other.onboardingCompleted == onboardingCompleted &&
        other.locale == locale &&
        other.themeMode == themeMode &&
        other.textScale == textScale &&
        other.notificationsEnabled == notificationsEnabled;
  }

  @override
  int get hashCode => Object.hash(
        onboardingCompleted,
        locale,
        themeMode,
        textScale,
        notificationsEnabled,
      );
}
