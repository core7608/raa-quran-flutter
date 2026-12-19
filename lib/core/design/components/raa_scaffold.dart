import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../platform/raa_platform.dart';
import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// Page scaffold using Liquid Glass chrome on every platform, with
/// platform-appropriate leading controls.
class RaaScaffold extends StatelessWidget {
  const RaaScaffold({
    super.key,
    this.title,
    required this.body,
    this.trailing,
    this.showBackButton = true,
    this.bottomBar,
  });

  final String? title;
  final Widget body;
  final Widget? trailing;
  final bool showBackButton;
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;
    final Widget content = bottomBar == null
        ? body
        : Column(
            children: <Widget>[
              Expanded(child: body),
              bottomBar!,
            ],
          );

    return GlassScaffold(
      backgroundColor: scheme.surfaceContainerLowest,
      body: Material(type: MaterialType.transparency, child: content),
      appBar: title == null
          ? null
          : GlassAppBar(
              title: Text(title!, style: context.textTheme.titleMedium),
              leading: showBackButton && canPop
                  ? _LeadingBackButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                    )
                  : null,
              actions: trailing == null ? null : <Widget>[trailing!],
            ),
    );
  }
}

class _LeadingBackButton extends StatelessWidget {
  const _LeadingBackButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = context.colorScheme.onSurface;
    if (RaaPlatform.isIOS) {
      return CupertinoButton(
        padding: EdgeInsets.zero,
        minimumSize: const Size.square(RaaSizes.minTapTarget),
        onPressed: onPressed,
        child: Icon(
          context.isRtl ? CupertinoIcons.forward : CupertinoIcons.back,
          size: RaaSizes.icon,
          color: iconColor,
        ),
      );
    }
    return IconButton(
      onPressed: onPressed,
      iconSize: RaaSizes.icon,
      color: iconColor,
      icon: Icon(context.isRtl ? Icons.arrow_forward : Icons.arrow_back),
    );
  }
}
