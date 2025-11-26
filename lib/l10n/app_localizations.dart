import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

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
    Locale('zh')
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
  /// **'Take photos of your left hand, right hand, or both'**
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
  /// **'Analysis is possible with just one hand\nBoth hands provide more accurate results'**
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
  /// **'Retake'**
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

  /// Couple compatibility menu title
  ///
  /// In en, this message translates to:
  /// **'Couple Compatibility'**
  String get coupleCompatibility;

  /// Couple compatibility description
  ///
  /// In en, this message translates to:
  /// **'Check compatibility with two photos'**
  String get coupleCompatibilityDescription;

  /// Couple compatibility analysis page title
  ///
  /// In en, this message translates to:
  /// **'Couple Compatibility Analysis'**
  String get coupleCompatibilityAnalysis;

  /// Face compatibility analysis description
  ///
  /// In en, this message translates to:
  /// **'Upload photos of two people\'s faces and AI will analyze their compatibility'**
  String get faceCompatibilityDescription;

  /// Palm compatibility analysis description
  ///
  /// In en, this message translates to:
  /// **'Upload palm photos of two people and AI will analyze their palm compatibility'**
  String get palmCompatibilityDescription;

  /// Analysis method selection title
  ///
  /// In en, this message translates to:
  /// **'Select Analysis Method'**
  String get analysisMethodSelection;

  /// Face compatibility option
  ///
  /// In en, this message translates to:
  /// **'Face Compatibility'**
  String get faceCompatibility;

  /// Face analysis subtitle
  ///
  /// In en, this message translates to:
  /// **'Face Analysis'**
  String get faceAnalysis;

  /// Palm compatibility option
  ///
  /// In en, this message translates to:
  /// **'Palm Compatibility'**
  String get palmCompatibility;

  /// Palm analysis subtitle
  ///
  /// In en, this message translates to:
  /// **'Palm Analysis'**
  String get palmAnalysis;

  /// First person label
  ///
  /// In en, this message translates to:
  /// **'First Person'**
  String get firstPerson;

  /// Second person label
  ///
  /// In en, this message translates to:
  /// **'Second Person'**
  String get secondPerson;

  /// Camera button
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// Gallery button
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// Analyze compatibility button
  ///
  /// In en, this message translates to:
  /// **'Analyze Compatibility'**
  String get analyzeCompatibility;

  /// Analyze palm compatibility button
  ///
  /// In en, this message translates to:
  /// **'Analyze Palm Compatibility'**
  String get analyzePalmCompatibility;

  /// Analyzing compatibility loading message
  ///
  /// In en, this message translates to:
  /// **'Analyzing compatibility...'**
  String get analyzingCompatibility;

  /// Analyzing palm compatibility loading message
  ///
  /// In en, this message translates to:
  /// **'Analyzing palm compatibility...'**
  String get analyzingPalmCompatibility;

  /// Compatibility analysis result title
  ///
  /// In en, this message translates to:
  /// **'Compatibility Analysis Result'**
  String get compatibilityAnalysisResult;

  /// Palm compatibility analysis result title
  ///
  /// In en, this message translates to:
  /// **'Palm Compatibility Analysis Result'**
  String get palmCompatibilityAnalysisResult;

  /// Compatibility analysis error message
  ///
  /// In en, this message translates to:
  /// **'Compatibility analysis error: {error}'**
  String compatibilityAnalysisError(String error);

  /// Report content button
  ///
  /// In en, this message translates to:
  /// **'Report Content'**
  String get reportContent;

  /// Report dialog title
  ///
  /// In en, this message translates to:
  /// **'Report Inappropriate Content'**
  String get reportTitle;

  /// Report dialog description
  ///
  /// In en, this message translates to:
  /// **'If you found inappropriate or offensive content, please let us know.'**
  String get reportDescription;

  /// Report reason input hint
  ///
  /// In en, this message translates to:
  /// **'Please describe the reason for reporting...'**
  String get reportReasonHint;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Submit button
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Report submitted success message
  ///
  /// In en, this message translates to:
  /// **'Report submitted successfully'**
  String get reportSubmitted;

  /// Report submission error message
  ///
  /// In en, this message translates to:
  /// **'Failed to submit report: {error}'**
  String reportError(String error);

  /// Message when ad is watched and analysis starts
  ///
  /// In en, this message translates to:
  /// **'Ad watched - starting analysis automatically.'**
  String get adWatchedAutoAnalysis;

  /// Message when ad is skipped for palm reading
  ///
  /// In en, this message translates to:
  /// **'You need to watch the ad to analyze palm reading. Please press the button again.'**
  String get adSkippedPalmMessage;

  /// Message when ad is skipped for face reading
  ///
  /// In en, this message translates to:
  /// **'You need to watch the ad to analyze face reading. Please press the button again.'**
  String get adSkippedFaceMessage;

  /// Message when ad is loading for palm reading
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try palm reading analysis again in a moment.'**
  String get adLoadingPalmMessage;

  /// Message when ad is loading for face reading
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try face reading analysis again in a moment.'**
  String get adLoadingFaceMessage;

  /// Message when ad is not watched
  ///
  /// In en, this message translates to:
  /// **'Ad not watched. Please press the analysis button again or watch the ad.'**
  String get adNotWatchedMessage;

  /// Message when ad is loading
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try again in a moment.'**
  String get adLoadingWaitMessage;

  /// Copy failed error message
  ///
  /// In en, this message translates to:
  /// **'Copy failed: {error}'**
  String copyFailed(String error);

  /// Share failed error message
  ///
  /// In en, this message translates to:
  /// **'Share failed: {error}'**
  String shareFailed(String error);

  /// Report processing message
  ///
  /// In en, this message translates to:
  /// **'Processing report...'**
  String get reportProcessing;

  /// Unknown error message
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred.'**
  String get unknownError;

  /// Profile settings screen title
  ///
  /// In en, this message translates to:
  /// **'Profile Settings'**
  String get profileSettings;

  /// Name label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Name input hint
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameHint;

  /// Birth date label
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// Birth date selection hint
  ///
  /// In en, this message translates to:
  /// **'Select your birth date'**
  String get birthDateHint;

  /// Birth time label
  ///
  /// In en, this message translates to:
  /// **'Birth Time'**
  String get birthTime;

  /// Birth time selection hint
  ///
  /// In en, this message translates to:
  /// **'Select your birth time'**
  String get birthTimeHint;

  /// Gender label
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// Male gender option
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// Female gender option
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// Profile information section title
  ///
  /// In en, this message translates to:
  /// **'Profile Information'**
  String get profileInfo;

  /// Save profile button text
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfile;

  /// Profile saved success message
  ///
  /// In en, this message translates to:
  /// **'Profile saved successfully.'**
  String get profileSaved;

  /// Notification dialog title
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// Enter name validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get enterName;

  /// Select birth date validation message
  ///
  /// In en, this message translates to:
  /// **'Please select your birth date.'**
  String get selectBirthDate;

  /// Select birth time validation message
  ///
  /// In en, this message translates to:
  /// **'Please select your birth time.'**
  String get selectBirthTime;

  /// Select gender validation message
  ///
  /// In en, this message translates to:
  /// **'Please select your gender.'**
  String get selectGender;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{age} years old'**
  String ageYears(Object age);

  /// No description provided for @birthTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Birth Time'**
  String get birthTimeLabel;

  /// No description provided for @fortuneInfo.
  ///
  /// In en, this message translates to:
  /// **'Fortune Information'**
  String get fortuneInfo;

  /// No description provided for @zodiacSign.
  ///
  /// In en, this message translates to:
  /// **'Zodiac Sign'**
  String get zodiacSign;

  /// No description provided for @chineseZodiac.
  ///
  /// In en, this message translates to:
  /// **'Chinese Zodiac'**
  String get chineseZodiac;

  /// No description provided for @fourPillars.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars'**
  String get fourPillars;

  /// No description provided for @palmImages.
  ///
  /// In en, this message translates to:
  /// **'Palm Images'**
  String get palmImages;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addImage;

  /// No description provided for @changeImage.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeImage;

  /// No description provided for @deleteImage.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteImage;

  /// No description provided for @selectImageSource.
  ///
  /// In en, this message translates to:
  /// **'Select Image Source'**
  String get selectImageSource;

  /// No description provided for @leftHandImageSaved.
  ///
  /// In en, this message translates to:
  /// **'Left hand image saved successfully.'**
  String get leftHandImageSaved;

  /// No description provided for @rightHandImageSaved.
  ///
  /// In en, this message translates to:
  /// **'Right hand image saved successfully.'**
  String get rightHandImageSaved;

  /// No description provided for @imageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save image.'**
  String get imageSaveFailed;

  /// No description provided for @imageSelectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Image selection error: {error}'**
  String imageSelectionFailed(Object error);

  /// No description provided for @deleteImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Image'**
  String get deleteImageTitle;

  /// No description provided for @deleteLeftHandConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete the left hand image?'**
  String get deleteLeftHandConfirm;

  /// No description provided for @deleteRightHandConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete the right hand image?'**
  String get deleteRightHandConfirm;

  /// No description provided for @leftHandImageDeleted.
  ///
  /// In en, this message translates to:
  /// **'Left hand image deleted successfully.'**
  String get leftHandImageDeleted;

  /// No description provided for @rightHandImageDeleted.
  ///
  /// In en, this message translates to:
  /// **'Right hand image deleted successfully.'**
  String get rightHandImageDeleted;

  /// No description provided for @selectImageMethod.
  ///
  /// In en, this message translates to:
  /// **'Select Image Method'**
  String get selectImageMethod;

  /// No description provided for @useProfileImage.
  ///
  /// In en, this message translates to:
  /// **'Use Profile Image'**
  String get useProfileImage;

  /// No description provided for @noProfileImage.
  ///
  /// In en, this message translates to:
  /// **'No {hand} image saved in profile.'**
  String noProfileImage(Object hand);

  /// No description provided for @sajuFortune.
  ///
  /// In en, this message translates to:
  /// **'Saju Fortune'**
  String get sajuFortune;

  /// No description provided for @sajuFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'Analyze Saju with birth date and time'**
  String get sajuFortuneDescription;

  /// No description provided for @biorhythm.
  ///
  /// In en, this message translates to:
  /// **'Biorhythm'**
  String get biorhythm;

  /// No description provided for @todayFortune.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Fortune'**
  String get todayFortune;

  /// No description provided for @monthlyFortune.
  ///
  /// In en, this message translates to:
  /// **'Monthly Fortune'**
  String get monthlyFortune;

  /// No description provided for @biorhythmDescription.
  ///
  /// In en, this message translates to:
  /// **'Physical, Emotional, Intellectual Rhythm'**
  String get biorhythmDescription;

  /// No description provided for @todayFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'Today\'s fortune reading'**
  String get todayFortuneDescription;

  /// No description provided for @monthlyFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'This month\'s fortune reading'**
  String get monthlyFortuneDescription;

  /// No description provided for @adRequired.
  ///
  /// In en, this message translates to:
  /// **'Ad Required'**
  String get adRequired;

  /// No description provided for @adRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Ad not fully watched.\nPlease watch the ad to access {feature}.'**
  String adRequiredMessage(Object feature);

  /// No description provided for @biorhythmAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Please watch the ad to view biorhythm.'**
  String get biorhythmAdRequired;

  /// No description provided for @todayFortuneAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Please watch the ad to view today\'s fortune.'**
  String get todayFortuneAdRequired;

  /// No description provided for @monthlyFortuneAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Please watch the ad to view monthly fortune.'**
  String get monthlyFortuneAdRequired;

  /// No description provided for @analyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing...'**
  String get analyzing;

  /// No description provided for @calculatingBiorhythm.
  ///
  /// In en, this message translates to:
  /// **'Calculating biorhythm...'**
  String get calculatingBiorhythm;

  /// No description provided for @generatingTodayFortune.
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your palm and Saju\nto generate today\'s fortune...'**
  String get generatingTodayFortune;

  /// No description provided for @generatingMonthlyFortune.
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your palm and Saju\nto generate this month\'s fortune...'**
  String get generatingMonthlyFortune;

  /// No description provided for @analyzeBiorhythm.
  ///
  /// In en, this message translates to:
  /// **'Analyze Biorhythm'**
  String get analyzeBiorhythm;

  /// No description provided for @generateTodayFortune.
  ///
  /// In en, this message translates to:
  /// **'Generate Today\'s Fortune'**
  String get generateTodayFortune;

  /// No description provided for @generateMonthlyFortune.
  ///
  /// In en, this message translates to:
  /// **'Generate Monthly Fortune'**
  String get generateMonthlyFortune;

  /// No description provided for @biorhythmAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'Analyze physical, emotional, and intellectual\nrhythms based on your birth date.'**
  String get biorhythmAnalysisDescription;

  /// No description provided for @todayFortuneAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'AI analyzes today\'s fortune based on\nyour palm and Saju information.'**
  String get todayFortuneAnalysisDescription;

  /// No description provided for @monthlyFortuneAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'AI analyzes this month\'s fortune based on\nyour palm and Saju information.'**
  String get monthlyFortuneAnalysisDescription;

  /// No description provided for @profileRequired.
  ///
  /// In en, this message translates to:
  /// **'Profile Required'**
  String get profileRequired;

  /// No description provided for @palmImageRequired.
  ///
  /// In en, this message translates to:
  /// **'Palm Image Required'**
  String get palmImageRequired;

  /// No description provided for @profileRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please complete your profile\nto view {feature}.'**
  String profileRequiredMessage(Object feature);

  /// No description provided for @palmImageRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please register palm photos\nto view {feature}.'**
  String palmImageRequiredMessage(Object feature);

  /// No description provided for @goToProfileSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to Profile Settings'**
  String get goToProfileSettings;

  /// No description provided for @dateSelection.
  ///
  /// In en, this message translates to:
  /// **'Date Selection'**
  String get dateSelection;

  /// No description provided for @monthSelection.
  ///
  /// In en, this message translates to:
  /// **'Month Selection'**
  String get monthSelection;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get lastMonth;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next Month'**
  String get nextMonth;

  /// No description provided for @biorhythmChart.
  ///
  /// In en, this message translates to:
  /// **'Biorhythm Chart'**
  String get biorhythmChart;

  /// No description provided for @biorhythmDetails.
  ///
  /// In en, this message translates to:
  /// **'Biorhythm Details'**
  String get biorhythmDetails;

  /// No description provided for @todaysAdvice.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Advice'**
  String get todaysAdvice;

  /// No description provided for @physicalRhythm.
  ///
  /// In en, this message translates to:
  /// **'Physical Rhythm'**
  String get physicalRhythm;

  /// No description provided for @emotionalRhythm.
  ///
  /// In en, this message translates to:
  /// **'Emotional Rhythm'**
  String get emotionalRhythm;

  /// No description provided for @intellectualRhythm.
  ///
  /// In en, this message translates to:
  /// **'Intellectual Rhythm'**
  String get intellectualRhythm;

  /// No description provided for @physical.
  ///
  /// In en, this message translates to:
  /// **'Physical'**
  String get physical;

  /// No description provided for @emotional.
  ///
  /// In en, this message translates to:
  /// **'Emotional'**
  String get emotional;

  /// No description provided for @intellectual.
  ///
  /// In en, this message translates to:
  /// **'Intellectual'**
  String get intellectual;

  /// No description provided for @physicalDescription.
  ///
  /// In en, this message translates to:
  /// **'Stamina, Health, Athletic Ability'**
  String get physicalDescription;

  /// No description provided for @emotionalDescription.
  ///
  /// In en, this message translates to:
  /// **'Mood, Emotion, Creativity'**
  String get emotionalDescription;

  /// No description provided for @intellectualDescription.
  ///
  /// In en, this message translates to:
  /// **'Thinking, Concentration, Learning'**
  String get intellectualDescription;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @fortuneResult.
  ///
  /// In en, this message translates to:
  /// **'Fortune Result'**
  String get fortuneResult;

  /// No description provided for @fortuneDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'* This fortune is generated by AI based on palm reading and Saju information, for reference only.'**
  String get fortuneDisclaimer;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @viewFortune.
  ///
  /// In en, this message translates to:
  /// **'View Fortune'**
  String get viewFortune;

  /// No description provided for @chineseName.
  ///
  /// In en, this message translates to:
  /// **'Chinese Name'**
  String get chineseName;

  /// No description provided for @chineseNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Chinese Name (Optional)'**
  String get chineseNameOptional;

  /// No description provided for @chineseNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 金英熙'**
  String get chineseNameHint;

  /// No description provided for @chineseNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Enter Chinese name for Five Elements analysis'**
  String get chineseNameHelper;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageLabel;

  /// No description provided for @genderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderLabel;

  /// No description provided for @zodiacSignLabel.
  ///
  /// In en, this message translates to:
  /// **'Zodiac Sign'**
  String get zodiacSignLabel;

  /// No description provided for @chineseZodiacLabel.
  ///
  /// In en, this message translates to:
  /// **'Chinese Zodiac'**
  String get chineseZodiacLabel;

  /// Daily fortune section title
  ///
  /// In en, this message translates to:
  /// **'Daily Fortune'**
  String get dailyFortune;

  /// Analysis interrupted dialog title
  ///
  /// In en, this message translates to:
  /// **'Analysis Interrupted'**
  String get analysisInterrupted;

  /// Analysis interrupted dialog message
  ///
  /// In en, this message translates to:
  /// **'Currently analyzing palm reading.\nDo you want to stop and exit?'**
  String get analysisInterruptedMessage;

  /// Continue analysis button
  ///
  /// In en, this message translates to:
  /// **'Continue Analysis'**
  String get continueAnalysis;

  /// Stop and exit button
  ///
  /// In en, this message translates to:
  /// **'Stop and Exit'**
  String get stopAndExit;

  /// Estimated time message
  ///
  /// In en, this message translates to:
  /// **'Estimated time: about {seconds} seconds'**
  String estimatedTime(String seconds);

  /// Almost done message
  ///
  /// In en, this message translates to:
  /// **'Almost done...'**
  String get almostDone;

  /// Couple palm compatibility analysis title
  ///
  /// In en, this message translates to:
  /// **'Couple Palm Compatibility Analysis'**
  String get couplePalmCompatibilityAnalysis;

  /// Message when ad is skipped for compatibility analysis
  ///
  /// In en, this message translates to:
  /// **'You need to watch the ad to analyze compatibility. Please press the button again.'**
  String get adSkippedCompatibilityMessage;

  /// Message when ad is loading for compatibility analysis
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try compatibility analysis again in a moment.'**
  String get adLoadingCompatibilityMessage;

  /// Biorhythm advice when all rhythms are high
  ///
  /// In en, this message translates to:
  /// **'All rhythms are at their peak! Perfect time for important decisions or new challenges.'**
  String get biorhythmAllHigh;

  /// Biorhythm advice when all rhythms are low
  ///
  /// In en, this message translates to:
  /// **'All rhythms are low. Focus on rest and recharging today.'**
  String get biorhythmAllLow;

  /// Biorhythm advice when physical rhythm is high
  ///
  /// In en, this message translates to:
  /// **'Physical rhythm is active. Good time for exercise or active tasks.'**
  String get biorhythmPhysicalHigh;

  /// Biorhythm advice when emotional rhythm is high
  ///
  /// In en, this message translates to:
  /// **'Emotional rhythm is good. Focus on creative activities or communication.'**
  String get biorhythmEmotionalHigh;

  /// Biorhythm advice when intellectual rhythm is high
  ///
  /// In en, this message translates to:
  /// **'Intellectual rhythm is excellent. Great day for learning or solving complex problems.'**
  String get biorhythmIntellectualHigh;

  /// Biorhythm advice when rhythms are stable
  ///
  /// In en, this message translates to:
  /// **'Today is stable. Maintain routine activities and find balance.'**
  String get biorhythmStable;

  /// Profile information title with name
  ///
  /// In en, this message translates to:
  /// **'{name}\'s Information'**
  String profileInfoTitle(String name);

  /// Saju analysis title
  ///
  /// In en, this message translates to:
  /// **'Saju Fortune Analysis'**
  String get sajuAnalysisTitle;

  /// Saju analysis description
  ///
  /// In en, this message translates to:
  /// **'AI analyzes your Saju and fortune in detail based on your birth date and time.\nEntering your Chinese name includes Five Elements analysis.'**
  String get sajuAnalysisDescription;

  /// Message when profile is incomplete for Saju
  ///
  /// In en, this message translates to:
  /// **'To view Saju fortune, please enter your name, birth date, birth time, and gender in your profile first.'**
  String get sajuProfileRequiredMessage;

  /// Button to view Saju fortune
  ///
  /// In en, this message translates to:
  /// **'View Saju Fortune'**
  String get viewSajuFortune;

  /// Loading message for Saju analysis
  ///
  /// In en, this message translates to:
  /// **'Analyzing Saju...'**
  String get analyzingSaju;

  /// Title for Saju analysis result
  ///
  /// In en, this message translates to:
  /// **'Saju Fortune Analysis Result'**
  String get sajuResultTitle;

  /// Message when ad is skipped for Saju
  ///
  /// In en, this message translates to:
  /// **'You didn\'t watch the ad. Please watch the ad to the end to view Saju analysis.'**
  String get adSkippedSajuMessage;

  /// Error message for fortune generation
  ///
  /// In en, this message translates to:
  /// **'Error generating fortune: {error}'**
  String fortuneGenerationError(String error);

  /// Title for sharing Saju fortune
  ///
  /// In en, this message translates to:
  /// **'My Saju Fortune'**
  String get shareSajuTitle;

  /// Footer text for shared content
  ///
  /// In en, this message translates to:
  /// **'- Generated by Fortella AI Fortune App'**
  String get shareAppFooter;

  /// Title for sharing today's fortune
  ///
  /// In en, this message translates to:
  /// **'{name}\'s Today\'s Fortune ({date})'**
  String shareTodayFortuneTitle(String name, String date);

  /// Title for sharing monthly fortune
  ///
  /// In en, this message translates to:
  /// **'{name}\'s {month} Fortune'**
  String shareMonthlyFortuneTitle(String name, String month);

  /// My profile title
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// Title for profile required dialog
  ///
  /// In en, this message translates to:
  /// **'Profile Information Required'**
  String get profileRequiredTitle;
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
      <String>['en', 'ko', 'zh'].contains(locale.languageCode);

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
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
