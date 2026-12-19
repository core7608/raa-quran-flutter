# Phase 1 Handoff Notes

Phase 1 delivers the RAA foundation. This file is what Phase 2 (Quran) needs to
know before building on it.

## What is ready to build on

| Area | Where | Notes |
| ---- | ----- | ----- |
| Feature-first structure | `lib/features/<feature>/{data,domain,presentation}` | Follow the same layout for `quran` |
| State & DI | Riverpod 3 providers | `Provider` for infrastructure, `NotifierProvider` for state, `StreamProvider` for DB streams |
| Navigation | `lib/app/router/app_router.dart`, `routes.dart` | Add Quran routes under the existing `/quran` shell branch |
| Database | `lib/core/database/` | 7 tables, DAOs, `schemaVersion = 1` |
| Reference model | `ContentKind` + stable string id | Quran content will use `quranSurah` (`"2"`) and `quranAyah` (`"2:255"`) |
| Reading progress | `reading_progress_entries` | `position` is an opaque JSON payload owned by the reader; evolve it without a migration |
| Downloads | `downloads` table | `DownloadResourceType.quranPage/quranAudio/translation/tafsir` already reserved |
| Design system | `lib/core/design/`, exported via `lib/raa.dart` | Use `RaaScaffold/RaaCard/RaaEmptyState/RaaSheetHeader` etc. |
| Localization | `lib/core/l10n/*.arb` | Add new keys to both `app_en.arb` and `app_ar.arb`; `flutter pub get` regenerates |
| Errors | `Failure`/`Result` in `lib/core/errors/` | Commands return `Result`, queries surface `AsyncValue` |

## Conventions to keep

- Never mix `flutter/material.dart` with `package:material_ui` types; use
  `material_ui` and `cupertino_ui` consistently.
- Commands return `Result<T>`; repositories translate exceptions to `Failure`s.
- Each commit: `dart format`, `flutter analyze`, `flutter test` must pass;
  update goldens locally when the UI changes.
- No religious content without a fully documented source (see `SOURCES.md`).

## Open items for Phase 2

1. **Quran text source** (Uthmani) with provider, version, license, attribution.
2. **Uthmani font** license verification and bundling (never the UI font).
3. **SVG Mushaf pages + JSON interaction data** must come as a verified,
   versioned pair; do not approximate verse coordinates.
4. **Tajweed pages** with their own verified JSON mapping and a color legend.
5. **Audio package choice** (playback + background) after verifying current
   maintenance; reciter audio licensing for offline caching.
6. **Translation/tafsir sources** and how attribution is shown in the reader.
7. **Zoom → flowing text** threshold and how the reader persists position in
   the opaque `position` payload.

## Platform / environment notes

- Flutter SDK lives in `.tooling/flutter` (git-ignored); JDK for Android builds
  is `C:\Program Files\Android\Android Studio\jbr`.
- iOS builds run only on GitHub's macOS runners and are unsigned.
- FreeBSD is not supported by Flutter.
- `gh` CLI (portable) is at `.tooling/bin/gh.exe` and is authenticated for the
  repository owner.

## Known limitations carried forward

- No cloud sync/backup (opt-in design not decided).
- Golden tests are host-dependent and excluded from CI.
- No on-device integration test suite yet.
- Notification preferences screen is an honest empty state until a feature
  actually schedules notifications (Phase 4 prayer times).
