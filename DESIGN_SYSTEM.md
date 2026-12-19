# RAA Design System

> Modern native · minimal · airy · elegant

This document is the single source of truth for RAA's visual language. Every
token below exists in code under `lib/core/design/` and is exported through
`package:raa/raa.dart` for reuse by other applications.

---

## 1. Philosophy

- **Native first.** iOS uses Cupertino conventions (navigation bars, tab bars,
  sheets, page transitions) with selective Liquid Glass. Android uses
  Material 3 adapted to RAA's identity. Each platform should feel like it
  belongs there.
- **Airy.** Generous whitespace, one idea per section, no overcrowded screens.
- **Quiet depth.** No heavy shadows or decorative gradients. Hierarchy comes
  from type scale, spacing, tone and hairline borders.
- **Honest.** No fake content, no simulated features. Empty states are designed,
  never invented.

## 2. Color

Approved palette:

| Token          | Hex       | Role |
| -------------- | --------- | ---- |
| Warm Ivory     | `#F5F4EE` | Light canvas |
| Soft Sage      | `#DDE1D4` | Containers, selection |
| Muted Sage     | `#A8B19F` | Secondary accent |
| Forest         | `#344238` | Primary action, brand |
| Charcoal       | `#242923` | Primary text |
| White          | `#FFFFFF` | Cards and surfaces |

Derived tones (documented, not brand colors): `deepForest #232C26`,
`night #171B18` (dark canvas), `stone #6E746C` (secondary text), `clay #9B4D3F`
(errors), `amber #9A6B2F` (warnings), `moss #4C6B50` (success).

Rules:

- Light mode is the default. Dark mode mirrors the palette around deep forest.
- Never place text directly on photography without the legibility gradient.
- Errors use the muted clay tone, never saturated red.

Material roles are mapped in `RaaPalette.lightScheme` / `darkScheme`; brand
colors outside the Material scheme are available via `RaaColors`
(a `ThemeExtension`) as `context.raaColors`.

## 3. Typography

Primary typeface: **IBM Plex Sans Arabic** (SIL OFL 1.1), bundled in
`assets/fonts/`. Its Latin glyphs are IBM Plex Sans by design, so it also serves
as the Latin fallback. Four weights are bundled: 400, 500, 600, 700.

| Role | Size | Weight | Height |
| ---- | ---- | ------ | ------ |
| displayLarge | 40 | 600 | 1.30 |
| displayMedium | 34 | 600 | 1.30 |
| displaySmall | 28 | 600 | 1.35 |
| headlineLarge | 26 | 600 | 1.40 |
| headlineMedium | 24 | 600 | 1.40 |
| headlineSmall | 22 | 600 | 1.45 |
| titleLarge | 20 | 600 | 1.45 |
| titleMedium | 17 | 600 | 1.50 |
| titleSmall | 15 | 600 | 1.50 |
| bodyLarge | 17 | 400 | 1.60 |
| bodyMedium | 15 | 400 | 1.60 |
| bodySmall | 13 | 400 | 1.55 |
| labelLarge | 15 | 500 | 1.40 |
| labelMedium | 13 | 500 | 1.40 |
| labelSmall | 11 | 500 | 1.40 |

Rules:

- No letter-spacing on Arabic.
- Quranic text never uses the interface font. A separately verified Uthmani
  Quran font will be bundled in Phase 2 with its own license documentation.
- Text scale: the app multiplies the user's system scale by an in-app factor
  (0.8–1.5) set in Accessibility settings.

## 4. Spacing

4-point grid: `4, 8, 12, 16, 20, 24, 32, 40, 48, 64`
(`RaaSpacing.xxs … giant`). Screen padding is 16; the gap between major
sections is 32.

## 5. Shape

| Token | Value | Use |
| ----- | ----- | --- |
| xs | 10 | small chips |
| sm | 14 | inputs inside cards, list selection |
| md | 18 | fields, tiles |
| lg | 26 | cards |
| xl | 32 | dialogs, brand mark |
| xxl | 36 | sheets, onboarding mark |
| pill | 999 | buttons, progress, dots |

## 6. Elevation & borders

- Cards: flat surface + 1px `outlineVariant` hairline. No shadow.
- Sheets and dialogs: surface + shape; shadow only as the platform default.
- Navigation chrome: 0.5px top border.

## 7. Motion

`RaaMotion`: fast 150 ms, base 250 ms, slow 400 ms.
Curves: `standard` = easeOutCubic, `emphasized` = easeOutQuint,
`inOut` = easeInOutCubic.

Rules: motion explains a change (page, selection, state), never decorates.
Every animated widget must honor `MediaQuery.disableAnimationsOf(context)`
(exposed as `context.reduceMotion`).

## 8. Iconography

- iOS: `CupertinoIcons` (SF-style) for navigation.
- Android: Material Symbols/rounded icons.
- Sizes: 18 / 22 / 26 (`RaaSizes.iconSm/icon/iconLg`).
- Every icon-only control carries a semantic label.

## 9. Components

All components live in `lib/core/design/components/`:

| Component | Purpose |
| --------- | ------- |
| `RaaScaffold` | Adaptive page scaffold: Cupertino nav bar on iOS, AppBar on Android |
| `RaaCard` / `RaaImageCard` | Flat content card; image-backed card with legibility gradient |
| `RaaSectionHeader` | Section title with optional action |
| `RaaPrimaryButton` / `RaaSecondaryButton` | Filled / outlined actions |
| `RaaIconButton` | 44pt icon action |
| `RaaTextField` / `RaaSearchField` | Inputs with RAA decoration |
| `RaaListItem` | Settings-style row with icon, subtitle, chevron |
| `RaaSelectableTile` | Single-choice row used by theme/language pickers |
| `RaaEmptyState` / `RaaErrorState` | Designed states with optional actions |
| `RaaSkeleton` / `RaaSkeletonListTile` | Loading placeholders |
| `RaaSheetHeader`, `showRaaSheet`, `showRaaConfirmDialog` | Modal surfaces |

## 10. Adaptive strategy

| Surface | iOS | Android |
| ------- | --- | ------- |
| Page | `GlassScaffold` + `GlassAppBar` | `GlassScaffold` + `GlassAppBar` |
| Tabs | `GlassTabBar` | `GlassTabBar` |
| Route transition | `CupertinoPage` slide | Material page |
| Glass | `liquid_glass_widgets` on all controls | `liquid_glass_widgets` on all controls |
| Buttons | Glass pill buttons | Glass pill buttons |

Both platforms share the Liquid Glass control layer (project owner's
direction). The platform difference remains in the icon set, page
transitions, and the Material/Cupertino content widgets. Where a device cannot
run the glass shaders, the package falls back to frosted surfaces
automatically.

## 11. RTL

Arabic is first class. Layouts use directional widgets
(`EdgeInsetsDirectional`, `PositionedDirectional`, `start/end`) so flipping the
locale mirrors the UI correctly. English remains LTR with the same components.

## 12. Accessibility

- Minimum tap target 44pt.
- All controls have localized semantic labels.
- Text scale is honored up to 150% without clipping (screens use scrollable
  layouts).
- Contrast: charcoal on ivory and forest on white pass WCAG AA for body text.
