/// Central route table. Paths are used both for navigation and deep links.
abstract final class Routes {
  // Root flows
  static const String onboarding = '/onboarding';
  static const String profile = '/profile';
  static const String planned = '/planned/:feature';

  // Shell tabs
  static const String home = '/home';
  static const String quran = '/quran';
  static const String library = '/library';
  static const String discover = '/discover';
  static const String more = '/more';

  // Settings subtree
  static const String settings = '/settings';
  static const String appearance = '/settings/appearance';
  static const String language = '/settings/language';
  static const String notifications = '/settings/notifications';
  static const String accessibility = '/settings/accessibility';
  static const String downloads = '/settings/downloads';
  static const String privacy = '/settings/privacy';
  static const String about = '/settings/about';
  static const String sources = '/settings/sources';

  /// Builds the honest "planned for a later phase" location for a feature id.
  static String plannedFor(String featureId) => '/planned/$featureId';
}
