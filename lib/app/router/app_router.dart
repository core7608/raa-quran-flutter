import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/platform/raa_platform.dart';
import '../../core/settings/settings_controller.dart';
import '../../features/discover/presentation/discover_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/library/presentation/library_screen.dart';
import '../../features/more/presentation/more_screen.dart';
import '../../features/onboarding/presentation/onboarding_flow.dart';
import '../../features/planned/presentation/planned_feature_screen.dart';
import '../../features/profile/presentation/profile_edit_screen.dart';
import '../../features/quran/presentation/quran_screen.dart';
import '../../features/settings/presentation/about_screen.dart';
import '../../features/settings/presentation/accessibility_screen.dart';
import '../../features/settings/presentation/appearance_screen.dart';
import '../../features/settings/presentation/downloads_screen.dart';
import '../../features/settings/presentation/language_screen.dart';
import '../../features/settings/presentation/notifications_screen.dart';
import '../../features/settings/presentation/privacy_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/settings/presentation/sources_screen.dart';
import '../shell/main_shell.dart';
import 'routes.dart';

final GlobalKey<NavigatorState> rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'rootNavigator');

/// Builds the router once and refreshes it when onboarding completes.
final Provider<GoRouter> appRouterProvider = Provider<GoRouter>(
  (Ref ref) {
    final ValueNotifier<int> refresh = ValueNotifier<int>(0);
    ref.onDispose(refresh.dispose);
    ref.listen<bool>(
      settingsProvider.select((s) => s.onboardingCompleted),
      (_, _) => refresh.value++,
    );

    final GoRouter router = GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: Routes.home,
      refreshListenable: refresh,
      redirect: (BuildContext context, GoRouterState state) {
        final bool done = ref.read(settingsProvider).onboardingCompleted;
        final bool onOnboarding =
            state.matchedLocation == Routes.onboarding;
        if (!done) return onOnboarding ? null : Routes.onboarding;
        if (onOnboarding) return Routes.home;
        return null;
      },
      routes: <RouteBase>[
        GoRoute(
          path: Routes.onboarding,
          pageBuilder: (BuildContext context, GoRouterState state) =>
              _page(state, const OnboardingFlow()),
        ),
        StatefulShellRoute.indexedStack(
          builder: (
            BuildContext context,
            GoRouterState state,
            StatefulNavigationShell navigationShell,
          ) =>
              MainShell(navigationShell: navigationShell),
          branches: <StatefulShellBranch>[
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.home,
                  pageBuilder: (BuildContext context, GoRouterState state) =>
                      _page(state, const HomeScreen()),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.quran,
                  pageBuilder: (BuildContext context, GoRouterState state) =>
                      _page(state, const QuranScreen()),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.library,
                  pageBuilder: (BuildContext context, GoRouterState state) =>
                      _page(state, const LibraryScreen()),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.discover,
                  pageBuilder: (BuildContext context, GoRouterState state) =>
                      _page(state, const DiscoverScreen()),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: Routes.more,
                  pageBuilder: (BuildContext context, GoRouterState state) =>
                      _page(state, const MoreScreen()),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: Routes.profile,
          pageBuilder: (BuildContext context, GoRouterState state) =>
              _page(state, const ProfileEditScreen()),
        ),
        GoRoute(
          path: Routes.planned,
          pageBuilder: (BuildContext context, GoRouterState state) =>
              _page(
            state,
            PlannedFeatureScreen(
              featureId: state.pathParameters['feature'] ?? '',
            ),
          ),
        ),
        GoRoute(
          path: Routes.settings,
          pageBuilder: (BuildContext context, GoRouterState state) =>
              _page(state, const SettingsScreen()),
          routes: <RouteBase>[
            GoRoute(
              path: 'appearance',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const AppearanceScreen()),
            ),
            GoRoute(
              path: 'language',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const LanguageScreen()),
            ),
            GoRoute(
              path: 'notifications',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const NotificationsScreen()),
            ),
            GoRoute(
              path: 'accessibility',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const AccessibilityScreen()),
            ),
            GoRoute(
              path: 'downloads',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const DownloadsScreen()),
            ),
            GoRoute(
              path: 'privacy',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const PrivacyScreen()),
            ),
            GoRoute(
              path: 'about',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const AboutScreen()),
            ),
            GoRoute(
              path: 'sources',
              pageBuilder: (BuildContext context, GoRouterState state) =>
                  _page(state, const SourcesScreen()),
            ),
          ],
        ),
      ],
      errorBuilder: (BuildContext context, GoRouterState state) => Scaffold(
        body: Center(child: Text(state.error?.toString() ?? '')),
      ),
    );

    ref.onDispose(router.dispose);
    return router;
  },
  name: 'appRouter',
);

/// iOS gets real Cupertino slide transitions; Android keeps Material's.
Page<void> _page(GoRouterState state, Widget child) {
  if (RaaPlatform.isIOS) {
    return CupertinoPage<void>(key: state.pageKey, child: child);
  }
  return MaterialPage<void>(key: state.pageKey, child: child);
}
