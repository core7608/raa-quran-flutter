import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../platform/raa_platform.dart';
import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// Adaptive page scaffold.
///
/// On iOS it renders a Liquid Glass [GlassScaffold] with a [GlassAppBar]
/// (iOS 26/27 style); on Android a Material 3 [Scaffold] with an [AppBar].
/// Keeping this in one place is what lets every screen feel native on both
/// platforms.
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

    if (RaaPlatform.isIOS) {
      return GlassScaffold(
        backgroundColor: scheme.surfaceContainerLowest,
        body: content,
        appBar: title == null
            ? null
            : GlassAppBar(
                title: Text(title!),
                leading: showBackButton && canPop
                    ? CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size.square(RaaSizes.minTapTarget),
                        onPressed: () => Navigator.of(context).maybePop(),
                        child: Icon(
                          context.isRtl
                              ? CupertinoIcons.forward
                              : CupertinoIcons.back,
                          size: RaaSizes.icon,
                        ),
                      )
                    : null,
                actions: trailing == null ? null : <Widget>[trailing!],
              ),
      );
    }

    return Scaffold(
      appBar: title == null
          ? null
          : AppBar(
              title: Text(title!),
              actions: trailing == null
                  ? null
                  : <Widget>[trailing!, const SizedBox(width: 8)],
            ),
      body: SafeArea(top: title == null, bottom: false, child: content),
    );
  }
}
