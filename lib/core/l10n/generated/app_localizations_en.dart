// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'RAA';

  @override
  String get languageNameEnglish => 'English';

  @override
  String get languageNameArabic => 'العربية';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get done => 'Done';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get skip => 'Skip';

  @override
  String get start => 'Start';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Try again';

  @override
  String get search => 'Search';

  @override
  String get edit => 'Edit';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get laterPhase => 'Available in an upcoming phase';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navLibrary => 'Library';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navMore => 'More';

  @override
  String get onboardingWelcomeTitle => 'Welcome to RAA';

  @override
  String get onboardingWelcomeBody =>
      'A calm companion for the Quran, books and everyday Islamic tools.';

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameHint => 'Your name';

  @override
  String get onboardingNameRequired => 'Please enter your name first.';

  @override
  String get onboardingGenderTitle => 'Gender (optional)';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderPreferNotToSay => 'Prefer not to say';

  @override
  String get onboardingLanguageTitle => 'Choose your language';

  @override
  String get onboardingLanguageBody => 'You can change this later in Settings.';

  @override
  String get onboardingPermissionsTitle => 'Permissions, only when needed';

  @override
  String get onboardingPermissionsBody =>
      'RAA asks for a permission only at the moment a feature needs it, with a clear explanation. Nothing is requested during setup.';

  @override
  String get onboardingReadyTitle => 'All set';

  @override
  String get onboardingReadyBody => 'Your preferences stay on this device.';

  @override
  String homeGreetingMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String homeGreetingAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String homeGreetingEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get homeContinueReading => 'Continue reading';

  @override
  String get homeContinueReadingEmptyTitle => 'Nothing open yet';

  @override
  String get homeContinueReadingEmptyBody =>
      'Start a surah or a book and your place will appear here.';

  @override
  String get homeQuickAccess => 'Quick access';

  @override
  String get homeRecentlyOpened => 'Recently opened';

  @override
  String get homeRecentlyOpenedEmpty =>
      'Your recently opened content will appear here.';

  @override
  String get quickQuran => 'Quran';

  @override
  String get quickListen => 'Listen only';

  @override
  String get quickPrayerTimes => 'Prayer times';

  @override
  String get quickQibla => 'Qibla';

  @override
  String get quickLibrary => 'Library';

  @override
  String get quickDiscover => 'Discover';

  @override
  String get quranTitle => 'Quran';

  @override
  String get quranEmptyTitle => 'The Mushaf is coming next';

  @override
  String get quranEmptyBody =>
      'Reading, listening and tafsir arrive in Phase 2.';

  @override
  String get libraryTitle => 'Library';

  @override
  String get libraryEmptyTitle => 'Your library is waiting';

  @override
  String get libraryEmptyBody =>
      'Books, categories and the reading room arrive in Phase 3.';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get discoverEmptyTitle => 'Nothing to discover yet';

  @override
  String get discoverEmptyBody =>
      'Featured content will appear here as it is added.';

  @override
  String get moreTitle => 'More';

  @override
  String get moreProfile => 'Profile';

  @override
  String get moreSettings => 'Settings';

  @override
  String get moreAbout => 'About RAA';

  @override
  String get moreSources => 'Sources & credits';

  @override
  String get morePrivacy => 'Privacy';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsAccessibility => 'Accessibility';

  @override
  String get settingsDownloads => 'Downloads & storage';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsSources => 'Sources & credits';

  @override
  String get themeModeTitle => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle => 'Interface language';

  @override
  String get notificationsEmptyTitle => 'No notifications are scheduled yet';

  @override
  String get notificationsEmptyBody =>
      'Prayer-time reminders will be offered when Prayer Times is added, and the permission is only requested then.';

  @override
  String get accessibilityTitle => 'Accessibility';

  @override
  String get accessibilityTextScale => 'Text size';

  @override
  String get accessibilityReduceMotion => 'Follow system reduce-motion setting';

  @override
  String get downloadsEmptyTitle => 'No downloads yet';

  @override
  String get downloadsEmptyBody =>
      'Downloaded Quran pages, audio and books will be managed here.';

  @override
  String get aboutTitle => 'About RAA';

  @override
  String get aboutBody =>
      'RAA is a local-first Islamic companion. Your reading data stays on your device.';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyBody =>
      'RAA stores your profile, preferences, bookmarks and reading progress locally on this device. No account is required and private reading data is not uploaded automatically.';

  @override
  String get sourcesTitle => 'Sources & credits';

  @override
  String get sourcesBody =>
      'Religious content is only included from documented, verified sources with attribution.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileName => 'Name';

  @override
  String get profileGender => 'Gender';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get errorGenericTitle => 'Something went wrong';

  @override
  String get errorGenericBody => 'Please try again.';

  @override
  String get languageSystem => 'System default';

  @override
  String get plannedListenBody =>
      'The audio player arrives with the Quran experience in Phase 2.';

  @override
  String get plannedPrayerTimesBody =>
      'Prayer times, notifications and the Ramadan timetable arrive in Phase 4.';

  @override
  String get plannedQiblaBody => 'The Qibla compass arrives in Phase 4.';

  @override
  String get accessibilityTextScaleHint => 'Applies to the whole app';

  @override
  String get accessibilityReduceMotionBody =>
      'RAA follows the system setting automatically.';

  @override
  String get aboutTagline => 'A calm, local-first Islamic companion';

  @override
  String get sourcesFontAttribution =>
      'IBM Plex Sans Arabic © IBM Corp., SIL Open Font License 1.1.';

  @override
  String get sourcesPackageAttribution =>
      'Built with open-source packages: Flutter (BSD-3-Clause), Riverpod (MIT), go_router (BSD-3-Clause), Drift (MIT), liquid_glass_widgets (MIT), cupertino_ui (BSD-3-Clause).';
}
