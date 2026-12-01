import 'idenfy_color_scheme.dart';
import 'idenfy_logo.dart';

/// Face authentication settings class
class IdenfyFaceAuthUISettings {
  final bool isLanguageSelectionNeeded;
  final bool skipOnBoardingView;
  final IdenfyColorScheme? idenfyColorScheme;
  final Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos;

  IdenfyFaceAuthUISettings(
      {this.isLanguageSelectionNeeded = true,
      this.skipOnBoardingView = false,
      this.idenfyColorScheme,
      this.idenfyLogos});

  Map<String, dynamic> toJson() => {
        'isLanguageSelectionNeeded': isLanguageSelectionNeeded,
        'skipOnBoardingView': skipOnBoardingView,
        'idenfyColorScheme': idenfyColorScheme?.toJson(),
        'idenfyLogoSettings': idenfyLogosToJson(idenfyLogos),
      };
}

/// Face authentication setting builder class
class IdenfyFaceAuthUIBuilder {
  bool isLanguageSelectionNeeded = true;
  bool skipOnBoardingView = false;
  IdenfyColorScheme? idenfyColorScheme;
  /// Custom logos by their placement, set with [withLogo]
  Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos;

  IdenfyFaceAuthUIBuilder withLanguageSelection(
      bool isLanguageSelectionNeeded) {
    this.isLanguageSelectionNeeded = isLanguageSelectionNeeded;
    return this;
  }

  IdenfyFaceAuthUIBuilder withOnBoardingView(bool isOnBoardingViewNeeded) {
    this.skipOnBoardingView = !isOnBoardingViewNeeded;
    return this;
  }

  IdenfyFaceAuthUIBuilder withColorScheme(IdenfyColorScheme idenfyColorScheme) {
    this.idenfyColorScheme = idenfyColorScheme;
    return this;
  }

  /// An option to provide a custom logo. Colors from the color scheme are not applied to it.
  /// A specific [placement] overrides the logo set for [IdenfyLogoPlacement.all]
  IdenfyFaceAuthUIBuilder withLogo(IdenfyLogo idenfyLogo,
      {IdenfyLogoPlacement placement = IdenfyLogoPlacement.all}) {
    (idenfyLogos ??= {})[placement] = idenfyLogo;
    return this;
  }

  IdenfyFaceAuthUISettings build() {
    IdenfyFaceAuthUISettings idenfyFaceAuthUISettingsV2 =
        IdenfyFaceAuthUISettings(
            isLanguageSelectionNeeded: isLanguageSelectionNeeded,
            skipOnBoardingView: skipOnBoardingView,
            idenfyColorScheme: idenfyColorScheme,
            idenfyLogos: idenfyLogos);
    return idenfyFaceAuthUISettingsV2;
  }
}
