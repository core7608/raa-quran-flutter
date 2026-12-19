import 'package:material_ui/material_ui.dart';

import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// A selectable settings row used by theme/language pickers.
class RaaSelectableTile extends StatelessWidget {
  const RaaSelectableTile({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.leadingIcon,
  });

  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: RaaSpacing.xs),
      child: ListTile(
        onTap: onTap,
        selected: selected,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(RaaRadii.md)),
        ),
        selectedTileColor: scheme.primaryContainer.withValues(alpha: 0.45),
        tileColor: scheme.surface,
        leading: leadingIcon == null
            ? null
            : Icon(
                leadingIcon,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: selected
            ? Icon(Icons.check_circle, color: scheme.primary, size: 22)
            : null,
      ),
    );
  }
}
