import 'document_camera_frame_visibility.dart';
import 'idenfy_color_scheme.dart';
import 'idenfy_document_selection_type.dart';
import 'idenfy_identification_results_ui_settings.dart';
import 'idenfy_instructions_enum.dart';
import 'idenfy_logo.dart';
import 'idenfy_onboarding_view_type.dart';
import 'immediate_redirect_enum.dart';

/// Idenfy UI settings class
class IdenfyUISettings {
  final bool? isAdditionalSupportEnabled;
  final IdenfyOnBoardingViewType? idenfyOnBoardingViewType;
  final IdenfyDocumentSelectionType? idenfyDocumentSelectionType;
  final bool? isLanguageSelectionNeeded;
  final IdenfyInstructionsEnum? idenfyInstructionsEnum;
  final IdenfyIdentificationResultsUISettingsV2?
      idenfyIdentificationResultsUISettingsV2;
  final ImmediateRedirectEnum? immediateRedirectEnum;
  final bool? mismatchTagsAlert;
  final DocumentCameraFrameVisibility? documentCameraFrameVisibility;
  final bool? withCountryAndDocumentSelectionJoined;
  final bool? useBottomSheetDialogs;
  final IdenfyColorScheme? idenfyColorScheme;
  final Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos;

  IdenfyUISettings(
      {this.isAdditionalSupportEnabled,
      this.idenfyOnBoardingViewType,
      this.idenfyDocumentSelectionType,
      this.isLanguageSelectionNeeded,
      this.idenfyInstructionsEnum,
      this.idenfyIdentificationResultsUISettingsV2,
      this.immediateRedirectEnum,
      this.mismatchTagsAlert,
      this.documentCameraFrameVisibility,
      this.withCountryAndDocumentSelectionJoined,
      this.useBottomSheetDialogs,
      this.idenfyColorScheme,
      this.idenfyLogos});

  Map<String, dynamic> toJson() => {
        'isAdditionalSupportEnabled': isAdditionalSupportEnabled,
        'idenfyOnBoardingViewType': idenfyOnBoardingViewType?.name,
        'idenfyDocumentSelectionType': idenfyDocumentSelectionType?.name,
        'isLanguageSelectionNeeded': isLanguageSelectionNeeded,
        'idenfyInstructionsEnum': idenfyInstructionsEnum?.name,
        'idenfyIdentificationResultsUISettingsV2':
            idenfyIdentificationResultsUISettingsV2?.toJson(),
        'immediateRedirectEnum': immediateRedirectEnum?.name,
        'mismatchTagsAlert': mismatchTagsAlert,
        'documentCameraFrameVisibility': documentCameraFrameVisibility?.toJson(),
        'withCountryAndDocumentSelectionJoined': withCountryAndDocumentSelectionJoined,
        'useBottomSheetDialogs': useBottomSheetDialogs,
        'idenfyColorScheme': idenfyColorScheme?.toJson(),
        'idenfyLogoSettings': idenfyLogosToJson(idenfyLogos),
      };
}

/// Idenfy UI setting builder class
class IdenfyUIBuilder {
  bool? isAdditionalSupportEnabled;
  IdenfyOnBoardingViewType? idenfyOnBoardingViewType;
  IdenfyDocumentSelectionType? idenfyDocumentSelectionType;
  bool? isLanguageSelectionNeeded;
  IdenfyInstructionsEnum? idenfyInstructionsEnum;
  IdenfyIdentificationResultsUISettingsV2?
      idenfyIdentificationResultsUISettingsV2;
  ImmediateRedirectEnum? immediateRedirectEnum;
  bool? mismatchTagsAlert;
  DocumentCameraFrameVisibility? documentCameraFrameVisibility;
  bool? countryAndDocumentSelectionJoined;
  bool? useBottomSheetDialogs;
  IdenfyColorScheme? idenfyColorScheme;
  /// Custom logos by their placement, set with [withLogo]
  Map<IdenfyLogoPlacement, IdenfyLogo>? idenfyLogos;

  IdenfyUIBuilder withAdditionalSupportView(bool isAdditionalSupportEnabled) {
    this.isAdditionalSupportEnabled = isAdditionalSupportEnabled;
    return this;
  }

  IdenfyUIBuilder withOnBoardingViewType(
      IdenfyOnBoardingViewType idenfyOnBoardingViewType) {
    this.idenfyOnBoardingViewType = idenfyOnBoardingViewType;
    return this;
  }

  IdenfyUIBuilder withIdenfyDocumentSelectionType(
      IdenfyDocumentSelectionType idenfyDocumentSelectionType) {
    this.idenfyDocumentSelectionType = idenfyDocumentSelectionType;
    return this;
  }

  IdenfyUIBuilder withLanguageSelection(bool isLanguageSelectionNeeded) {
    this.isLanguageSelectionNeeded = isLanguageSelectionNeeded;
    return this;
  }

  IdenfyUIBuilder withInstructions(
      IdenfyInstructionsEnum idenfyInstructionsEnum) {
    this.idenfyInstructionsEnum = idenfyInstructionsEnum;
    return this;
  }

  IdenfyUIBuilder withIdenfyIdentificationResultsUISettingsV2(
      IdenfyIdentificationResultsUISettingsV2
          idenfyIdentificationResultsUISettingsV2) {
    this.idenfyIdentificationResultsUISettingsV2 =
        idenfyIdentificationResultsUISettingsV2;
    return this;
  }

  IdenfyUIBuilder withImmediateRedirect(
      ImmediateRedirectEnum immediateRedirectEnum) {
    this.immediateRedirectEnum = immediateRedirectEnum;
    return this;
  }

  IdenfyUIBuilder withMismatchTagsAlert(
      bool mismatchTagsAlert) {
    this.mismatchTagsAlert = mismatchTagsAlert;
    return this;
  }

  IdenfyUIBuilder withDocumentCameraFrameVisibility(
      DocumentCameraFrameVisibility documentCameraFrameVisibility) {
    this.documentCameraFrameVisibility = documentCameraFrameVisibility;
    return this;
  }

  IdenfyUIBuilder withCountryAndDocumentSelectionJoined(
      bool countryAndDocumentSelectionJoined) {
    this.countryAndDocumentSelectionJoined = countryAndDocumentSelectionJoined;
    return this;
  }

  IdenfyUIBuilder withBottomSheetDialogs(bool useBottomSheetDialogs) {
    this.useBottomSheetDialogs = useBottomSheetDialogs;
    return this;
  }

  IdenfyUIBuilder withColorScheme(IdenfyColorScheme idenfyColorScheme) {
    this.idenfyColorScheme = idenfyColorScheme;
    return this;
  }

  /// An option to provide a custom logo. Colors from the color scheme are not applied to it.
  /// A specific [placement] overrides the logo set for [IdenfyLogoPlacement.all]
  IdenfyUIBuilder withLogo(IdenfyLogo idenfyLogo,
      {IdenfyLogoPlacement placement = IdenfyLogoPlacement.all}) {
    (idenfyLogos ??= {})[placement] = idenfyLogo;
    return this;
  }

  IdenfyUISettings build() {
    IdenfyUISettings idenfyUISettings = IdenfyUISettings(
        isAdditionalSupportEnabled: isAdditionalSupportEnabled,
        idenfyOnBoardingViewType: idenfyOnBoardingViewType,
        idenfyDocumentSelectionType: idenfyDocumentSelectionType,
        isLanguageSelectionNeeded: isLanguageSelectionNeeded,
        idenfyInstructionsEnum: idenfyInstructionsEnum,
        idenfyIdentificationResultsUISettingsV2:
            idenfyIdentificationResultsUISettingsV2,
        immediateRedirectEnum: immediateRedirectEnum,
        mismatchTagsAlert: mismatchTagsAlert,
        documentCameraFrameVisibility: documentCameraFrameVisibility,
        withCountryAndDocumentSelectionJoined: countryAndDocumentSelectionJoined,
        useBottomSheetDialogs: useBottomSheetDialogs,
        idenfyColorScheme: idenfyColorScheme,
        idenfyLogos: idenfyLogos);
    return idenfyUISettings;
  }
}
