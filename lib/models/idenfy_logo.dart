import 'dart:ui';

/// Defines where a custom logo is shown
enum IdenfyLogoPlacement {
  /// Used for every placement that has no specific logo set
  all,

  /// The logo in the toolbar of every screen that shows one
  toolbar,

  /// The branding image of the 3D liveness screens.
  /// On Android tint and alpha are not supported here
  liveness,

  /// The large icon in the centre of the splash screen
  splash
}

/// A custom logo. Colors from the SDK color scheme are never applied to it,
/// only its own [tint] is used.
class IdenfyLogo {
  /// Name of the native image, without a file extension.
  ///
  /// Android: a drawable (or mipmap) resource of the app, e.g. `your_logo`
  /// for `android/app/src/main/res/drawable/your_logo.png`.
  ///
  /// iOS: an image in the app bundle or asset catalog, loaded with
  /// `UIImage(named:)`.
  final String imageName;

  /// Optional color applied on top of the logo
  final Color? tint;

  /// Optional opacity from 0 to 1
  final double? alpha;

  /// Optional width for toolbar and splash, in dp on Android and points on iOS.
  /// When not set, the default size of the view is kept
  final double? width;

  /// Optional height for toolbar and splash, in dp on Android and points on iOS.
  /// When not set, the default size of the view is kept
  final double? height;

  IdenfyLogo(this.imageName, {this.tint, this.alpha, this.width, this.height});

  Map<String, dynamic> toJson() => {
        'imageName': imageName,
        // ignore: deprecated_member_use
        'tint': tint?.value,
        'alpha': alpha,
        'width': width,
        'height': height,
      };
}

/// Serializes logos by their placement for the platform channel
Map<String, dynamic>? idenfyLogosToJson(
    Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos) {
  if (idenfyLogos == null || idenfyLogos.isEmpty) return null;
  return idenfyLogos
      .map((placement, logo) => MapEntry(placement.name, logo.toJson()));
}
