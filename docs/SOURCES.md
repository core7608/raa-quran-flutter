# Sources, Licenses and Attribution

RAA's rule is simple: **no religious content is included unless its source is
documented and verified.** This file records every source and license used by
the project.

---

## 1. Content integrity policy

For every religious content source (Quran text, Mushaf pages, translations,
tafsir, hadith, adhkar, supplications, Names of Allah) the project must
document:

1. **Provider** (publisher or repository)
2. **Source version** (release, commit or edition)
3. **License** (with its terms for redistribution)
4. **Attribution** (exact credit line required)
5. **Update method** (how content is refreshed and validated)

Content without all five entries is not shipped. No Quranic text, hadith,
scholarly claim or reference is ever written from memory or generated.

## 2. Included in Phase 1

### Fonts

| Asset | Provider | License | Attribution |
| ----- | -------- | ------- | ----------- |
| IBM Plex Sans Arabic (Regular, Medium, SemiBold, Bold) | IBM Corp. via Google Fonts repository | SIL Open Font License 1.1 | "IBM Plex Sans Arabic © IBM Corp., licensed under the SIL Open Font License 1.1." |

The Quranic Uthmani font is **not yet included**. It will be added in Phase 2
with its own verified license entry, and the interface font will never be used
for Quranic text.

### Interface imagery

| Asset | Provider | License | Attribution |
| ----- | -------- | ------- | ----------- |
| 7 interface images (`hero-botanical`, `ayah-misty-mountains`, `mushaf-cover`, `listen-leaves`, `library-arch`, `discover-paper`, `onboarding-dawn`) in `assets/images/` | RAA v11 previous project, supplied by the project owner | Project-owned asset set — final redistribution terms to be confirmed before store release | "RAA project imagery, carried over from the RAA v11 source bundle." |
| 50 book covers in `assets/books/covers/` | Same source bundle | Same caveat; covers may carry publisher artwork rights and must be reviewed before distribution | Same attribution |

These images are used as atmospheric backdrops only; they are never used to
represent religious content.

### Software

| Package | Version | License |
| ------- | ------- | ------- |
| Flutter / Dart SDK | 3.50.3 / 3.14.3 | BSD-3-Clause |
| flutter_riverpod | 3.5.0 | MIT |
| go_router | 18.2.1 | BSD-3-Clause |
| drift / drift_flutter / drift_dev | 2.36.0 / 0.3.1 / 2.36.0 | MIT |
| shared_preferences | 2.5.6 | BSD-3-Clause |
| intl | 0.20.3 | BSD-3-Clause |
| cupertino_ui | 1.1.8 | BSD-3-Clause |
| cupertino_icons | 1.0.9 | MIT |
| material_ui | 1.1.0 | BSD-3-Clause |
| liquid_glass_widgets | 1.31.0 | MIT |
| sqlite3 (via drift native assets) | 3.9.3 | MIT |

`pubspec.lock` is the authoritative dependency inventory.

## 3. Pending sources (Phase 2+)

These must be verified and documented before their content is added:

- Quran Arabic text (Uthmani) and page SVG/JSON interaction data
- Quran translations
- Tafsir works
- Reciter audio and timing metadata
- Hadith collections and Islamic books (library catalog)
- Adhkar, supplications and Names of Allah references

Each entry will be added to the table above with provider, version, license,
attribution and update method.
