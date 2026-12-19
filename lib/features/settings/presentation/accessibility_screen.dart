import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_list_item.dart';
import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';
import '../../../core/platform/raa_platform.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/settings/settings_controller.dart';

/// Text size and motion preferences.
class AccessibilityScreen extends ConsumerStatefulWidget {
  const AccessibilityScreen({super.key});

  @override
  ConsumerState<AccessibilityScreen> createState() =>
      _AccessibilityScreenState();
}

class _AccessibilityScreenState extends ConsumerState<AccessibilityScreen> {
  double? _previewScale;

  @override
  Widget build(BuildContext context) {
    final AppSettings settings = ref.watch(settingsProvider);
    final SettingsNotifier notifier = ref.read(settingsProvider.notifier);
    final double scale = _previewScale ?? settings.textScale;
    final ColorScheme scheme = context.colorScheme;

    return RaaScaffold(
      title: context.l10n.accessibilityTitle,
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.md),
        children: <Widget>[
          Text(
            context.l10n.accessibilityTextScale,
            style: context.textTheme.titleMedium,
          ),
          const SizedBox(height: RaaSpacing.xxs),
          Text(
            context.l10n.accessibilityTextScaleHint,
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: RaaSpacing.sm),
          Row(
            children: <Widget>[
              Expanded(
                child: RaaPlatform.isIOS
                    ? CupertinoSlider(
                        value: scale,
                        min: 0.8,
                        max: 1.5,
                        divisions: 14,
                        activeColor: scheme.primary,
                        onChanged: (double value) =>
                            setState(() => _previewScale = value),
                        onChangeEnd: (double value) {
                          notifier.setTextScale(value);
                          setState(() => _previewScale = null);
                        },
                      )
                    : Slider(
                        value: scale,
                        min: 0.8,
                        max: 1.5,
                        divisions: 14,
                        onChanged: (double value) =>
                            setState(() => _previewScale = value),
                        onChangeEnd: (double value) {
                          notifier.setTextScale(value);
                          setState(() => _previewScale = null);
                        },
                      ),
              ),
              SizedBox(
                width: 48,
                child: Text(
                  '${(scale * 100).round()}%',
                  textAlign: TextAlign.end,
                  style: context.textTheme.labelLarge,
                ),
              ),
            ],
          ),
          const Divider(height: RaaSpacing.xxl),
          RaaListItem(
            title: context.l10n.accessibilityReduceMotion,
            subtitle: context.l10n.accessibilityReduceMotionBody,
            leadingIcon: Icons.motion_photos_off_outlined,
          ),
        ],
      ),
    );
  }
}
