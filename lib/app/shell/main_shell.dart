import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/theme/raa_theme_extension.dart';
import '../../core/platform/raa_platform.dart';

/// Persistent five-destination shell.
///
/// iOS gets a [CupertinoTabBar] with SF-style icons; Android gets a Material 3
/// [NavigationBar]. Each branch keeps its own navigation state.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;

    if (RaaPlatform.isIOS) {
      return GlassScaffold(
        backgroundColor: scheme.surfaceContainerLowest,
        body: navigationShell,
        bottomBar: GlassTabBar.bottom(
          selectedIndex: navigationShell.currentIndex,
          onTabSelected: _goBranch,
          textStyle: context.textTheme.labelSmall,
          unselectedLabelStyle: context.textTheme.labelSmall,
          selectedLabelStyle: context.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          tabs: <GlassTab>[
            GlassTab(
              icon: const Icon(CupertinoIcons.house),
              label: context.l10n.navHome,
            ),
            GlassTab(
              icon: const Icon(CupertinoIcons.book),
              label: context.l10n.navQuran,
            ),
            GlassTab(
              icon: const Icon(CupertinoIcons.book_circle),
              label: context.l10n.navLibrary,
            ),
            GlassTab(
              icon: const Icon(CupertinoIcons.compass),
              label: context.l10n.navDiscover,
            ),
            GlassTab(
              icon: const Icon(CupertinoIcons.ellipsis_circle),
              label: context.l10n.navMore,
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: scheme.outlineVariant, width: 0.5),
          ),
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _goBranch,
          destinations: <Widget>[
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: context.l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              selectedIcon: const Icon(Icons.menu_book),
              label: context.l10n.navQuran,
            ),
            NavigationDestination(
              icon: const Icon(Icons.local_library_outlined),
              selectedIcon: const Icon(Icons.local_library),
              label: context.l10n.navLibrary,
            ),
            NavigationDestination(
              icon: const Icon(Icons.explore_outlined),
              selectedIcon: const Icon(Icons.explore),
              label: context.l10n.navDiscover,
            ),
            NavigationDestination(
              icon: const Icon(Icons.more_horiz),
              label: context.l10n.navMore,
            ),
          ],
        ),
      ),
    );
  }
}
