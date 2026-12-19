# RAA Test Report

Date: 2026-12-19
Flutter 3.50.3 · Dart 3.14.3 · Windows 11 host · Android SDK 36 · JDK from
Android Studio's bundled JBR.

## Summary

| Check | Command | Result |
| ----- | ------- | ------ |
| Static analysis | `flutter analyze` | ✅ No issues |
| Formatting | `dart format --set-exit-if-changed lib test` | ✅ Clean |
| Unit & widget tests | `flutter test --exclude-tags golden` | ✅ 22/22 |
| Golden screenshots | `flutter test --update-goldens test/goldens` | ✅ 7/7 |
| Web release build | `flutter build web --release` | ✅ Built |
| Android debug APK | `flutter build apk --debug` | ✅ Built |
| Android release APK | `flutter build apk --release` | ✅ Built (58.9 MB, template debug signing) |
| CI (GitHub Actions) | `.github/workflows/ci.yml` | ✅ Green on `main` |
| Multi-platform release pipeline | `.github/workflows/release.yml` (workflow_dispatch) | ✅ All 6 platform jobs succeeded on GitHub runners |

## Test suites

| File | What it verifies |
| ---- | ---------------- |
| `test/core/database/database_dao_test.dart` (10) | Profile single-row updates, favorite toggling and uniqueness, bookmark upsert on the composite key, reading-progress upsert, continue-reading ordering, history trimming, downloads state, preferences round-trip |
| `test/core/design/theme_test.dart` (3) | Light theme canvas/primary, dark theme brightness/accent, IBM Plex Sans Arabic on every text role |
| `test/core/settings/settings_repository_test.dart` (4) | Fresh-install defaults, full round-trip, null locale removal, unknown theme fallback |
| `test/features/profile/profile_repository_test.dart` (2) | Trimmed save returns `Success`, blank name returns `ValidationFailure` without writing |
| `test/features/onboarding/onboarding_flow_test.dart` (2) | Full onboarding walk persists name/gender/flag, Arabic renders RTL |
| `test/raa_kit_test.dart` (2) | Public API barrel renders theme and components, tokens exported |
| `test/widget_test.dart` (1) | First launch redirects to onboarding |
| `test/goldens/screens_golden_test.dart` (7, tagged `golden`) | Onboarding welcome (AR), onboarding identity (iOS), home (AR Android/iOS, EN dark), settings (EN), Quran empty state (AR) |

## Golden screenshots

Stored in `test/goldens/expected/`. They are tagged `golden` and excluded from
CI because text rasterization differs across host platforms. Regenerate on
your machine with:

```bash
flutter test --update-goldens test/goldens
```

## CI

- `ci.yml` runs format, analyze and tests on every push to `main` and on pull
  requests (goldens excluded).
- `release.yml` builds Android (APK/AAB), unsigned iOS, macOS, Linux, Windows
  and Web on matching GitHub-hosted runners and publishes a GitHub Release on
  `v*` tags. A dispatched run has already completed successfully for all six
  platforms; no release has been tagged yet.

## Known limitations

- **iOS cannot be built on this Windows host.** The unsigned iOS build runs on
  GitHub's macOS runners; distribution still requires macOS, Xcode and Apple
  signing credentials.
- **No on-device integration tests yet.** Widget tests run on the host;
  `integration_test` flows on a real Android/iOS device are planned.
- **Golden tests are host-dependent** and intentionally excluded from CI.
- **Glass shader performance on low-end Android** needs profiling on real
  devices; the package degrades quality automatically.
- No cloud sync/backup by design.
