# RAA (راء) — Phase 1 Technical Plan (PROPOSAL — awaiting confirmation)

Status: **Planning complete, implementation not started.**
Date: 2026-12-19
Target: Flutter 3.50.3 / Dart 3.14.3 (current stable as of 2026-12-10)

This document is the required pre-development proposal. Nothing in `lib/` has been created yet.
No religious text, reference, or Quranic data is included or fabricated anywhere in this plan.

---

## 1. Interpretation and scope boundaries

### Phase 1 will deliver
- A real Flutter app (`flutter create` from scratch, no PWA/web code reused).
- Feature-first, layered architecture with Riverpod state/DI, GoRouter navigation, Drift local DB.
- Complete design system (light/dark, AR/EN, adaptive Material 3 / Cupertino shell).
- Onboarding (name, gender, language, privacy explanation), persisted locally.
- Home with greeting, Continue Reading (real DB-backed empty state), Quick Access, conditional sections.
- Five navigation destinations with honest, designed states for later-phase features.
- Settings (language, theme, profile, notification preference, accessibility, privacy, about, sources, version).
- Local DB models/repositories for profile, preferences, favorites, bookmarks, reading progress, reading history, notes/highlights, downloads, with migration strategy.
- Localization (ARB-based `gen-l10n`), theme switching, tests, README, DESIGN_SYSTEM.md, ARCHITECTURE.md, sources/licensing doc, screenshots.

### Explicitly deferred (with honest empty states, never fake buttons)
- Quran reading/audio (Phase 2): no Quran text or SVG pages in Phase 1. No "Ayah of the Day" card until a verified source is connected.
- Library 3D/reader (Phase 3): Library tab shows a designed "in preparation" state.
- All ten tools (Phase 4): Prayer Times / Qibla quick-access tiles navigate to a designed "Planned for Phase 4" route that explains the status. No calculation, compass, or counter is simulated.
- Hijri dates: deferred until the calendar convention is chosen in Phase 4. Home shows localized Gregorian date only.

### Environment constraint (important)
This workspace is **Windows**. Android artifacts can be produced here if the Android SDK/JDK are installed (to be verified before claiming a build). **iOS release builds require macOS, Xcode and signing credentials** and cannot be generated from this machine. Phase 1 will produce cross-platform Flutter code and Android artifacts where possible; iOS build/test will be handed off to a macOS runner or the user's Mac. No iOS build will be claimed as complete unless actually generated and verified.

---

## 2. Verified toolchain and package choices

Versions checked against pub.dev on 2026-12-19. Exact constraint pinning will be finalized at `flutter create` time; patch updates within the stated major are acceptable.

| Package | Version checked | License | Role | Why / verification note |
|---|---:|---|---|---|
| Flutter SDK | 3.50.3 (Dart 3.14.3) | BSD-3 | Framework | Current stable; satisfies `package_info_plus` requirement (`Flutter >=3.38.1`). |
| `flutter_riverpod` | 3.5.0 | MIT | State + DI | Riverpod 3.x confirmed compatible. See lifecycle rules in §3. |
| `riverpod_annotation` | 4.0.8 | MIT | `@riverpod` annotations | Pairs with generator 4.0.10. |
| `riverpod_generator` | 4.0.10 | MIT | Provider codegen | Avoids manual provider/legacy API mistakes. |
| `riverpod_lint` | verify at install | MIT | Lint rules | Enforces v3 lifecycle rules (e.g. keep-alive dependencies). |
| `build_runner` | 2.17.2 | BSD-3 | Codegen runner | Shared by Riverpod + Drift generation. |
| `go_router` | 18.2.1 | BSD-3 | Navigation | Flutter-team package, feature-complete/bugfix maintenance; `StatefulShellRoute.indexedStack` fits 5-tab shell. |
| `drift` | 2.36.0 | MIT | Structured local DB | Type-safe SQLite, migrations, reactive streams, isolate support. |
| `drift_flutter` | 0.3.1 | MIT | DB platform setup | `driftDatabase(name: 'raa')`; note it pulls `sqlcipher_flutter_libs` transitively — review binary size/licensing at integration. Fallback: direct `NativeDatabase` + `path_provider` if size is unacceptable. |
| `shared_preferences` | 2.5.6 | BSD-3 | One bootstrap flag only | Use **`SharedPreferencesAsync`** (legacy `SharedPreferences` API is deprecated). Stores only `onboarding_complete`; Drift is the source of truth for all other data. |
| `intl` | 0.20.3 | BSD-3 | Dates/numbers/bidi | Works with SDK `flutter_localizations` + `gen-l10n`. |
| `package_info_plus` | 10.2.2 | BSD-3 | Version in Settings | Read after `runApp` to avoid the documented pre-runApp Android issue. |
| `flutter_localizations` | SDK | BSD-3 | Material/Cupertino localized widgets | `gen-l10n` with ARB. |
| `flutter_test`, `integration_test` | SDK | BSD-3 | Unit/widget/integration tests | No extra test framework needed; use real in-memory Drift DBs and hand-written fakes. |
| `flutter_lints` | verify at install | BSD-3 | Analysis rules | Standard baseline. |

**Deliberately NOT added in Phase 1:** `permission_handler` (13.1.1, MIT — needed only in Phase 4), `flutter_svg`/`just_audio` (Phase 2), PDF/EPUB/3D packages (Phase 3), location/prayer packages (Phase 4), HTTP clients (no network in Phase 1), analytics/crash SDKs (explicitly out of scope).

**Fonts (bundled locally, never fetched at runtime):**
- IBM Plex Sans Arabic — SIL OFL 1.1, verified from `google/fonts/ofl/ibmplexsansarabic/OFL.txt`. Bundled as `assets/fonts/` TTFs with the license file copied verbatim into `assets/fonts/LICENSES/`.
- Inter (or another OFL Latin face) as `fontFamilyFallback` for English. IBM Plex Sans Arabic does include Latin glyphs, but an explicit fallback honours the spec and improves English rendering.
- **No Quran font is selected in Phase 1.** Phase 2 will choose a verified Uthmani font from a documented source; the interface font will never be used for Quranic text.

**Imagery:** a small curated set of freely licensed local images (nature, architecture, plants, book covers) with provider/URL/license/attribution recorded in `docs/SOURCES.md`. Readability protected with scrims; no remote image loading. Alternative if licensing/curation is undesirable at this stage: palette-based abstract compositions with no photographic assets. (Confirmation requested.)

---

## 3. Architecture decisions

### 3.1 Layering and dependency direction
```
presentation (pages/widgets/controllers)
        ↓ depends on
domain (entities, repository contracts, use cases)
        ↑ implemented by
data (Drift tables/DAOs, repositories, preference codecs)
```
- Plain immutable Dart domain entities with explicit `==`/`hashCode` (Riverpod 3 filters updates with `==`). No `freezed`/`equatable` dependency in Phase 1; revisit if entity count grows.
- Repository interfaces live in `domain`; implementations in `data`. UI never imports Drift types.
- DI is Riverpod providers (no `get_it`/`injectable`). App-scoped singletons (database, repositories, controllers) are `@Riverpod(keepAlive: true)` because Riverpod 3 pauses/disposes unlistened providers and `ref.read(...)` on a disposed provider is invalid.

### 3.2 Riverpod 3.x rules adopted up front
- Use generated `@riverpod` classes only; no `StateProvider`/`StateNotifierProvider`/`ChangeNotifierProvider` (moved to `legacy.dart` in v3).
- `ref.mounted` checked after every `await` before touching `ref`/`state`.
- `keepAlive: true` for DB, repositories, locale/theme/profile controllers; request-scoped providers stay auto-disposed.
- Keep-alive providers never `watch` auto-dispose providers (`only_use_keep_alive_inside_keep_alive` lint).
- Tests use `ProviderContainer(overrides: [...])` with an in-memory Drift DB.

### 3.3 Navigation
- `MaterialApp.router` as the single app widget (avoids dual app-widget complexity).
- GoRouter `StatefulShellRoute.indexedStack` with five branches: Home, Quran, Library, Discover, More. Each branch keeps its own stack and scroll state.
- Adaptive shell widget: Android → Material 3 `NavigationBar`; iOS → `CupertinoTabBar` inside `CupertinoTheme`. iOS uses `CupertinoPage`-style transitions where supported; Android uses Material transitions.
- "Liquid Glass" is **not invented**: adopt only where the installed Flutter version actually exposes a supported API, guarded by OS version/API availability, with standard Cupertino fallback. Explicitly documented as best-effort.
- Immersive routes (onboarding, future Quran reader, future book reader) are outside the shell so the bottom bar can be hidden.
- Redirect: `!onboardingComplete → /onboarding`. Error builder renders a designed error state.
- Onboarding flag is read from `SharedPreferencesAsync` in `main()` and injected into `ProviderScope` overrides, so routing does not depend on DB streams.

### 3.4 State, persistence and error handling
- Drift DB `raa.sqlite` via `drift_flutter`; `schemaVersion = 1` with explicit `MigrationStrategy` (create-all on v1; `onUpgrade` scaffolding for future versions). Foreign keys on. Migration tests build an old schema in-memory and verify data preservation.
- `AppFailure` sealed hierarchy + `Result<T>` (success/failure) returned by repositories. Global `FlutterError.onError`, `ErrorWidget.builder`, and GoRouter `errorBuilder` show designed error states. **No analytics/upload.**
- Backup/restore and storage-info utilities are out of Phase 1 scope except the download metadata table shape.

### 3.5 Localization
- `l10n.yaml` → `lib/l10n/app_ar.arb`, `app_en.arb`; generated `AppLocalizations`.
- `supportedLocales: [Locale('ar'), Locale('en')]`; system option resolves from `Platform.localeName` (fallback to Arabic for Arabic-family locales, English otherwise unless user overrides).
- `LocaleController` persists the choice in Drift, updates `Intl.defaultLocale`, calls `initializeDateFormatting` for the active locale, and exposes the effective `Locale` to `MaterialApp.router`.
- All layout uses `EdgeInsetsDirectional`, `AlignmentDirectional`, `TextAlign.start`, directional icons mirrored by `Directionality`; no hardcoded `TextDirection.ltr`.
- Dates/numbers formatted with `intl` for the active locale; no Hijri until Phase 4.

### 3.6 Theme and accessibility
- Semantic tokens (not raw hex scattered in widgets): `RaaColors`, `RaaSpacing`, `RaaRadii`, `RaaElevation`, `RaaMotion`, `RaaIconSizes`, `RaaSizes` exposed as `ThemeExtension`s.
- Light background Warm Ivory `#F5F4EE`; dark background Charcoal `#242923` with Forest `#344238` surfaces. Sage accents as specified. Minimal elevation, no heavy gradients/shadows.
- `ThemeMode.system/light/dark` stored in Drift. `CupertinoThemeData` derived from the same tokens.
- Accessibility: user text-scale multiplier clamped (e.g. 0.85–1.3) applied via `MediaQuery` override; respect OS `disableAnimations`/`reduceMotion`; semantic labels localized.

---

## 4. Proposed project structure

```
raa/
├── android/ ios/                      # generated by flutter create, then configured
├── assets/
│   ├── fonts/                         # IBM Plex Sans Arabic + Inter + OFL licenses
│   ├── images/                        # curated licensed imagery
│   └── branding/                      # app mark / onboarding art
├── docs/
│   ├── PHASE1_PLAN.md                 # this file
│   ├── ARCHITECTURE.md
│   ├── SOURCES.md                     # provider/version/license/attribution/update method
│   ├── REQUIREMENTS.md                # status checklist
│   ├── TEST_REPORT.md
│   └── screenshots/
├── integration_test/
├── lib/
│   ├── main.dart                      # bootstrap, ProviderScope, error hooks
│   ├── app/
│   │   ├── app.dart                   # MaterialApp.router
│   │   ├── router.dart                # GoRouter + StatefulShellRoute
│   │   ├── shell/native_shell.dart    # adaptive 5-destination shell
│   │   └── error/                     # route + global error states
│   ├── core/
│   │   ├── database/                  # tables.dart, daos/, database.dart, migrations.dart
│   │   ├── di/                        # app-scoped providers
│   │   ├── error/                     # failure.dart, result.dart
│   │   ├── l10n/                      # l10n.yaml, ARBs, locale_controller.dart, formatting.dart
│   │   ├── theme/                     # tokens.dart, themes.dart, theme_controller.dart
│   │   ├── platform/                  # adaptive helpers, permission abstraction (no requests yet)
│   │   ├── constants/                 # app_constants.dart
│   │   └── utils/
│   ├── design_system/                 # buttons, fields, cards, sheets, dialogs, list items,
│   │                                  # skeletons, empty/error states, section headers
│   └── features/
│       ├── onboarding/{data,domain,presentation}/
│       ├── home/{data,domain,presentation}/
│       ├── quran/presentation/         # Phase 1 honest placeholder
│       ├── library/presentation/       # Phase 1 honest placeholder
│       ├── discover/presentation/
│       ├── more/presentation/
│       ├── settings/{data,domain,presentation}/
│       └── tools/presentation/         # registry of 10 planned tools (Phase 4)
├── test/
│   ├── core/ design_system/ features/
└── pubspec.yaml, l10n.yaml, build.yaml, analysis_options.yaml, README.md, DESIGN_SYSTEM.md
```

---

## 5. Design system inventory (Phase 1)

- **Tokens:** colors (semantic light/dark), spacing 4/8/12/16/24/32/48/64, radii 8/12/16/24/pill, elevation 0/1/2 low-opacity, icon sizes 20/24/28, motion 150/250/400 ms with standard curves, interaction states (rest/hover/pressed/disabled/focused/error).
- **Components:** `RaaButton` (primary/secondary), `RaaIconButton`, `RaaTextField`, `RaaSearchField`, `RaaCard` (plain + image-backed), `RaaSectionHeader`, `RaaBottomSheet`, `RaaDialog`, `RaaListTile`, `RaaSkeleton`, `RaaEmptyState`, `RaaErrorState`, `RaaBadge`, `RaaToggle`.
- Every component: theme-aware, RTL-aware, localized semantics, reduced-motion aware, covered by widget tests in both locales/themes where meaningful.

---

## 6. Phase 1 database schema (v1)

| Table | Key fields (plus `createdAt`/`updatedAt` where relevant) |
|---|---|
| `user_profiles` | `id`, `name`, `gender` (`male`/`female`/`unspecified`), `preferredLocale`, timestamps |
| `app_preferences` | `key` PK, `value` (typed codec in repository); theme mode, locale override, notifications enabled, text scale, reduce-motion override |
| `favorites` | `id`, `entityType`, `entityId`, timestamp |
| `bookmarks` | `id`, `entityType`, `entityId`, `reference`, optional `note`, timestamp |
| `reading_progress` | `id`, `contentType`, `contentId`, `position`, `percent`, timestamp |
| `reading_history` | `id`, `contentType`, `contentId`, `openedAt`, `lastPosition` |
| `notes_highlights` | `id`, `targetType`, `targetId`, `kind` (`note`/`highlight`), `body`, `color`, `page`, timestamps |
| `downloads` | `id`, `contentId`, `kind`, `status`, `progress`, `localPath`, `bytes`, timestamps |

DAOs: `ProfileDao`, `PreferencesDao`, `FavoritesDao`, `BookmarksDao`, `ReadingDao`, `NotesDao`, `DownloadsDao`. Repositories expose domain-facing methods; Phase 1 UI uses profile/preferences/reading-history; the rest are implemented, tested, and ready for later phases.

---

## 7. Feature implementation outline

- **Onboarding:** welcome → name → gender → language → privacy-first explanation → complete. No OS permission dialogs in Phase 1 (none are needed); a `PermissionRequester` abstraction is defined for Phase 4. Profile/ language editable later in Settings.
- **Home:** time-aware localized greeting + name + localized Gregorian date; notification/settings action (navigates to Settings, no fake badge); Continue Reading from `reading_history` with polished empty state; Quick Access (Quran, Listen Only, Prayer Times, Qibla, Library, Bookmarks); Ayah of the Day omitted until verified; recently opened books shown only when data exists; one atmospheric image-backed "Explore the Library" card.
- **Quran/Library/Discover/More:** clear purpose, designed empty states, real navigation only. Discover presents curated, clearly-labelled app sections (not invented religious content). More groups tools + settings.
- **Settings:** all items from the spec, with language/theme/profile actually functional; privacy/about/sources are real local pages; version from `package_info_plus`.

---

## 8. Milestones and estimate (one developer)

| # | Milestone | Estimate |
|---|---|---:|
| M0 | `flutter create`, pin deps, codegen wiring, analyze clean, Android toolchain check | 0.5 day |
| M1 | Design tokens + component library + theme/locale extensions | 2 days |
| M2 | Drift schema v1, DAOs, repositories, migration tests, DI providers | 1.5 days |
| M3 | Localization (ARB, controllers, RTL/LTR helpers) + theme switching | 1 day |
| M4 | Adaptive shell + GoRouter + five destinations + error/redirect flows | 1 day |
| M5 | Onboarding flow + persistence | 1.5 days |
| M6 | Home screen (all sections, empty states, quick access) | 1.5 days |
| M7 | Settings pages + sources/privacy/about + version | 1 day |
| M8 | Tests, docs, screenshots, Android build attempt, handoff notes | 2 days |
| | **Total** | **~11–12 working days** |

Estimate assumes no major toolchain blockers and availability of licensed assets. It will be revised after confirmation.

---

## 9. Risks and mitigations

| Risk | Mitigation |
|---|---|
| iOS cannot be built/tested on Windows | State clearly; use macOS CI/user Mac; verify code with `flutter analyze` + tests here; never claim iOS artifact. |
| Religious content integrity | Phase 1 contains no Quran/Hadith/dua text. Every later source logged in `docs/SOURCES.md` before use. No Ayah of the Day until verified. |
| Riverpod 3 lifecycle surprises | Generated providers, keep-alive on app-scoped singletons, `ref.mounted`, `riverpod_lint`, explicit tests. |
| `drift_flutter` transitive SQLCipher size | Measure at integration; fall back to plain `NativeDatabase` + `path_provider` if needed. |
| Image licensing | Local bundled assets with attribution doc; palette-only fallback. |
| Asset/font availability offline | Bundle fonts/images; no runtime download. |
| Scope creep into Phase 2–4 features | Honest empty states; no simulated functionality. |
| Device coverage | Emulator here; real-device checklist handed off for Android/iOS. |

---

## 10. Testing and acceptance mapping

- **Unit:** repositories against in-memory Drift DB; preference codecs; locale/theme controllers; failure mapping.
- **Widget:** each design-system component in light/dark × ar/en; onboarding steps; home empty vs populated states; shell destination switching.
- **Integration:** cold start → onboarding → shell → settings change → restart → persistence; DB migration v1→v2 with data preserved; deep/internal links; back navigation.
- **Manual:** RTL layout sweep, reduced motion, text scaling, emulator screenshots for `docs/screenshots/`.
- Acceptance: app launches; five destinations work; preferences/profile persist across restart; no fake actions; analyze/test clean; Android artifact produced if toolchain permits; iOS status documented honestly.

---

## 11. Requirements status register (Phase 1)

| Requirement area | Status |
|---|---|
| Review of full specification + architecture proposal | In Progress (this document) |
| User confirmation of plan | Not Started |
| Flutter project from scratch, clean feature-first architecture | Not Started |
| Design system + tokens + components | Not Started |
| Onboarding | Not Started |
| Home screen | Not Started |
| Five navigation destinations | Not Started |
| Settings | Not Started |
| Local DB, models, repositories, migrations | Not Started |
| Localization + themes | Not Started |
| Tests, docs, screenshots | Not Started |
| Android build / iOS build | Not Started (iOS blocked on macOS) |

Legend: Not Started · In Progress · Implemented · Tested · Verified.

---

## 12. Decisions requested before implementation

1. Approve this architecture/package set and start Phase 1?
2. Imagery: bundle curated licensed photos (documented) vs palette-only abstract compositions?
3. iOS build/test route: macOS CI or your own Mac (acknowledging nothing can be produced on this Windows host)?
4. Gender options: `male` / `female` / `unspecified` (proposed) — confirm or change.

Implementation begins only after confirmation.
