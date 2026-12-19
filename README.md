# RAA — راء

A calm, local-first Islamic companion built with Flutter: Quran reading, an Islamic
library, audio, and everyday tools in one elegant app.

**Modern native · minimal · airy · elegant.**

[![Release](https://github.com/core7608/raa-quran-flutter/actions/workflows/release.yml/badge.svg)](https://github.com/core7608/raa-quran-flutter/actions/workflows/release.yml)

---

## Status

Phase 1 (Foundation) is under implementation: feature-first architecture, design
system, localization (Arabic/English), onboarding, home, the five navigation
destinations, settings, and the local database are in place. Quran reading
(Phase 2), the library (Phase 3), and Islamic tools (Phase 4) follow.

Nothing fake is shipped: features from later phases appear as honest,
designed empty states, never as simulated functionality.

## Platforms

- **Android and iOS** are the primary targets.
- Web, Windows, Linux and macOS targets exist for preview and CI release builds.
- iOS builds require macOS + Xcode; FreeBSD is not supported by Flutter.

## Visual identity

| Color       | Hex       |
| ----------- | --------- |
| Warm Ivory  | `#F5F4EE` |
| Soft Sage   | `#DDE1D4` |
| Muted Sage  | `#A8B19F` |
| Forest      | `#344238` |
| Charcoal    | `#242923` |
| White       | `#FFFFFF` |

Light mode is the default; dark mode and system mode are supported. The interface
font is **IBM Plex Sans Arabic** (SIL OFL 1.1) for both Arabic and English, since its
Latin glyphs are IBM Plex Sans by design. Quranic text will use a separately verified
Uthmani font in Phase 2.

## Architecture

Feature-first, layered architecture:

```
lib/
  app/              bootstrap-facing app widget, router, shell
  core/
    design/         tokens, theme, shared components
    database/       Drift database, tables, DAOs
    l10n/           ARB sources + generated localizations
    platform/       platform detection for the adaptive layer
    settings/       SharedPreferences-backed settings
  features/
    <feature>/      data / domain / presentation per feature
```

- **State management & DI:** Riverpod 3
- **Navigation:** go_router with a `StatefulShellRoute` for the five tabs
- **Local database:** Drift/SQLite (drift_flutter)
- **Lightweight settings:** shared_preferences (sync reads at startup)
- **Localization:** Flutter `gen-l10n` with Arabic and English ARB files
- **Adaptive UI:** Liquid Glass chrome on both platforms, with platform-native iconography and Cupertino/Material content widgets.

Private user data lives on the device: profile, preferences, favorites, bookmarks,
reading progress, history and download metadata. No account and no cloud upload.

## Getting started

Requires Flutter 3.50.3+ (Dart 3.14.3+).

```bash
flutter pub get                 # also generates localizations
dart run build_runner build     # generates Drift database code
flutter run
```

Quality gates:

```bash
flutter analyze
flutter test
```

## Public API — RAA Kit

The reusable core of RAA is exported through `package:raa/raa.dart`. Other Flutter
applications can depend on this repository and reuse RAA's design system, settings
persistence and platform helpers without inheriting the app's screens, router or
database schema.

```yaml
# pubspec.yaml of another Flutter app
dependencies:
  raa:
    git:
      url: https://github.com/core7608/raa-quran-flutter.git
```

```dart
import 'package:raa/raa.dart';
```

### What is exported

| Group         | Entry points |
| ------------- | ------------ |
| Design tokens | `RaaPalette`, `RaaColors`, `RaaTypography`, `RaaSpacing`, `RaaRadii`, `RaaSizes`, `RaaMotion` |
| Theme         | `RaaTheme.light()`, `RaaTheme.dark()`, `context.colorScheme`, `context.textTheme`, `context.raaColors`, `context.l10n`, `context.isRtl`, `context.isIOS` |
| Components    | `RaaScaffold`, `RaaCard`, `RaaImageCard`, `RaaSectionHeader`, `RaaPrimaryButton`, `RaaSecondaryButton`, `RaaIconButton`, `RaaTextField`, `RaaSearchField`, `RaaListItem`, `RaaSelectableTile`, `RaaEmptyState`, `RaaErrorState`, `RaaSkeleton`, `RaaSkeletonListTile`, `RaaSheetHeader`, `showRaaSheet`, `showRaaConfirmDialog` |
| Platform      | `RaaPlatform.isIOS`, `RaaPlatform.isAndroid`, `RaaPlatform.isAppleFamily` |
| Settings      | `AppSettings`, `SettingsRepository`, `SettingsStore`, `SharedPreferencesSettingsStore`, `SettingsKeys` |
| Localization  | `AppLocalizations` (Arabic + English) |

### Example 1 — RAA theme and components in any app

```dart
import 'package:material_ui/material_ui.dart';
import 'package:raa/raa.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: RaaTheme.light(),
      darkTheme: RaaTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.md),
        children: <Widget>[
          RaaSectionHeader('Components'),
          RaaCard(
            child: Text(
              'A calm, hairline-bordered card.',
              style: context.textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: RaaSpacing.md),
          RaaPrimaryButton(label: 'Continue', onPressed: () {}),
          const SizedBox(height: RaaSpacing.md),
          const RaaEmptyState(
            icon: Icons.menu_book_outlined,
            title: 'Nothing here yet',
            body: 'Designed empty states keep the interface calm.',
          ),
        ],
      ),
    );
  }
}
```

### Example 2 — Settings persistence

```dart
import 'package:raa/raa.dart';

Future<void> configureSettings() async {
  final SharedPreferencesSettingsStore store =
      await SharedPreferencesSettingsStore.open();
  final SettingsRepository repository = SettingsRepository(store);

  final AppSettings settings = repository.read(); // synchronous
  if (settings.themeMode != ThemeMode.light) {
    await repository.writeThemeMode(ThemeMode.light);
  }
  await repository.writeLocale(const Locale('ar'));
}
```

Any storage backend can implement `SettingsStore` (the repository's own tests use an
in-memory implementation).

### Example 2b — Design tokens without any widgets

```dart
Container(
  padding: const EdgeInsets.all(RaaSpacing.lg),
  decoration: BoxDecoration(
    color: RaaPalette.warmIvory,
    borderRadius: RaaRadii.card,
    border: Border.all(color: RaaPalette.softSage),
  ),
  child: Text('Warm ivory panel', style: RaaTypography.textTheme.titleMedium),
);
```

### Example 3 — Adaptive widgets

```dart
Widget build(BuildContext context) {
  if (RaaPlatform.isIOS) {
    return const CupertinoActivityIndicator();
  }
  return const CircularProgressIndicator();
}
```

The public surface is covered by `test/raa_kit_test.dart`, so it always compiles
and renders before a change lands.

## Release builds

`.github/workflows/release.yml` builds every Flutter-supported platform on the
matching GitHub-hosted runner when a `v*` tag is pushed, and publishes them as a
GitHub Release:

- **Android**: `raa-android.apk`, `raa-android.aab`
- **iOS**: `raa-ios-unsigned.zip` (unsigned; shipping needs macOS + Apple signing)
- **macOS**: `raa-macos.zip`
- **Linux**: `raa-linux-x64.tar.gz`
- **Windows**: `raa-windows-x64.zip`
- **Web**: `raa-web.zip`

Android release builds currently use the debug signing config from the Flutter
template until a real keystore is configured. FreeBSD cannot be built because
Flutter does not support it.

## Documentation

- [`DESIGN_SYSTEM.md`](DESIGN_SYSTEM.md) — tokens, typography, components, adaptive rules
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — layers, state, routing, persistence, decisions
- [`docs/SOURCES.md`](docs/SOURCES.md) — content provenance policy and attributions
- [`docs/REQUIREMENTS_CHECKLIST.md`](docs/REQUIREMENTS_CHECKLIST.md) — requirement statuses
- `test/goldens/expected/` — screenshot captures of the implemented screens

## Licenses and credits

- IBM Plex Sans Arabic © IBM Corp. — SIL Open Font License 1.1
- Flutter (BSD-3-Clause), Riverpod (MIT), go_router (BSD-3-Clause), Drift (MIT),
  liquid_glass_widgets (MIT), cupertino_ui (BSD-3-Clause)
- Religious content will only be added from documented, verified sources with
  attribution (see the Sources & credits screen).
