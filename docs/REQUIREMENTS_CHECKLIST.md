# RAA Requirements Checklist

Status legend: **Not Started** · **In Progress** · **Implemented** ·
**Tested** · **Verified**

"Implemented" = the code exists. "Tested" = covered by automated tests.
"Verified" = checked on a real target (device/emulator/browser) as well.

Last update: Phase 1 development.

## Global requirements

| Requirement | Status | Notes |
| ----------- | ------ | ----- |
| Flutter + Dart from scratch | Verified | Flutter 3.50.3 / Dart 3.14.3 |
| Feature-first architecture | Tested | `docs/ARCHITECTURE.md` |
| Riverpod state management | Tested | Riverpod 3.5.0 |
| GoRouter navigation | Tested | go_router 18.2.1, shell + redirect covered by widget test |
| Drift/SQLite local storage | Tested | 7 tables, DAO tests |
| SharedPreferences for lightweight prefs | Tested | repository round-trip tests |
| Repository / DI patterns | Tested | profile repository with `Result` |
| Arabic + English localization | Tested | ARB + generated; RTL widget test |
| Light/dark/system theme | Tested | theme unit tests; appearance settings |
| Approved palette and typography | Tested | bundled IBM Plex Sans Arabic |
| Onboarding (name, gender, language, permissions) | Tested | widget test walks the full flow |
| Local-first, no account | Verified | no network identity anywhere |
| No worship/behavior tracking, no streaks | Verified | not implemented by design |
| Religious content integrity | In Progress | policy in `docs/SOURCES.md`; no content shipped yet |

## Phase 1 deliverables

| Deliverable | Status | Notes |
| ----------- | ------ | ----- |
| Complete Flutter project | Implemented | runs Android/iOS targets; desktop/web scaffolding for CI |
| Design system (tokens + components) | Implemented | `DESIGN_SYSTEM.md`, exported via RAA Kit |
| Onboarding | Tested | 4 steps, persisted locally |
| Home screen | Implemented | greeting, date, continue reading (DB-backed), quick access, recent content |
| Five navigation destinations | Tested | Home, Quran, Library, Discover, More |
| Settings | Implemented | language, theme, notifications state, accessibility, downloads, privacy, sources, about, profile |
| Local database with migrations | Tested | schema v1, migration policy documented |
| README | Implemented | includes public API section |
| DESIGN_SYSTEM.md | Implemented | |
| Architecture documentation | Implemented | `docs/ARCHITECTURE.md` |
| Tests | Tested | 22 unit/widget tests + 7 goldens passing locally; CI green |
| Screenshots | Tested | golden captures in `test/goldens/expected/` |
| Working build on Android and iOS | Tested | Android APK (debug + release) built locally; unsigned iOS build succeeded on GitHub macOS runner |
| Acceptance: launches, navigates, persists | Tested | widget tests; Android build; on-device launch verification pending |

## Phase 2+ (tracked for later)

| Phase | Scope | Status |
| ----- | ----- | ------ |
| Phase 2 | Quran SVG Mushaf, Tajweed, flowing Uthmani text, audio, translations/tafsir, offline | Not Started |
| Phase 3 | 3D library, recursive categories, book details, PDF/EPUB reader, annotations | Not Started |
| Phase 4 | Ten Islamic tools, integration, final testing, release builds | Not Started |
| Optional cloud | Opt-in encrypted backup/sync (Supabase decision pending) | Not Started |
