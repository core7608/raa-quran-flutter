import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../core/design/theme/raa_theme.dart';
import '../core/l10n/generated/app_localizations.dart';
import '../core/platform/raa_platform.dart';
import '../core/settings/app_settings.dart';
import '../core/settings/settings_controller.dart';
import 'router/app_router.dart';

/// Root widget: theme, locale and router are all driven by Riverpod state.
class RaaApp extends ConsumerWidget {
  const RaaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppSettings settings = ref.watch(settingsProvider);
    return MaterialApp.router(
      onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context).appName,
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(appRouterProvider),
      theme: RaaTheme.light(),
      darkTheme: RaaTheme.dark(),
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (BuildContext context, Widget? child) {
        return _AppEnvironment(
          settings: settings,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}

/// Applies the user's text scale on top of the system scale and installs a
/// Cupertino theme on Apple platforms so native widgets follow RAA colors.
class _AppEnvironment extends StatelessWidget {
  const _AppEnvironment({required this.settings, required this.child});

  final AppSettings settings;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    final TextScaler systemScaler = media.textScaler;
    final TextScaler scaler = settings.textScale == 1.0
        ? systemScaler
        : TextScaler.linear(systemScaler.scale(1) * settings.textScale);

    Widget result = MediaQuery(
      data: media.copyWith(textScaler: scaler),
      child: child,
    );

    if (RaaPlatform.isAppleFamily) {
      final ThemeData theme = Theme.of(context);
      final ColorScheme scheme = theme.colorScheme;
      final TextTheme text = theme.textTheme;
      result = CupertinoTheme(
        data: CupertinoThemeData(
          brightness: theme.brightness,
          primaryColor: scheme.primary,
          barBackgroundColor: scheme.surface,
          scaffoldBackgroundColor: scheme.surfaceContainerLowest,
          textTheme: CupertinoTextThemeData(
            textStyle: text.bodyMedium,
            actionTextStyle: text.bodyMedium,
            navTitleTextStyle: text.titleMedium,
            navLargeTitleTextStyle: text.displaySmall,
            tabLabelTextStyle: text.labelSmall,
          ),
        ),
        child: result,
      );
      // iOS 26/27 Liquid Glass theme for the glass widgets used on iOS only.
      result = LiquidGlassWidgets.wrap(
        theme: const GlassThemeData.ios27(),
        brightnessResolver: Theme.maybeBrightnessOf,
        child: result,
      );
    }

    return result;
  }
}
