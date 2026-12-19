import 'package:flutter/foundation.dart';

/// Which native design language the current surface should follow.
enum RaaPlatformTarget { ios, android }

/// Platform detection used by the adaptive layer.
///
/// `debugOverride` exists so widget and golden tests can render both the
/// iOS and Android variants on any host machine.
abstract final class RaaPlatform {
  @visibleForTesting
  static RaaPlatformTarget? debugOverride;

  static RaaPlatformTarget get target {
    final RaaPlatformTarget? override = debugOverride;
    if (override != null) return override;
    return defaultTargetPlatform == TargetPlatform.iOS
        ? RaaPlatformTarget.ios
        : RaaPlatformTarget.android;
  }

  static bool get isIOS => target == RaaPlatformTarget.ios;

  static bool get isAndroid => target == RaaPlatformTarget.android;

  /// Apple platforms that should receive Cupertino-style widgets.
  static bool get isAppleFamily {
    final RaaPlatformTarget? override = debugOverride;
    if (override != null) return override == RaaPlatformTarget.ios;
    return defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }
}
