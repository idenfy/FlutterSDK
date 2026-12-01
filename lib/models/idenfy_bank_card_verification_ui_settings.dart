import 'idenfy_color_scheme.dart';
import 'idenfy_logo.dart';

/// Bank card verification settings class
class IdenfyBankCardVerificationUISettings {
  final IdenfyColorScheme? idenfyColorScheme;
  final Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos;

  IdenfyBankCardVerificationUISettings(
      {this.idenfyColorScheme, this.idenfyLogos});

  Map<String, dynamic> toJson() => {
        'idenfyColorScheme': idenfyColorScheme?.toJson(),
        'idenfyLogoSettings': idenfyLogosToJson(idenfyLogos),
      };
}

/// Bank card verification setting builder class
class IdenfyBankCardVerificationUIBuilder {
  IdenfyColorScheme? idenfyColorScheme;
  /// Custom logos by their placement, set with [withLogo]
  Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos;

  IdenfyBankCardVerificationUIBuilder withColorScheme(
      IdenfyColorScheme idenfyColorScheme) {
    this.idenfyColorScheme = idenfyColorScheme;
    return this;
  }

  /// An option to provide a custom logo. Colors from the color scheme are not applied to it.
  /// A specific [placement] overrides the logo set for [IdenfyLogoPlacement.all]
  IdenfyBankCardVerificationUIBuilder withLogo(IdenfyLogo idenfyLogo,
      {IdenfyLogoPlacement placement = IdenfyLogoPlacement.all}) {
    (idenfyLogos ??= {})[placement] = idenfyLogo;
    return this;
  }

  IdenfyBankCardVerificationUISettings build() {
    return IdenfyBankCardVerificationUISettings(
        idenfyColorScheme: idenfyColorScheme, idenfyLogos: idenfyLogos);
  }
}
