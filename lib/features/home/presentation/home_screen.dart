import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router/routes.dart';
import '../../../core/database/app_database.dart';
import '../../../core/design/components/raa_buttons.dart';
import '../../../core/design/components/raa_card.dart';
import '../../../core/design/components/raa_list_item.dart';
import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_section_header.dart';
import '../../../core/design/components/raa_skeleton.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';
import '../../profile/domain/profile.dart';
import '../../profile/presentation/profile_providers.dart';
import 'home_providers.dart';

/// Personalized home: greeting, date, continue reading, quick access and
/// recently opened content. Sections without real data show designed empty
/// states instead of invented content.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<Profile?> profile = ref.watch(profileProvider);
    final AsyncValue<ReadingProgressEntry?> progress = ref.watch(
      latestReadingProgressProvider,
    );
    final List<ReadingHistoryEntry> history =
        ref.watch(recentReadingHistoryProvider).value ??
        const <ReadingHistoryEntry>[];

    final DateTime now = DateTime.now();
    final String localeTag = Localizations.localeOf(context).toLanguageTag();
    final String dateText = DateFormat.yMMMMEEEEd(localeTag).format(now);

    return RaaScaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          _HomeHero(
            greeting: profile.isLoading
                ? null
                : _greeting(context, now.hour, profile.value?.name ?? ''),
            dateText: dateText,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              RaaSpacing.md,
              RaaSpacing.lg,
              RaaSpacing.md,
              RaaSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                RaaSectionHeader(context.l10n.homeContinueReading),
                _ContinueReadingCard(progress: progress),
                const SizedBox(height: RaaSpacing.xl),
                RaaSectionHeader(context.l10n.homeQuickAccess),
                const _QuickAccessGrid(),
                if (history.isNotEmpty) ...<Widget>[
                  const SizedBox(height: RaaSpacing.xl),
                  RaaSectionHeader(context.l10n.homeRecentlyOpened),
                  for (final ReadingHistoryEntry entry in history.take(3))
                    RaaCard(
                      margin: const EdgeInsets.only(bottom: RaaSpacing.xs),
                      padding: EdgeInsets.zero,
                      child: RaaListItem(
                        title: entry.contentId,
                        subtitle: DateFormat.yMMMd(localeTag)
                            .format(entry.openedAt),
                        leadingIcon: Icons.history,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _greeting(BuildContext context, int hour, String name) {
    if (hour < 12) return context.l10n.homeGreetingMorning(name);
    if (hour < 18) return context.l10n.homeGreetingAfternoon(name);
    return context.l10n.homeGreetingEvening(name);
  }
}

/// Full-bleed atmospheric header: the botanical image is part of the page,
/// fading into the background instead of sitting inside a card.
class _HomeHero extends StatelessWidget {
  const _HomeHero({required this.greeting, required this.dateText});

  /// Null while the profile is loading.
  final String? greeting;
  final String dateText;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final bool isRtl = context.isRtl;
    final bool isDark = context.isDark;
    final Color canvas = scheme.surfaceContainerLowest;

    return SizedBox(
      height: 188,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Transform.flip(
            flipX: !isRtl,
            child: Image.asset(
              'assets/images/hero-botanical.webp',
              fit: BoxFit.cover,
              alignment: Alignment.topLeft,
              excludeFromSemantics: true,
            ),
          ),
          if (isDark) ColoredBox(color: canvas.withValues(alpha: 0.45)),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[
                  canvas.withValues(alpha: 0),
                  canvas.withValues(alpha: 0),
                  canvas,
                ],
                stops: const <double>[0, 0.52, 1],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: isRtl ? Alignment.centerRight : Alignment.centerLeft,
                end: isRtl ? Alignment.centerLeft : Alignment.centerRight,
                colors: <Color>[
                  canvas.withValues(alpha: 0.82),
                  canvas.withValues(alpha: 0.38),
                  canvas.withValues(alpha: 0),
                ],
                stops: const <double>[0, 0.52, 0.82],
              ),
            ),
          ),
          PositionedDirectional(
            top: RaaSpacing.xxs,
            end: RaaSpacing.xxs,
            child: RaaIconButton(
              icon: Icons.settings_outlined,
              semanticLabel: context.l10n.settingsTitle,
              onPressed: () => context.push(Routes.settings),
            ),
          ),
          PositionedDirectional(
            start: RaaSpacing.lg,
            end: RaaSpacing.lg,
            bottom: RaaSpacing.md,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (greeting == null)
                  const RaaSkeleton(width: 180, height: 26)
                else
                  Text(greeting!, style: context.textTheme.headlineSmall),
                const SizedBox(height: RaaSpacing.xxs),
                Text(
                  dateText,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContinueReadingCard extends StatelessWidget {
  const _ContinueReadingCard({required this.progress});

  final AsyncValue<ReadingProgressEntry?> progress;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return progress.when(
      loading: () => const RaaCard(
        child: Row(
          children: <Widget>[
            RaaSkeleton(
              width: 44,
              height: 44,
              borderRadius: BorderRadius.all(Radius.circular(RaaRadii.md)),
            ),
            SizedBox(width: RaaSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  RaaSkeleton(width: 140),
                  SizedBox(height: RaaSpacing.xs),
                  RaaSkeleton(width: 90, height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
      error: (Object error, StackTrace stack) => RaaCard(
        child: Text(
          context.l10n.errorGenericBody,
          style: context.textTheme.bodyMedium?.copyWith(color: scheme.error),
        ),
      ),
      data: (ReadingProgressEntry? entry) {
        if (entry == null) {
          return RaaCard(
            child: Row(
              children: <Widget>[
                _Medallion(icon: Icons.bookmark_border),
                const SizedBox(width: RaaSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        context.l10n.homeContinueReadingEmptyTitle,
                        style: context.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.homeContinueReadingEmptyBody,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        return RaaCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  _Medallion(icon: Icons.menu_book_outlined),
                  const SizedBox(width: RaaSpacing.sm),
                  Expanded(
                    child: Text(
                      entry.contentId,
                      style: context.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '${(entry.fraction * 100).round()}%',
                    style: context.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: RaaSpacing.sm),
              ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(RaaRadii.pill),
                ),
                child: LinearProgressIndicator(
                  value: entry.fraction <= 0 ? null : entry.fraction,
                  minHeight: 4,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Medallion extends StatelessWidget {
  const _Medallion({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: const BorderRadius.all(Radius.circular(RaaRadii.md)),
      ),
      child: Icon(icon, size: 22, color: scheme.primary),
    );
  }
}

class _QuickItem {
  const _QuickItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

class _QuickAccessGrid extends StatelessWidget {
  const _QuickAccessGrid();

  @override
  Widget build(BuildContext context) {
    final List<_QuickItem> items = <_QuickItem>[
      _QuickItem(
        icon: Icons.menu_book_outlined,
        label: context.l10n.quickQuran,
        onTap: () => context.go(Routes.quran),
      ),
      _QuickItem(
        icon: Icons.headphones_outlined,
        label: context.l10n.quickListen,
        onTap: () => context.push(Routes.plannedFor('listen')),
      ),
      _QuickItem(
        icon: Icons.schedule_outlined,
        label: context.l10n.quickPrayerTimes,
        onTap: () => context.push(Routes.plannedFor('prayer-times')),
      ),
      _QuickItem(
        icon: Icons.explore_outlined,
        label: context.l10n.quickQibla,
        onTap: () => context.push(Routes.plannedFor('qibla')),
      ),
      _QuickItem(
        icon: Icons.local_library_outlined,
        label: context.l10n.quickLibrary,
        onTap: () => context.go(Routes.library),
      ),
      _QuickItem(
        icon: Icons.explore,
        label: context.l10n.quickDiscover,
        onTap: () => context.go(Routes.discover),
      ),
    ];

    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: RaaSpacing.sm,
      crossAxisSpacing: RaaSpacing.sm,
      childAspectRatio: 1.05,
      children: items.map((_QuickItem item) => _QuickTile(item: item)).toList(),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.item});

  final _QuickItem item;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(RaaRadii.md)),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: item.onTap,
        child: Padding(
          padding: const EdgeInsets.all(RaaSpacing.xs),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, size: 20, color: scheme.primary),
              ),
              const SizedBox(height: RaaSpacing.xs),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
