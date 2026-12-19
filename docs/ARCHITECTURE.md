# RAA Architecture

This document describes how the RAA Flutter application is structured, the
rules that keep it maintainable across four phases, and the decisions behind
them.

---

## 1. Goals and principles

1. **Feature-first, layered.** Each feature owns its data, domain and
   presentation code; shared infrastructure lives in `core/`.
2. **Local-first.** The device database is the source of truth. No account,
   no automatic upload.
3. **Native feel per platform.** Cupertino conventions on iOS, Material 3 on
   Android, from one codebase.
4. **Honest UI.** No fake features, no invented religious content.
5. **Swappable boundaries.** Repositories are interfaces; packages are wrapped
   behind our own types where replacement is plausible.

## 2. Layers and the dependency rule

```
presentation  ──►  domain  ◄──  data
     │                            │
     └──── Riverpod providers ────┘
```

- `domain/` contains models and repository interfaces. It does not import
  Flutter UI or database code.
- `data/` implements the repository interfaces using DAOs and platform
  services, translating exceptions into typed `Failure`s.
- `presentation/` holds screens, widgets and Riverpod providers. It depends on
  `domain/` only (through providers), never on database types.

Shared kernel: `core/database/enums.dart` defines enums used by both the
schema and domain models (e.g. `Gender`). This is the single pragmatic
exception to the strict rule, documented here on purpose.

## 3. Project structure

```
lib/
  main.dart                 bootstrap: bindings, date symbols, settings, ProviderScope
  raa.dart                  public API surface ("RAA Kit")
  app/
    raa_app.dart            root MaterialApp.router, theme/locale wiring, text scale
    router/
      routes.dart           central path table
      app_router.dart       GoRouter provider, shell branches, onboarding redirect
    shell/
      main_shell.dart       five tabs: CupertinoTabBar (iOS) / NavigationBar (Android)
  core/
    app_info.dart           version constants (kept in sync with pubspec)
    database/               Drift database, tables, DAOs, providers, enums
    design/
      tokens/               colors, typography, spacing, motion
      theme/                ThemeData builders + BuildContext extensions
      components/           shared widgets
    errors/                 sealed Failure + Result
    l10n/                   ARB sources + generated AppLocalizations
    platform/               RaaPlatform detection for the adaptive layer
    settings/               SettingsStore/Repository/Notifier (SharedPreferences)
  features/
    onboarding/  home/  quran/  library/  discover/  more/
    settings/    profile/  planned/
```

Each feature follows:

```
features/<name>/
  data/          repository implementations, data sources
  domain/        entities, repository interfaces
  presentation/ screens, widgets, providers
```

## 4. State management and dependency injection

**Riverpod 3** is the only DI/state mechanism; there is no separate service
locator.

- `Provider` for infrastructure singletons (`appDatabaseProvider`,
  `settingsRepositoryProvider`, DAOs, repositories).
- `NotifierProvider` for synchronous app state (`settingsProvider`):
  optimistic update, then persist.
- `StreamProvider` for database-backed live data (`profileProvider`,
  `latestReadingProgressProvider`).
- `ref.onDispose` closes the database when the scope dies.
- Bootstrap overrides provider defaults in `main.dart`:

```dart
ProviderScope(
  overrides: [
    settingsRepositoryProvider.overrideWithValue(SettingsRepository(store)),
  ],
  child: const RaaApp(),
)
```

Tests use the same override mechanism with in-memory implementations, so no
mocking framework is needed.

Riverpod 3 notes: `AsyncValue.value` is the nullable accessor (`valueOrNull`
was removed), and `Override` is not exported, so override lists are untyped.

## 5. Navigation (go_router 18)

- `Routes` is the single route table (also used for deep links).
- Five tabs live under `StatefulShellRoute.indexedStack`, each branch keeping
  its own navigation state.
- Onboarding is a top-level route; a redirect reads
  `settingsProvider.onboardingCompleted`. A `ValueNotifier` bridged through
  `refreshListenable` re-evaluates the router when the flag flips.
- Settings and its subpages live outside the shell (full-screen pushes), so
  the tab bar is not shown there.
- Page transitions are platform-aware: `CupertinoPage` on iOS,
  `MaterialPage` on Android.

## 6. Persistence

### 6.1 Drift / SQLite (structured data)

Seven tables (`lib/core/database/tables/`):

| Table | Purpose |
| ----- | ------- |
| `user_profiles` | single local profile row |
| `preference_entries` | rich key/value preferences not needed at boot |
| `favorites` | polymorphic favorites (kind + content id) |
| `bookmarks` | saved positions with optional label and note |
| `reading_progress_entries` | per-content position (opaque payload) + fraction |
| `reading_history_entries` | append-only "opened" log, trimmed to 100 |
| `downloads` | download metadata: state, progress, path, size |

Conventions:

- **Polymorphic references**: `ContentKind` + stable string id
  (`quranAyah` `2:255`, `quranSurah` `2`, `book` …).
- **Unique keys + explicit upserts**: `insertOnConflictUpdate` only handles
  primary-key conflicts, so DAOs use
  `insert(..., onConflict: DoUpdate(..., target: [columns]))`.
- **Datetimes as ISO-8601 text** (`build.yaml` →
  `store_date_time_values_as_text: true`) for microsecond precision and
  readable values.
- **Migrations**: `schemaVersion = 1`. Policy: additive migrations only;
  user data is never dropped. Exported schema snapshots will be added when the
  version becomes 2, together with migration tests.
- Database code generation: `dart run build_runner build`.

### 6.2 SharedPreferences (boot-critical state)

Only values needed before the first frame: onboarding flag, locale, theme
mode, in-app text scale, notification preference. They are read
synchronously through `SharedPreferencesWithCache`, wrapped by the
`SettingsStore` interface so tests can substitute an in-memory map.

Rule of thumb: boot-critical → SharedPreferences; everything else → Drift.

### 6.3 Cloud

There is no cloud backend. Data never leaves the device. Any future sync or
backup must be opt-in and consent-based; the local database remains the source
of truth.

## 7. Design system

See `DESIGN_SYSTEM.md`. Implementation layering:

```
tokens/   raw values (colors, type, spacing, motion)
theme/    ThemeData + Cupertino adaptation + BuildContext extensions
components/ reusable widgets built only from tokens
```

The public subset is exported through `lib/raa.dart` so other apps can reuse
it; screens, router and database are deliberately not exported.

## 8. Localization

- Flutter `gen-l10n` from `lib/core/l10n/app_en.arb` (template) and
  `app_ar.arb`; generated code in `lib/core/l10n/generated/`.
- Arabic and English, RTL/LTR handled by directional widgets.
- Dates and numbers via `intl` with the active locale
  (`initializeDateFormatting()` in `main`).
- No religious text is ever added as a UI string; content arrives from
  verified sources with attribution.

## 9. Platform adaptation

`RaaPlatform` decides between `RaaPlatformTarget.ios` and `.android`
(overridable in tests via `RaaPlatform.debugOverride`).

- iOS: `CupertinoPageScaffold`, `CupertinoNavigationBar`, `CupertinoTabBar`,
  Cupertino page transitions, selective Liquid Glass
  (`liquid_glass_widgets`).
- Android: Material 3 (`material_ui`), `NavigationBar`, Material transitions.
- Glass: Liquid Glass chrome and controls are used on **both** platforms
  (project owner's direction); Android keeps Material 3 content widgets and
  its own iconography. `GlassScaffold`/`GlassAppBar`/`GlassTabBar` are shared.
- Flutter 3.50 split `material_ui` and `cupertino_ui` out of the framework;
  RAA imports those packages consistently and never mixes legacy
  `flutter/material.dart` types with them.

## 10. Error handling

- `Failure` (sealed): `DatabaseFailure`, `ValidationFailure`,
  `NotFoundFailure` with technical message + cause.
- `Result<T>` (`Success` / `FailureResult`) for commands (writes).
- Queries surface errors through Riverpod `AsyncValue` and are rendered with
  `RaaErrorState` (localized, retryable).
- The UI maps failure types to localized messages; raw exceptions are never
  displayed.

## 11. Testing strategy

| Level | What | Where |
| ----- | ---- | ----- |
| Unit | DAOs and upserts, repository results, settings round-trip, theme tokens | `test/core`, `test/features/*/data` |
| Widget | onboarding flow, RTL rendering, public API smoke | `test/features`, `test/raa_kit_test.dart` |
| Golden | screenshots of key screens (tagged `golden`, excluded from CI) | `test/goldens` |
| Integration | device flows (Android/iOS) | planned with `integration_test` |

Commands:

```bash
flutter analyze
flutter test
flutter test --exclude-tags golden
```

## 12. Build and release

- Local dev SDK: Flutter 3.50.3 (Dart 3.14.3) in `.tooling/` (git-ignored).
- `ci.yml`: format check, analyze, test on every push.
- `release.yml`: on `v*` tags, builds Android (APK/AAB), iOS (unsigned),
  macOS, Linux, Windows and Web on matching runners and publishes a GitHub
  Release.
- Signing limitations: Android uses the template debug signing until a
  keystore is configured; iOS artifacts are unsigned and require macOS +
  Apple credentials to distribute.

## 13. Decision log

| Decision | Rationale |
| -------- | --------- |
| Riverpod 3 (3.5.0) | Current stable, compile-safe DI, test overrides |
| go_router 18 (18.2.1) | Official Flutter router, shell branches, deep links |
| Drift over sqflite | Type-safe SQL, streams, migrations, desktop/web support |
| SharedPreferences split | Synchronous first frame vs rich relational data |
| `material_ui` + `cupertino_ui` | Flutter 3.50 decoupled design libraries |
| `liquid_glass_widgets` 1.31.0 | Chosen after comparing 3 packages: most mature, MIT, full-platform fallbacks; used on both platforms behind RAA components (owner decision), RAA-tinted |
| IBM Plex Sans Arabic only | Its Latin glyphs are IBM Plex Sans, one family covers AR+EN |
| Web/desktop targets | Preview and CI artifacts only; product targets stay Android/iOS |

## 14. Known limitations

- iOS, macOS and Linux builds cannot be produced on this Windows machine;
  they run in GitHub Actions, and iOS output is unsigned.
- Golden tests depend on host fonts/platform; they are excluded from CI.
- No cloud sync/backup yet (by design, until an opt-in design exists).
- Notification settings show an honest empty state: nothing can be scheduled
  until a feature needs it (Phase 4 prayer times).
- Desktop/web targets exist for preview and CI; they are not product targets
  and their native styling is not part of the acceptance criteria.
