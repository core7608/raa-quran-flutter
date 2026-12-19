import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../platform/raa_platform.dart';
import '../tokens/raa_colors.dart';

/// Short accessors for the design system from a [BuildContext].
extension RaaBuildContext on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  RaaColors get raaColors =>
      Theme.of(this).extension<RaaColors>() ?? RaaColors.light;

  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  bool get isIOS => RaaPlatform.isIOS;

  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;

  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);
}
