import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raa/core/design/theme/raa_theme.dart';
import 'package:raa/core/design/tokens/raa_colors.dart';
import 'package:raa/core/design/tokens/raa_typography.dart';

void main() {
  group('RaaTheme', () {
    test('light theme uses the ivory canvas and forest primary', () {
      final ThemeData theme = RaaTheme.light();
      expect(theme.brightness, Brightness.light);
      expect(theme.scaffoldBackgroundColor, RaaPalette.warmIvory);
      expect(theme.colorScheme.primary, RaaPalette.forest);
      expect(theme.colorScheme.surface, RaaPalette.white);
      expect(theme.extension<RaaColors>(), isNotNull);
    });

    test('dark theme is dark and keeps the sage accent', () {
      final ThemeData theme = RaaTheme.dark();
      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.brightness, Brightness.dark);
      expect(theme.colorScheme.secondary, RaaPalette.mutedSage);
      expect(theme.extension<RaaColors>(), isNotNull);
    });

    test('typography is IBM Plex Sans Arabic at every role', () {
      final ThemeData theme = RaaTheme.light();
      final Iterable<TextStyle?> styles = <TextStyle?>[
        theme.textTheme.bodyLarge,
        theme.textTheme.titleMedium,
        theme.textTheme.headlineMedium,
        theme.textTheme.labelLarge,
      ];
      for (final TextStyle? style in styles) {
        expect(style?.fontFamily, RaaTypography.fontFamily);
      }
    });
  });
}
