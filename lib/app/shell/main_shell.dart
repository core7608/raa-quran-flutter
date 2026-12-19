import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/theme/raa_theme_extension.dart';
import '../../core/platform/raa_platform.dart';

/// Persistent five-destination shell with a Liquid Glass tab bar on every
/// platform. Only the icon set follows the platform's native language.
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
    final bool isIOS = RaaPlatform.isIOS;

    return GlassScaffold(
      backgroundColor: scheme.surfaceContainerLowest,
      body: navigationShell,
      bottomBar: GlassTabBar.bottom(
        selectedIndex: navigationShell.currentIndex,
        onTabSelected: _goBranch,
        selectedIconColor: scheme.primary,
        unselectedIconColor: scheme.onSurfaceVariant,
        selectedLabelColor: scheme.primary,
        unselectedLabelColor: scheme.onSurfaceVariant,
        interactionGlowColor: scheme.primary.withValues(alpha: 0.25),
        textStyle: context.textTheme.labelSmall,
        unselectedLabelStyle: context.textTheme.labelSmall,
        selectedLabelStyle: context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        tabs: <GlassTab>[
          GlassTab(
            icon: Icon(isIOS ? CupertinoIcons.house : Icons.home_outlined),
            label: context.l10n.navHome,
          ),
          GlassTab(
            icon: Icon(isIOS ? CupertinoIcons.book : Icons.menu_book_outlined),
            label: context.l10n.navQuran,
          ),
          GlassTab(
            icon: Icon(
              isIOS ? CupertinoIcons.book_circle : Icons.local_library_outlined,
            ),
            label: context.l10n.navLibrary,
          ),
          GlassTab(
            icon: Icon(isIOS ? CupertinoIcons.compass : Icons.explore_outlined),
            label: context.l10n.navDiscover,
          ),
          GlassTab(
            icon: Icon(
              isIOS ? CupertinoIcons.ellipsis_circle : Icons.more_horiz,
            ),
            label: context.l10n.navMore,
          ),
        ],
      ),
    );
  }
}
