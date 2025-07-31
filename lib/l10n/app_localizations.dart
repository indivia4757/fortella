import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ko'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Fortella'**
  String get appTitle;

  /// Palm reading menu title
  ///
  /// In en, this message translates to:
  /// **'Palm Reading'**
  String get palmReading;

  /// Face reading menu title
  ///
  /// In en, this message translates to:
  /// **'Face Reading'**
  String get faceReading;

  /// Instruction for palm reading
  ///
  /// In en, this message translates to:
  /// **'Take photos of both your left and right hands'**
  String get palmInstruction;

  /// Instruction for face reading
  ///
  /// In en, this message translates to:
  /// **'Take or select a photo of your face'**
  String get faceInstruction;

  /// Description of AI analysis
  ///
  /// In en, this message translates to:
  /// **'AI analyzes your photos to provide personalized fortune readings'**
  String get aiAnalysisDescription;

  /// Description of palm analysis
  ///
  /// In en, this message translates to:
  /// **'AI comprehensively analyzes both hands for more accurate fortune readings'**
  String get palmAnalysisDescription;

  /// Left hand label
  ///
  /// In en, this message translates to:
  /// **'Left Hand'**
  String get leftHand;

  /// Right hand label
  ///
  /// In en, this message translates to:
  /// **'Right Hand'**
  String get rightHand;

  /// Left hand description
  ///
  /// In en, this message translates to:
  /// **'Innate Fortune'**
  String get leftHandDescription;

  /// Right hand description
  ///
  /// In en, this message translates to:
  /// **'Acquired Fortune'**
  String get rightHandDescription;

  /// Left hand detailed description
  ///
  /// In en, this message translates to:
  /// **'Natural personality and abilities'**
  String get leftHandDetail;

  /// Right hand detailed description
  ///
  /// In en, this message translates to:
  /// **'Current situation and effort results'**
  String get rightHandDetail;

  /// Take photo button
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// Retake photo button
  ///
  /// In en, this message translates to:
  /// **'Retake Photo'**
  String get retakePhoto;

  /// Camera option
  ///
  /// In en, this message translates to:
  /// **'Take from Camera'**
  String get takeFromCamera;

  /// Gallery option
  ///
  /// In en, this message translates to:
  /// **'Select from Gallery'**
  String get selectFromGallery;

  /// Select again button
  ///
  /// In en, this message translates to:
  /// **'Select Again'**
  String get selectAgain;

  /// Analyze fortune button
  ///
  /// In en, this message translates to:
  /// **'Analyze Fortune'**
  String get analyzeFortune;

  /// Comprehensive palm analysis button
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Palm Analysis'**
  String get comprehensivePalmAnalysis;

  /// Left hand analysis button
  ///
  /// In en, this message translates to:
  /// **'Left Hand Analysis'**
  String get leftHandAnalysis;

  /// Right hand analysis button
  ///
  /// In en, this message translates to:
  /// **'Right Hand Analysis'**
  String get rightHandAnalysis;

  /// Loading message during analysis
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your photo...'**
  String get analyzingPhoto;

  /// Error dialog title
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// OK button
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Image selection error message
  ///
  /// In en, this message translates to:
  /// **'Image selection error: {error}'**
  String imageSelectionError(String error);

  /// Fortune analysis error message
  ///
  /// In en, this message translates to:
  /// **'Fortune analysis error: {error}'**
  String fortuneAnalysisError(String error);

  /// Comprehensive palm analysis result title
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Palm Analysis Result'**
  String get comprehensivePalmResult;

  /// Left hand analysis result title
  ///
  /// In en, this message translates to:
  /// **'Left Hand Analysis Result'**
  String get leftHandResult;

  /// Right hand analysis result title
  ///
  /// In en, this message translates to:
  /// **'Right Hand Analysis Result'**
  String get rightHandResult;

  /// Face reading result title
  ///
  /// In en, this message translates to:
  /// **'Face Reading Result'**
  String get faceReadingResult;

  /// AI fortune description on home screen
  ///
  /// In en, this message translates to:
  /// **'AI provides your fortune reading'**
  String get aiFortuneDescription;

  /// Fortune check description on home screen
  ///
  /// In en, this message translates to:
  /// **'Check your unique fortune through palm or face reading'**
  String get fortuneCheckDescription;

  /// Left hand section label
  ///
  /// In en, this message translates to:
  /// **'Left Hand (Innate Fortune)'**
  String get leftHandLabel;

  /// Right hand section label
  ///
  /// In en, this message translates to:
  /// **'Right Hand (Acquired Fortune)'**
  String get rightHandLabel;

  /// Comprehensive palm analysis button
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Palm Analysis'**
  String get analyzeComprehensivePalm;

  /// Left hand analysis button
  ///
  /// In en, this message translates to:
  /// **'Left Hand Analysis'**
  String get analyzeLeftHand;

  /// Right hand analysis button
  ///
  /// In en, this message translates to:
  /// **'Right Hand Analysis'**
  String get analyzeRightHand;

  /// Loading message during analysis
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your photo...'**
  String get analysisInProgress;

  /// Copy result button
  ///
  /// In en, this message translates to:
  /// **'Copy Result'**
  String get copyResult;

  /// Share result button
  ///
  /// In en, this message translates to:
  /// **'Share Result'**
  String get shareResult;

  /// Copied to clipboard message
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// Share title for sharing fortune results
  ///
  /// In en, this message translates to:
  /// **'Fortella - AI Fortune Analysis Result'**
  String get shareTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ko':
      return AppLocalizationsKo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
