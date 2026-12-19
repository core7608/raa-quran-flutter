import 'package:material_ui/material_ui.dart';

import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// Settings-style row with a leading icon, optional subtitle, trailing
/// widget and an optional chevron.
class RaaListItem extends StatelessWidget {
  const RaaListItem({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.trailing,
    this.onTap,
    this.showChevron = false,
    this.leadingColor,
  });

  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showChevron;
  final Color? leadingColor;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final bool isRtl = context.isRtl;
    return ListTile(
      onTap: onTap,
      leading: leadingIcon == null
          ? null
          : Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh,
                borderRadius: const BorderRadius.all(
                  Radius.circular(RaaRadii.sm),
                ),
              ),
              child: Icon(
                leadingIcon,
                size: 19,
                color: leadingColor ?? scheme.onSurfaceVariant,
              ),
            ),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing:
          trailing ??
          (showChevron
              ? Icon(
                  isRtl ? Icons.chevron_left : Icons.chevron_right,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                )
              : null),
    );
  }
}
