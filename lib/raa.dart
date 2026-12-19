/// RAA Kit — the reusable core of the RAA application.
///
/// This library is the stable public surface of the project: the design
/// system, settings persistence and platform helpers. The app's screens,
/// router and database schema are intentionally not exported, so other
/// Flutter applications can depend on RAA and reuse its identity without
/// inheriting its navigation or data model.
///
/// ```dart
/// import 'package:raa/raa.dart';
/// ```
///
/// See `README.md` (section "Public API") for usage examples.
library;

// Design tokens
export 'core/design/tokens/raa_colors.dart';
export 'core/design/tokens/raa_motion.dart';
export 'core/design/tokens/raa_spacing.dart';
export 'core/design/tokens/raa_typography.dart';

// Theme
export 'core/design/theme/raa_theme.dart';
export 'core/design/theme/raa_theme_extension.dart';

// Components
export 'core/design/components/raa_buttons.dart';
export 'core/design/components/raa_card.dart';
export 'core/design/components/raa_list_item.dart';
export 'core/design/components/raa_scaffold.dart';
export 'core/design/components/raa_section_header.dart';
export 'core/design/components/raa_selectable_tile.dart';
export 'core/design/components/raa_sheets.dart';
export 'core/design/components/raa_skeleton.dart';
export 'core/design/components/raa_states.dart';
export 'core/design/components/raa_text_field.dart';

// Localization used by exported components
export 'core/l10n/generated/app_localizations.dart';

// Platform helpers
export 'core/platform/raa_platform.dart';

// Settings
export 'core/settings/app_settings.dart';
export 'core/settings/settings_repository.dart';
export 'core/settings/settings_store.dart';
