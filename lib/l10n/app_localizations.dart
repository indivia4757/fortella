import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_vi.dart';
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
    Locale('hi'),
    Locale('ja'),
    Locale('ko'),
    Locale('vi'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Fortella'**
  String get appTitle;

  /// No description provided for @palmReading.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading'**
  String get palmReading;

  /// No description provided for @faceReading.
  ///
  /// In en, this message translates to:
  /// **'Face Analysis'**
  String get faceReading;

  /// No description provided for @palmInstruction.
  ///
  /// In en, this message translates to:
  /// **'Discover your destiny through palm lines'**
  String get palmInstruction;

  /// No description provided for @faceInstruction.
  ///
  /// In en, this message translates to:
  /// **'Take or select a photo of your face'**
  String get faceInstruction;

  /// No description provided for @aiAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'AI analyzes your fortune and delivers a personalized report'**
  String get aiAnalysisDescription;

  /// No description provided for @palmAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'One hand is enough.\nBoth hands improve accuracy'**
  String get palmAnalysisDescription;

  /// No description provided for @leftHand.
  ///
  /// In en, this message translates to:
  /// **'Left Hand'**
  String get leftHand;

  /// No description provided for @rightHand.
  ///
  /// In en, this message translates to:
  /// **'Right Hand'**
  String get rightHand;

  /// No description provided for @leftHandDescription.
  ///
  /// In en, this message translates to:
  /// **'Baseline Traits'**
  String get leftHandDescription;

  /// No description provided for @rightHandDescription.
  ///
  /// In en, this message translates to:
  /// **'Current Tendencies'**
  String get rightHandDescription;

  /// No description provided for @leftHandDetail.
  ///
  /// In en, this message translates to:
  /// **'Natural personality and abilities'**
  String get leftHandDetail;

  /// No description provided for @rightHandDetail.
  ///
  /// In en, this message translates to:
  /// **'Current situation and effort results'**
  String get rightHandDetail;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @retakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retakePhoto;

  /// No description provided for @takeFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Take from Camera'**
  String get takeFromCamera;

  /// No description provided for @selectFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Select from Gallery'**
  String get selectFromGallery;

  /// No description provided for @selectAgain.
  ///
  /// In en, this message translates to:
  /// **'Select Again'**
  String get selectAgain;

  /// No description provided for @analyzeFortune.
  ///
  /// In en, this message translates to:
  /// **'See Your Fortune'**
  String get analyzeFortune;

  /// No description provided for @comprehensivePalmAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading Results'**
  String get comprehensivePalmAnalysis;

  /// No description provided for @leftHandAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Left Palm Reading'**
  String get leftHandAnalysis;

  /// No description provided for @rightHandAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Right Palm Reading'**
  String get rightHandAnalysis;

  /// No description provided for @analyzingPhoto.
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your photo...'**
  String get analyzingPhoto;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @imageSelectionError.
  ///
  /// In en, this message translates to:
  /// **'Image selection error: {error}'**
  String imageSelectionError(Object error);

  /// No description provided for @fortuneAnalysisError.
  ///
  /// In en, this message translates to:
  /// **'Analysis error: {error}'**
  String fortuneAnalysisError(Object error);

  /// No description provided for @comprehensivePalmResult.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading Results'**
  String get comprehensivePalmResult;

  /// No description provided for @leftHandResult.
  ///
  /// In en, this message translates to:
  /// **'Left Palm Reading'**
  String get leftHandResult;

  /// No description provided for @rightHandResult.
  ///
  /// In en, this message translates to:
  /// **'Right Palm Reading'**
  String get rightHandResult;

  /// No description provided for @faceReadingResult.
  ///
  /// In en, this message translates to:
  /// **'Face Reading Result'**
  String get faceReadingResult;

  /// No description provided for @aiFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'AI reveals your personal fortune'**
  String get aiFortuneDescription;

  /// No description provided for @fortuneCheckDescription.
  ///
  /// In en, this message translates to:
  /// **'Capture your palm and\ndiscover your fortune'**
  String get fortuneCheckDescription;

  /// No description provided for @leftHandLabel.
  ///
  /// In en, this message translates to:
  /// **'Left Hand (Baseline)'**
  String get leftHandLabel;

  /// No description provided for @rightHandLabel.
  ///
  /// In en, this message translates to:
  /// **'Right Hand (Current)'**
  String get rightHandLabel;

  /// No description provided for @analyzeComprehensivePalm.
  ///
  /// In en, this message translates to:
  /// **'Full Palm Reading'**
  String get analyzeComprehensivePalm;

  /// No description provided for @analyzeLeftHand.
  ///
  /// In en, this message translates to:
  /// **'Left Palm Reading'**
  String get analyzeLeftHand;

  /// No description provided for @analyzeRightHand.
  ///
  /// In en, this message translates to:
  /// **'Right Palm Reading'**
  String get analyzeRightHand;

  /// No description provided for @analysisInProgress.
  ///
  /// In en, this message translates to:
  /// **'Reading your fortune...'**
  String get analysisInProgress;

  /// No description provided for @copyResult.
  ///
  /// In en, this message translates to:
  /// **'Copy Result'**
  String get copyResult;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share Result'**
  String get shareResult;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'Fortella - Fortune Reading'**
  String get shareTitle;

  /// No description provided for @coupleCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get coupleCompatibility;

  /// No description provided for @coupleCompatibilityDescription.
  ///
  /// In en, this message translates to:
  /// **'AI analyzes the compatibility between two people'**
  String get coupleCompatibilityDescription;

  /// No description provided for @coupleCompatibilityAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Compatibility Results'**
  String get coupleCompatibilityAnalysis;

  /// No description provided for @faceCompatibilityDescription.
  ///
  /// In en, this message translates to:
  /// **'Upload two face photos to\nanalyze compatibility'**
  String get faceCompatibilityDescription;

  /// No description provided for @palmCompatibilityDescription.
  ///
  /// In en, this message translates to:
  /// **'Upload palm photos to\nanalyze compatibility'**
  String get palmCompatibilityDescription;

  /// No description provided for @analysisMethodSelection.
  ///
  /// In en, this message translates to:
  /// **'Select Analysis Method'**
  String get analysisMethodSelection;

  /// No description provided for @faceCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Face Compatibility'**
  String get faceCompatibility;

  /// No description provided for @faceAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Face Reading'**
  String get faceAnalysis;

  /// No description provided for @palmCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Palm Compatibility'**
  String get palmCompatibility;

  /// No description provided for @palmAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading'**
  String get palmAnalysis;

  /// No description provided for @firstPerson.
  ///
  /// In en, this message translates to:
  /// **'First Person'**
  String get firstPerson;

  /// No description provided for @secondPerson.
  ///
  /// In en, this message translates to:
  /// **'Second Person'**
  String get secondPerson;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @analyzeCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Analyze Compatibility'**
  String get analyzeCompatibility;

  /// No description provided for @analyzePalmCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Analyze Palm Compatibility'**
  String get analyzePalmCompatibility;

  /// No description provided for @analyzingCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Analyzing compatibility...'**
  String get analyzingCompatibility;

  /// No description provided for @analyzingPalmCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Analyzing palm compatibility...'**
  String get analyzingPalmCompatibility;

  /// No description provided for @compatibilityAnalysisResult.
  ///
  /// In en, this message translates to:
  /// **'Compatibility Results'**
  String get compatibilityAnalysisResult;

  /// No description provided for @palmCompatibilityAnalysisResult.
  ///
  /// In en, this message translates to:
  /// **'Palm Compatibility Results'**
  String get palmCompatibilityAnalysisResult;

  /// No description provided for @compatibilityAnalysisError.
  ///
  /// In en, this message translates to:
  /// **'Compatibility error: {error}'**
  String compatibilityAnalysisError(Object error);

  /// No description provided for @reportContent.
  ///
  /// In en, this message translates to:
  /// **'Report Content'**
  String get reportContent;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Inappropriate Content'**
  String get reportTitle;

  /// No description provided for @reportDescription.
  ///
  /// In en, this message translates to:
  /// **'If you found inappropriate or offensive content, please let us know.'**
  String get reportDescription;

  /// No description provided for @reportReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Please describe the reason for reporting...'**
  String get reportReasonHint;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @reportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted successfully'**
  String get reportSubmitted;

  /// No description provided for @reportError.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit report: {error}'**
  String reportError(Object error);

  /// No description provided for @adWatchedAutoAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Ad watched - starting analysis automatically.'**
  String get adWatchedAutoAnalysis;

  /// No description provided for @adSkippedPalmMessage.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to access palm reading. Please press the button again.'**
  String get adSkippedPalmMessage;

  /// No description provided for @adSkippedFaceMessage.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to access face reading. Please press the button again.'**
  String get adSkippedFaceMessage;

  /// No description provided for @adLoadingPalmMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try palm reading again shortly.'**
  String get adLoadingPalmMessage;

  /// No description provided for @adLoadingFaceMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try face reading again shortly.'**
  String get adLoadingFaceMessage;

  /// No description provided for @adNotWatchedMessage.
  ///
  /// In en, this message translates to:
  /// **'Ad not watched. Please press the analysis button again or watch the ad.'**
  String get adNotWatchedMessage;

  /// No description provided for @adLoadingWaitMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try again in a moment.'**
  String get adLoadingWaitMessage;

  /// No description provided for @copyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy failed: {error}'**
  String copyFailed(Object error);

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Share failed: {error}'**
  String shareFailed(Object error);

  /// No description provided for @reportProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing report...'**
  String get reportProcessing;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred.'**
  String get unknownError;

  /// No description provided for @profileSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile Settings'**
  String get profileSettings;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameHint;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @birthDateHint.
  ///
  /// In en, this message translates to:
  /// **'Select your birth date'**
  String get birthDateHint;

  /// No description provided for @birthTime.
  ///
  /// In en, this message translates to:
  /// **'Birth Time'**
  String get birthTime;

  /// No description provided for @birthTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Select your birth time'**
  String get birthTimeHint;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @profileInfo.
  ///
  /// In en, this message translates to:
  /// **'Profile Information'**
  String get profileInfo;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfile;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved successfully.'**
  String get profileSaved;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get enterName;

  /// No description provided for @selectBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Please select your birth date.'**
  String get selectBirthDate;

  /// No description provided for @selectBirthTime.
  ///
  /// In en, this message translates to:
  /// **'Please select your birth time.'**
  String get selectBirthTime;

  /// No description provided for @selectGender.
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
  /// **'Fortune Profile'**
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
  /// **'Four Pillars Reading'**
  String get sajuFortune;

  /// No description provided for @sajuFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'Discover your born destiny through birth data'**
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
  /// **'Check your body, mind & brain condition'**
  String get biorhythmDescription;

  /// No description provided for @todayFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'Today\'s energy and fortune awaiting you'**
  String get todayFortuneDescription;

  /// No description provided for @monthlyFortuneDescription.
  ///
  /// In en, this message translates to:
  /// **'This month\'s key trends and lucky timing'**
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
  /// **'Watch the ad to see today\'s fortune.'**
  String get todayFortuneAdRequired;

  /// No description provided for @monthlyFortuneAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to see monthly fortune.'**
  String get monthlyFortuneAdRequired;

  /// No description provided for @palmAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to access palm reading.\nPlease try again.'**
  String get palmAdRequired;

  /// No description provided for @sajuAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to access Four Pillars reading.\nPlease try again.'**
  String get sajuAdRequired;

  /// No description provided for @compatibilityAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to access compatibility reading.\nPlease try again.'**
  String get compatibilityAdRequired;

  /// No description provided for @analyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing'**
  String get analyzing;

  /// No description provided for @calculatingBiorhythm.
  ///
  /// In en, this message translates to:
  /// **'Calculating biorhythm...'**
  String get calculatingBiorhythm;

  /// No description provided for @generatingTodayFortune.
  ///
  /// In en, this message translates to:
  /// **'Generating today\'s fortune\nbased on your profile...'**
  String get generatingTodayFortune;

  /// No description provided for @generatingMonthlyFortune.
  ///
  /// In en, this message translates to:
  /// **'Generating monthly fortune\nbased on your profile...'**
  String get generatingMonthlyFortune;

  /// No description provided for @analyzeBiorhythm.
  ///
  /// In en, this message translates to:
  /// **'Check Biorhythm'**
  String get analyzeBiorhythm;

  /// No description provided for @generateTodayFortune.
  ///
  /// In en, this message translates to:
  /// **'See Today\'s Fortune'**
  String get generateTodayFortune;

  /// No description provided for @generateMonthlyFortune.
  ///
  /// In en, this message translates to:
  /// **'See Monthly Fortune'**
  String get generateMonthlyFortune;

  /// No description provided for @biorhythmAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'Analyze your body, mind, and brain\nrhythms based on your birth date.'**
  String get biorhythmAnalysisDescription;

  /// No description provided for @todayFortuneAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'AI generates today\'s fortune\nbased on your profile.'**
  String get todayFortuneAnalysisDescription;

  /// No description provided for @monthlyFortuneAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'AI generates monthly fortune\nbased on your profile.'**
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
  /// **'Please register palm photos\nto access {feature}.'**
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
  /// **'Fortune Results'**
  String get fortuneResult;

  /// No description provided for @fortuneDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'* For entertainment and self-reflection only.'**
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

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @viewFortune.
  ///
  /// In en, this message translates to:
  /// **'See Fortune'**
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

  /// No description provided for @dailyFortune.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Fortune'**
  String get dailyFortune;

  /// No description provided for @analysisInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Analysis Interrupted'**
  String get analysisInterrupted;

  /// No description provided for @analysisInterruptedMessage.
  ///
  /// In en, this message translates to:
  /// **'Currently reading your fortune.\nDo you want to stop and exit?'**
  String get analysisInterruptedMessage;

  /// No description provided for @continueAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Continue Analysis'**
  String get continueAnalysis;

  /// No description provided for @stopAndExit.
  ///
  /// In en, this message translates to:
  /// **'Stop and Exit'**
  String get stopAndExit;

  /// No description provided for @estimatedTime.
  ///
  /// In en, this message translates to:
  /// **'Estimated time: about {seconds} seconds'**
  String estimatedTime(Object seconds);

  /// No description provided for @almostDone.
  ///
  /// In en, this message translates to:
  /// **'Almost done...'**
  String get almostDone;

  /// No description provided for @couplePalmCompatibilityAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Palm Compatibility Reading'**
  String get couplePalmCompatibilityAnalysis;

  /// No description provided for @adSkippedCompatibilityMessage.
  ///
  /// In en, this message translates to:
  /// **'You need to watch the ad to analyze compatibility. Please press the button again.'**
  String get adSkippedCompatibilityMessage;

  /// No description provided for @adLoadingCompatibilityMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading ad. Please try compatibility analysis again in a moment.'**
  String get adLoadingCompatibilityMessage;

  /// No description provided for @biorhythmAllHigh.
  ///
  /// In en, this message translates to:
  /// **'All rhythms are at their peak! Perfect time for important decisions or new challenges.'**
  String get biorhythmAllHigh;

  /// No description provided for @biorhythmAllLow.
  ///
  /// In en, this message translates to:
  /// **'All rhythms are low. Focus on rest and recharging today.'**
  String get biorhythmAllLow;

  /// No description provided for @biorhythmPhysicalHigh.
  ///
  /// In en, this message translates to:
  /// **'Physical rhythm is active. Good time for exercise or active tasks.'**
  String get biorhythmPhysicalHigh;

  /// No description provided for @biorhythmEmotionalHigh.
  ///
  /// In en, this message translates to:
  /// **'Emotional rhythm is good. Focus on creative activities or communication.'**
  String get biorhythmEmotionalHigh;

  /// No description provided for @biorhythmIntellectualHigh.
  ///
  /// In en, this message translates to:
  /// **'Intellectual rhythm is excellent. Great day for learning or solving complex problems.'**
  String get biorhythmIntellectualHigh;

  /// No description provided for @biorhythmStable.
  ///
  /// In en, this message translates to:
  /// **'Today is stable. Maintain routine activities and find balance.'**
  String get biorhythmStable;

  /// No description provided for @profileInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s Information'**
  String profileInfoTitle(Object name);

  /// No description provided for @sajuAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars Reading'**
  String get sajuAnalysisTitle;

  /// No description provided for @sajuAnalysisDescription.
  ///
  /// In en, this message translates to:
  /// **'AI generates Four Pillars reading from your birth data.\nChinese name adds Five Elements analysis.'**
  String get sajuAnalysisDescription;

  /// No description provided for @sajuProfileRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile to see Four Pillars reading.'**
  String get sajuProfileRequiredMessage;

  /// No description provided for @viewSajuFortune.
  ///
  /// In en, this message translates to:
  /// **'See Four Pillars Reading'**
  String get viewSajuFortune;

  /// No description provided for @analyzingSaju.
  ///
  /// In en, this message translates to:
  /// **'Generating Four Pillars reading...'**
  String get analyzingSaju;

  /// No description provided for @sajuResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars Reading'**
  String get sajuResultTitle;

  /// No description provided for @adSkippedSajuMessage.
  ///
  /// In en, this message translates to:
  /// **'Please watch the ad to view Four Pillars reading.'**
  String get adSkippedSajuMessage;

  /// No description provided for @fortuneGenerationError.
  ///
  /// In en, this message translates to:
  /// **'Error generating fortune: {error}'**
  String fortuneGenerationError(Object error);

  /// No description provided for @shareSajuTitle.
  ///
  /// In en, this message translates to:
  /// **'My Four Pillars Reading'**
  String get shareSajuTitle;

  /// No description provided for @shareAppFooter.
  ///
  /// In en, this message translates to:
  /// **'- Fortella Fortune Reading'**
  String get shareAppFooter;

  /// No description provided for @shareTodayFortuneTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s Today\'s Fortune ({date})'**
  String shareTodayFortuneTitle(Object date, Object name);

  /// No description provided for @shareMonthlyFortuneTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s {month} Fortune'**
  String shareMonthlyFortuneTitle(Object month, Object name);

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @partnerProfile.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get partnerProfile;

  /// No description provided for @profileRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile Information Required'**
  String get profileRequiredTitle;

  /// No description provided for @destinyMatch.
  ///
  /// In en, this message translates to:
  /// **'Destiny Match'**
  String get destinyMatch;

  /// No description provided for @findDestinyMatch.
  ///
  /// In en, this message translates to:
  /// **'Find Your Match'**
  String get findDestinyMatch;

  /// No description provided for @chatList.
  ///
  /// In en, this message translates to:
  /// **'Chat List'**
  String get chatList;

  /// No description provided for @searchingDestiny.
  ///
  /// In en, this message translates to:
  /// **'Finding compatible matches...'**
  String get searchingDestiny;

  /// No description provided for @noMatchesFound.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get noMatchesFound;

  /// No description provided for @tryAgainLater.
  ///
  /// In en, this message translates to:
  /// **'Please try again later'**
  String get tryAgainLater;

  /// No description provided for @completeProfileFirst.
  ///
  /// In en, this message translates to:
  /// **'Please complete your profile first'**
  String get completeProfileFirst;

  /// No description provided for @profileRequiredInfoMatching.
  ///
  /// In en, this message translates to:
  /// **'Name, birth date, birth time, and gender\nare required.'**
  String get profileRequiredInfoMatching;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @compatibilityAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Compatibility Results'**
  String get compatibilityAnalysis;

  /// No description provided for @matchRequest.
  ///
  /// In en, this message translates to:
  /// **'Match Request'**
  String get matchRequest;

  /// No description provided for @matchRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Match request sent to {name}!'**
  String matchRequestSent(Object name);

  /// No description provided for @matchRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Match request failed. Please try again.'**
  String get matchRequestFailed;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @zodiacCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Zodiac'**
  String get zodiacCompatibility;

  /// No description provided for @chineseZodiacCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Chinese Zodiac'**
  String get chineseZodiacCompatibility;

  /// No description provided for @sajuCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars'**
  String get sajuCompatibility;

  /// No description provided for @ageCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageCompatibility;

  /// No description provided for @compatibilityAnalysisFor.
  ///
  /// In en, this message translates to:
  /// **'Compatibility with {name}'**
  String compatibilityAnalysisFor(Object name);

  /// No description provided for @sajuBasedCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars compatibility'**
  String get sajuBasedCompatibility;

  /// No description provided for @totalAdvice.
  ///
  /// In en, this message translates to:
  /// **'Overall Advice'**
  String get totalAdvice;

  /// No description provided for @perfectMatch.
  ///
  /// In en, this message translates to:
  /// **'Perfect Match'**
  String get perfectMatch;

  /// No description provided for @goodMatch.
  ///
  /// In en, this message translates to:
  /// **'High Fit'**
  String get goodMatch;

  /// No description provided for @averageMatch.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get averageMatch;

  /// No description provided for @needsEffort.
  ///
  /// In en, this message translates to:
  /// **'Needs Effort'**
  String get needsEffort;

  /// No description provided for @notCompatible.
  ///
  /// In en, this message translates to:
  /// **'Not Compatible'**
  String get notCompatible;

  /// No description provided for @bornInYear.
  ///
  /// In en, this message translates to:
  /// **'Born in {year}'**
  String bornInYear(Object year);

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'{score} pts'**
  String points(Object score);

  /// No description provided for @scoreOutOf.
  ///
  /// In en, this message translates to:
  /// **'{score}/{max} pts'**
  String scoreOutOf(Object max, Object score);

  /// No description provided for @me.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get me;

  /// No description provided for @partner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get partner;

  /// No description provided for @cannotAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Cannot analyze'**
  String get cannotAnalyze;

  /// No description provided for @sajuFourPillars.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars (四柱) Reading'**
  String get sajuFourPillars;

  /// No description provided for @dayPillar.
  ///
  /// In en, this message translates to:
  /// **'Day Pillar'**
  String get dayPillar;

  /// No description provided for @yearPillar.
  ///
  /// In en, this message translates to:
  /// **'Year Pillar'**
  String get yearPillar;

  /// No description provided for @monthPillar.
  ///
  /// In en, this message translates to:
  /// **'Month Pillar'**
  String get monthPillar;

  /// No description provided for @hourPillar.
  ///
  /// In en, this message translates to:
  /// **'Hour Pillar'**
  String get hourPillar;

  /// No description provided for @spouseDestiny.
  ///
  /// In en, this message translates to:
  /// **'Partner traits'**
  String get spouseDestiny;

  /// No description provided for @ancestorDestiny.
  ///
  /// In en, this message translates to:
  /// **'Family background'**
  String get ancestorDestiny;

  /// No description provided for @parentDestiny.
  ///
  /// In en, this message translates to:
  /// **'Upbringing'**
  String get parentDestiny;

  /// No description provided for @childDestiny.
  ///
  /// In en, this message translates to:
  /// **'Later-life focus'**
  String get childDestiny;

  /// No description provided for @zodiacCompatibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Zodiac Compatibility'**
  String get zodiacCompatibilityTitle;

  /// No description provided for @chineseZodiacCompatibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Chinese Zodiac Compatibility'**
  String get chineseZodiacCompatibilityTitle;

  /// No description provided for @ageCompatibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Age Analysis'**
  String get ageCompatibilityTitle;

  /// No description provided for @heavenlyStem.
  ///
  /// In en, this message translates to:
  /// **'Heavenly Stem'**
  String get heavenlyStem;

  /// No description provided for @earthlyBranch.
  ///
  /// In en, this message translates to:
  /// **'Earthly Branch'**
  String get earthlyBranch;

  /// No description provided for @analyzingSajuInfo.
  ///
  /// In en, this message translates to:
  /// **'Analyzing Birth Profile information...'**
  String get analyzingSajuInfo;

  /// No description provided for @loadingDetailInfo.
  ///
  /// In en, this message translates to:
  /// **'Loading detailed information...'**
  String get loadingDetailInfo;

  /// No description provided for @gradeDescriptionPerfect.
  ///
  /// In en, this message translates to:
  /// **'Very high fit. You complement each other well.'**
  String get gradeDescriptionPerfect;

  /// No description provided for @gradeDescriptionGood.
  ///
  /// In en, this message translates to:
  /// **'High fit. You have many matching aspects.'**
  String get gradeDescriptionGood;

  /// No description provided for @gradeDescriptionAverage.
  ///
  /// In en, this message translates to:
  /// **'Moderate fit. With effort, you can build a good relationship.'**
  String get gradeDescriptionAverage;

  /// No description provided for @gradeDescriptionChallenge.
  ///
  /// In en, this message translates to:
  /// **'A challenging combination. Understanding each other requires effort.'**
  String get gradeDescriptionChallenge;

  /// No description provided for @gradeDescriptionDifficult.
  ///
  /// In en, this message translates to:
  /// **'Conflicting tendencies. Understanding and patience can help.'**
  String get gradeDescriptionDifficult;

  /// No description provided for @advicePerfect.
  ///
  /// In en, this message translates to:
  /// **'Fit is very high. Highlight each other\'s strengths to keep the relationship stable.'**
  String get advicePerfect;

  /// No description provided for @adviceGood.
  ///
  /// In en, this message translates to:
  /// **'Fit is good. Open communication deepens understanding.'**
  String get adviceGood;

  /// No description provided for @adviceAverage.
  ///
  /// In en, this message translates to:
  /// **'Fit is moderate. Respecting differences helps the relationship grow.'**
  String get adviceAverage;

  /// No description provided for @adviceChallenge.
  ///
  /// In en, this message translates to:
  /// **'A challenging combination, but not impossible. Understanding differences is key.'**
  String get adviceChallenge;

  /// No description provided for @adviceDifficult.
  ///
  /// In en, this message translates to:
  /// **'A challenging combination. Patience and care can strengthen the bond.'**
  String get adviceDifficult;

  /// No description provided for @bornYear.
  ///
  /// In en, this message translates to:
  /// **'born'**
  String get bornYear;

  /// No description provided for @findDestinyMatchDescription.
  ///
  /// In en, this message translates to:
  /// **'Find someone destined for you'**
  String get findDestinyMatchDescription;

  /// No description provided for @chatListDescription.
  ///
  /// In en, this message translates to:
  /// **'Chat with your matched partners'**
  String get chatListDescription;

  /// No description provided for @chineseZodiacSuffix.
  ///
  /// In en, this message translates to:
  /// **''**
  String get chineseZodiacSuffix;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select a country'**
  String get selectCountry;

  /// No description provided for @countrySouthKorea.
  ///
  /// In en, this message translates to:
  /// **'South Korea'**
  String get countrySouthKorea;

  /// No description provided for @countryUSA.
  ///
  /// In en, this message translates to:
  /// **'USA'**
  String get countryUSA;

  /// No description provided for @countryChina.
  ///
  /// In en, this message translates to:
  /// **'China'**
  String get countryChina;

  /// No description provided for @countryJapan.
  ///
  /// In en, this message translates to:
  /// **'Japan'**
  String get countryJapan;

  /// No description provided for @countryUK.
  ///
  /// In en, this message translates to:
  /// **'UK'**
  String get countryUK;

  /// No description provided for @countryFrance.
  ///
  /// In en, this message translates to:
  /// **'France'**
  String get countryFrance;

  /// No description provided for @countryGermany.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get countryGermany;

  /// No description provided for @countryCanada.
  ///
  /// In en, this message translates to:
  /// **'Canada'**
  String get countryCanada;

  /// No description provided for @countryAustralia.
  ///
  /// In en, this message translates to:
  /// **'Australia'**
  String get countryAustralia;

  /// No description provided for @countryTaiwan.
  ///
  /// In en, this message translates to:
  /// **'Taiwan'**
  String get countryTaiwan;

  /// No description provided for @countryHongKong.
  ///
  /// In en, this message translates to:
  /// **'Hong Kong'**
  String get countryHongKong;

  /// No description provided for @countrySingapore.
  ///
  /// In en, this message translates to:
  /// **'Singapore'**
  String get countrySingapore;

  /// No description provided for @countryThailand.
  ///
  /// In en, this message translates to:
  /// **'Thailand'**
  String get countryThailand;

  /// No description provided for @countryVietnam.
  ///
  /// In en, this message translates to:
  /// **'Vietnam'**
  String get countryVietnam;

  /// No description provided for @countryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get countryOther;

  /// No description provided for @elementFire.
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get elementFire;

  /// No description provided for @elementEarth.
  ///
  /// In en, this message translates to:
  /// **'Earth'**
  String get elementEarth;

  /// No description provided for @elementAir.
  ///
  /// In en, this message translates to:
  /// **'Air'**
  String get elementAir;

  /// No description provided for @elementWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get elementWater;

  /// No description provided for @elementUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get elementUnknown;

  /// No description provided for @relationSameElement.
  ///
  /// In en, this message translates to:
  /// **'Same Element (High Fit)'**
  String get relationSameElement;

  /// No description provided for @relationCompatible.
  ///
  /// In en, this message translates to:
  /// **'Compatible'**
  String get relationCompatible;

  /// No description provided for @relationConflicting.
  ///
  /// In en, this message translates to:
  /// **'Conflicting'**
  String get relationConflicting;

  /// No description provided for @relationNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get relationNeutral;

  /// No description provided for @relationCannotAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Cannot Analyze'**
  String get relationCannotAnalyze;

  /// No description provided for @zodiacDescSameElement.
  ///
  /// In en, this message translates to:
  /// **'Both of you share the {element} element, meaning your personalities and values align well. You can form deep bonds and understand each other intuitively.'**
  String zodiacDescSameElement(Object element);

  /// No description provided for @zodiacDescCompatible.
  ///
  /// In en, this message translates to:
  /// **'{elementA} and {elementB} complement each other. You can bring out each other\'s strengths and fill in the gaps.'**
  String zodiacDescCompatible(Object elementA, Object elementB);

  /// No description provided for @zodiacDescConflicting.
  ///
  /// In en, this message translates to:
  /// **'{elementA} and {elementB} may clash. Different tendencies can cause conflicts, but with effort, you can find balance.'**
  String zodiacDescConflicting(Object elementA, Object elementB);

  /// No description provided for @zodiacDescNeutral.
  ///
  /// In en, this message translates to:
  /// **'{elementA} and {elementB} have a neutral relationship. Neither particularly good nor bad, your relationship can grow with mutual effort.'**
  String zodiacDescNeutral(Object elementA, Object elementB);

  /// No description provided for @zodiacDescNoInfo.
  ///
  /// In en, this message translates to:
  /// **'Zodiac sign information insufficient for accurate analysis.'**
  String get zodiacDescNoInfo;

  /// No description provided for @noInfo.
  ///
  /// In en, this message translates to:
  /// **'No Info'**
  String get noInfo;

  /// No description provided for @chineseZodiacRelationSamhap.
  ///
  /// In en, this message translates to:
  /// **'High Alignment'**
  String get chineseZodiacRelationSamhap;

  /// No description provided for @chineseZodiacRelationYukhap.
  ///
  /// In en, this message translates to:
  /// **'Steady Alignment'**
  String get chineseZodiacRelationYukhap;

  /// No description provided for @chineseZodiacRelationSangchung.
  ///
  /// In en, this message translates to:
  /// **'Potential Tension'**
  String get chineseZodiacRelationSangchung;

  /// No description provided for @chineseZodiacRelationNormal.
  ///
  /// In en, this message translates to:
  /// **'Neutral Alignment'**
  String get chineseZodiacRelationNormal;

  /// No description provided for @chineseZodiacDescSamhap.
  ///
  /// In en, this message translates to:
  /// **'{zodiacA} and {zodiacB} show a high alignment pattern. Your energies align well and create synergy.'**
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB);

  /// No description provided for @chineseZodiacDescYukhap.
  ///
  /// In en, this message translates to:
  /// **'{zodiacA} and {zodiacB} show a steady alignment pattern that supports closeness.'**
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB);

  /// No description provided for @chineseZodiacDescSangchung.
  ///
  /// In en, this message translates to:
  /// **'{zodiacA} and {zodiacB} may have conflicting tendencies. With understanding and consideration, you can still build a good relationship.'**
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB);

  /// No description provided for @chineseZodiacDescNormal.
  ///
  /// In en, this message translates to:
  /// **'{zodiacA} and {zodiacB} show a neutral alignment pattern. With mutual effort, you can build a good relationship.'**
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB);

  /// No description provided for @chineseZodiacDescNoInfo.
  ///
  /// In en, this message translates to:
  /// **'Chinese zodiac information insufficient for accurate analysis.'**
  String get chineseZodiacDescNoInfo;

  /// No description provided for @ageRelationPeers.
  ///
  /// In en, this message translates to:
  /// **'Peers (Optimal)'**
  String get ageRelationPeers;

  /// No description provided for @ageRelationModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate Difference'**
  String get ageRelationModerate;

  /// No description provided for @ageRelationSomeDiff.
  ///
  /// In en, this message translates to:
  /// **'Some Difference'**
  String get ageRelationSomeDiff;

  /// No description provided for @ageRelationLargeDiff.
  ///
  /// In en, this message translates to:
  /// **'Large Difference'**
  String get ageRelationLargeDiff;

  /// No description provided for @ageDescPeers.
  ///
  /// In en, this message translates to:
  /// **'{diff} year difference - you\'re similar in age. As the same generation, you can easily share culture and values, forming an equal relationship.'**
  String ageDescPeers(Object diff);

  /// No description provided for @ageDescModerate.
  ///
  /// In en, this message translates to:
  /// **'{diff} year difference is an appropriate age gap. You can share different experiences while not having a significant generation gap.'**
  String ageDescModerate(Object diff);

  /// No description provided for @ageDescSomeDiff.
  ///
  /// In en, this message translates to:
  /// **'{diff} year difference. You may feel a generation gap, but different perspectives can bring freshness to the relationship.'**
  String ageDescSomeDiff(Object diff);

  /// No description provided for @ageDescLargeDiff.
  ///
  /// In en, this message translates to:
  /// **'{diff} year difference is significant. There may be generational value differences, but mutual respect and understanding can overcome this.'**
  String ageDescLargeDiff(Object diff);

  /// No description provided for @ageDescNoInfo.
  ///
  /// In en, this message translates to:
  /// **'Age information is insufficient for accurate analysis.'**
  String get ageDescNoInfo;

  /// No description provided for @ageYearsOld.
  ///
  /// In en, this message translates to:
  /// **'{age} years old'**
  String ageYearsOld(Object age);

  /// No description provided for @sajuDescExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent Four Pillars compatibility. Your energies align for a stable relationship.'**
  String get sajuDescExcellent;

  /// No description provided for @sajuDescGood.
  ///
  /// In en, this message translates to:
  /// **'Good Four Pillars compatibility. With effort, a strong relationship is possible.'**
  String get sajuDescGood;

  /// No description provided for @sajuDescAverage.
  ///
  /// In en, this message translates to:
  /// **'Average Four Pillars compatibility. Acknowledging differences is key.'**
  String get sajuDescAverage;

  /// No description provided for @sajuDescChallenging.
  ///
  /// In en, this message translates to:
  /// **'A challenging Four Pillars match. But it\'s just a guide — love and effort overcome all.'**
  String get sajuDescChallenging;

  /// No description provided for @sajuDescNoInfo.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars data insufficient for accurate analysis.'**
  String get sajuDescNoInfo;

  /// No description provided for @pillarDayImportance.
  ///
  /// In en, this message translates to:
  /// **'The Day Pillar represents core traits and partner dynamics.'**
  String get pillarDayImportance;

  /// No description provided for @pillarYearImportance.
  ///
  /// In en, this message translates to:
  /// **'The Year Pillar represents family background and early environment.'**
  String get pillarYearImportance;

  /// No description provided for @pillarMonthImportance.
  ///
  /// In en, this message translates to:
  /// **'The Month Pillar represents upbringing and early adult patterns.'**
  String get pillarMonthImportance;

  /// No description provided for @pillarHourImportance.
  ///
  /// In en, this message translates to:
  /// **'The Hour Pillar represents later-life patterns.'**
  String get pillarHourImportance;

  /// No description provided for @pillarDescExcellent.
  ///
  /// In en, this message translates to:
  /// **'{pillar} matches excellently! Both Heavenly Stem and Earthly Branch are harmonious. {importance}'**
  String pillarDescExcellent(Object importance, Object pillar);

  /// No description provided for @pillarDescGood.
  ///
  /// In en, this message translates to:
  /// **'{pillar} is reasonably good. {importance}'**
  String pillarDescGood(Object importance, Object pillar);

  /// No description provided for @pillarDescSomeConflict.
  ///
  /// In en, this message translates to:
  /// **'{pillar} has some conflicts. {importance}'**
  String pillarDescSomeConflict(Object importance, Object pillar);

  /// No description provided for @pillarDescConflict.
  ///
  /// In en, this message translates to:
  /// **'{pillar} has conflicts requiring attention. But this can be overcome with effort. {importance}'**
  String pillarDescConflict(Object importance, Object pillar);

  /// No description provided for @pillarDescNoInfo.
  ///
  /// In en, this message translates to:
  /// **'{pillar} information is insufficient. {importance}'**
  String pillarDescNoInfo(Object importance, Object pillar);

  /// No description provided for @stemRelationHap.
  ///
  /// In en, this message translates to:
  /// **'Heavenly Stem Harmony - Attracted to each other'**
  String get stemRelationHap;

  /// No description provided for @stemRelationChung.
  ///
  /// In en, this message translates to:
  /// **'Heavenly Stem Clash - Conflicting'**
  String get stemRelationChung;

  /// No description provided for @stemRelationNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal Relationship'**
  String get stemRelationNormal;

  /// No description provided for @branchRelationHap.
  ///
  /// In en, this message translates to:
  /// **'Earthly Branch Harmony - Harmonious'**
  String get branchRelationHap;

  /// No description provided for @branchRelationChung.
  ///
  /// In en, this message translates to:
  /// **'Earthly Branch Clash - Conflicting'**
  String get branchRelationChung;

  /// No description provided for @branchRelationNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal Relationship'**
  String get branchRelationNormal;

  /// No description provided for @matchRequests.
  ///
  /// In en, this message translates to:
  /// **'Match Requests'**
  String get matchRequests;

  /// No description provided for @matchRequestsDescription.
  ///
  /// In en, this message translates to:
  /// **'Check incoming match requests'**
  String get matchRequestsDescription;

  /// No description provided for @noMatchRequests.
  ///
  /// In en, this message translates to:
  /// **'No match requests received'**
  String get noMatchRequests;

  /// No description provided for @matchRequestFrom.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a match request'**
  String matchRequestFrom(Object name);

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @acceptMatch.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptMatch;

  /// No description provided for @rejectMatch.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectMatch;

  /// No description provided for @matchAccepted.
  ///
  /// In en, this message translates to:
  /// **'Match request accepted'**
  String get matchAccepted;

  /// No description provided for @matchRejected.
  ///
  /// In en, this message translates to:
  /// **'Match request rejected'**
  String get matchRejected;

  /// No description provided for @matchActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed. Please try again'**
  String get matchActionFailed;

  /// No description provided for @userProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get userProfile;

  /// No description provided for @basicInfo.
  ///
  /// In en, this message translates to:
  /// **'Basic Info'**
  String get basicInfo;

  /// No description provided for @requestedAt.
  ///
  /// In en, this message translates to:
  /// **'Requested at'**
  String get requestedAt;

  /// No description provided for @noProfileData.
  ///
  /// In en, this message translates to:
  /// **'No profile data available'**
  String get noProfileData;

  /// No description provided for @acceptedMatches.
  ///
  /// In en, this message translates to:
  /// **'Accepted Matches'**
  String get acceptedMatches;

  /// No description provided for @acceptedMatchesDescription.
  ///
  /// In en, this message translates to:
  /// **'People who accepted your requests'**
  String get acceptedMatchesDescription;

  /// No description provided for @noAcceptedMatches.
  ///
  /// In en, this message translates to:
  /// **'No accepted matches yet'**
  String get noAcceptedMatches;

  /// No description provided for @matchAcceptedBy.
  ///
  /// In en, this message translates to:
  /// **'{name} accepted your match request'**
  String matchAcceptedBy(Object name);

  /// No description provided for @acceptedAt.
  ///
  /// In en, this message translates to:
  /// **'Accepted at'**
  String get acceptedAt;

  /// No description provided for @incomingRequests.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get incomingRequests;

  /// No description provided for @acceptedNotifications.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get acceptedNotifications;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabReadings.
  ///
  /// In en, this message translates to:
  /// **'Fortune'**
  String get tabReadings;

  /// No description provided for @tabMatching.
  ///
  /// In en, this message translates to:
  /// **'Matching'**
  String get tabMatching;

  /// No description provided for @tabChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get tabChat;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @readingsHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Fortune Menu'**
  String get readingsHubTitle;

  /// No description provided for @readingsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get readingsSectionTitle;

  /// No description provided for @dailyInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Fortune'**
  String get dailyInsightsTitle;

  /// No description provided for @relationshipInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get relationshipInsightsTitle;

  /// No description provided for @connectSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get connectSectionTitle;

  /// No description provided for @homeGreetingTitle.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get homeGreetingTitle;

  /// No description provided for @homeGreetingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check your fortune for today.'**
  String get homeGreetingSubtitle;

  /// No description provided for @startInsight.
  ///
  /// In en, this message translates to:
  /// **'See Fortune'**
  String get startInsight;

  /// No description provided for @noActiveChats.
  ///
  /// In en, this message translates to:
  /// **'No active chats yet'**
  String get noActiveChats;

  /// No description provided for @chatStartPrompt.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation'**
  String get chatStartPrompt;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get chatInputHint;

  /// No description provided for @handInsightTitle.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading'**
  String get handInsightTitle;

  /// No description provided for @handInsightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Capture your palm and let AI read your lines.'**
  String get handInsightSubtitle;

  /// No description provided for @handInsightCaptureTitle.
  ///
  /// In en, this message translates to:
  /// **'Capture Hand Photo'**
  String get handInsightCaptureTitle;

  /// No description provided for @handInsightCaptureHint.
  ///
  /// In en, this message translates to:
  /// **'Use a clear, well-lit photo of your palm.'**
  String get handInsightCaptureHint;

  /// No description provided for @handInsightSideTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Hand Side'**
  String get handInsightSideTitle;

  /// No description provided for @handInsightAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Read My Palm'**
  String get handInsightAnalyze;

  /// No description provided for @handInsightResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading Report'**
  String get handInsightResultTitle;

  /// No description provided for @handInsightEducationNote.
  ///
  /// In en, this message translates to:
  /// **'Educational overlays based on visible hand structures and cultural references. No future prediction.'**
  String get handInsightEducationNote;

  /// No description provided for @handInsightSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get handInsightSummaryTitle;

  /// No description provided for @handInsightExploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore Lines'**
  String get handInsightExploreTitle;

  /// No description provided for @handInsightDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Line Details'**
  String get handInsightDetailTitle;

  /// No description provided for @lineCardAnatomyTitle.
  ///
  /// In en, this message translates to:
  /// **'Anatomy'**
  String get lineCardAnatomyTitle;

  /// No description provided for @lineCardHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'History & Culture'**
  String get lineCardHistoryTitle;

  /// No description provided for @lineCardPracticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Reflection Practice'**
  String get lineCardPracticeTitle;

  /// No description provided for @summaryCard1Title.
  ///
  /// In en, this message translates to:
  /// **'Observation Focus'**
  String get summaryCard1Title;

  /// No description provided for @summaryCard1Body.
  ///
  /// In en, this message translates to:
  /// **'Notice overall palm shape, skin texture, and major creases before reading details.'**
  String get summaryCard1Body;

  /// No description provided for @summaryCard2Title.
  ///
  /// In en, this message translates to:
  /// **'Line Variation'**
  String get summaryCard2Title;

  /// No description provided for @summaryCard2Body.
  ///
  /// In en, this message translates to:
  /// **'Line depth and continuity vary naturally; differences often reflect movement, work, and habits.'**
  String get summaryCard2Body;

  /// No description provided for @summaryCard3Title.
  ///
  /// In en, this message translates to:
  /// **'Context Matters'**
  String get summaryCard3Title;

  /// No description provided for @summaryCard3Body.
  ///
  /// In en, this message translates to:
  /// **'Cultural interpretations differ by region and era; treat them as stories, not facts.'**
  String get summaryCard3Body;

  /// No description provided for @summaryCard4Title.
  ///
  /// In en, this message translates to:
  /// **'Self-Reflection'**
  String get summaryCard4Title;

  /// No description provided for @summaryCard4Body.
  ///
  /// In en, this message translates to:
  /// **'Use overlays to reflect on habits, stress, and communication style.'**
  String get summaryCard4Body;

  /// No description provided for @summaryCard5Title.
  ///
  /// In en, this message translates to:
  /// **'Care & Awareness'**
  String get summaryCard5Title;

  /// No description provided for @summaryCard5Body.
  ///
  /// In en, this message translates to:
  /// **'If you notice irritation or pain, prioritize care and consult professionals when needed.'**
  String get summaryCard5Body;

  /// No description provided for @lineLifeTitle.
  ///
  /// In en, this message translates to:
  /// **'Life Line'**
  String get lineLifeTitle;

  /// No description provided for @lineLifeSummary.
  ///
  /// In en, this message translates to:
  /// **'A prominent arc near the thumb. Often used to discuss vitality in cultural readings.'**
  String get lineLifeSummary;

  /// No description provided for @lifeAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'This line follows natural flexion creases created by thumb movement and grip.'**
  String get lifeAnatomyBody;

  /// No description provided for @lifeHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Many traditions link it to vitality; modern views treat it as symbolic storytelling.'**
  String get lifeHistoryBody;

  /// No description provided for @lifePracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Check rest, movement, and routines that support steady energy.'**
  String get lifePracticeBody;

  /// No description provided for @lineHeadTitle.
  ///
  /// In en, this message translates to:
  /// **'Head Line'**
  String get lineHeadTitle;

  /// No description provided for @lineHeadSummary.
  ///
  /// In en, this message translates to:
  /// **'A horizontal line across the center. Culturally linked to thinking style.'**
  String get lineHeadSummary;

  /// No description provided for @headAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'Formed by repeated palm flexion, especially during grasping and tool use.'**
  String get headAnatomyBody;

  /// No description provided for @headHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Used in classical texts to discuss focus and thinking style, varying by culture.'**
  String get headHistoryBody;

  /// No description provided for @headPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Consider how you learn best and where you need clarity or structure.'**
  String get headPracticeBody;

  /// No description provided for @lineHeartTitle.
  ///
  /// In en, this message translates to:
  /// **'Heart Line'**
  String get lineHeartTitle;

  /// No description provided for @lineHeartSummary.
  ///
  /// In en, this message translates to:
  /// **'Upper line below the fingers. Often associated with emotion in folklore.'**
  String get lineHeartSummary;

  /// No description provided for @heartAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'A crease shaped by finger flexion and palm tension near the base of the fingers.'**
  String get heartAnatomyBody;

  /// No description provided for @heartHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Appears in many traditions as a symbol of empathy and connection.'**
  String get heartHistoryBody;

  /// No description provided for @heartPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Reflect on recent moments of connection and boundaries in relationships.'**
  String get heartPracticeBody;

  /// No description provided for @lineFateTitle.
  ///
  /// In en, this message translates to:
  /// **'Fate Line'**
  String get lineFateTitle;

  /// No description provided for @lineFateSummary.
  ///
  /// In en, this message translates to:
  /// **'Vertical line rising from the palm base. Linked to life direction in stories.'**
  String get lineFateSummary;

  /// No description provided for @fateAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'Not everyone has a clear vertical crease; variation is common.'**
  String get fateAnatomyBody;

  /// No description provided for @fateHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Some traditions interpret it as work or purpose, others ignore it.'**
  String get fateHistoryBody;

  /// No description provided for @fatePracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Think about long-term projects and how you measure progress.'**
  String get fatePracticeBody;

  /// No description provided for @lineSunTitle.
  ///
  /// In en, this message translates to:
  /// **'Sun Line'**
  String get lineSunTitle;

  /// No description provided for @lineSunSummary.
  ///
  /// In en, this message translates to:
  /// **'Line under the ring finger, tied to expression and creativity in lore.'**
  String get lineSunSummary;

  /// No description provided for @sunAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'Subtle creases can appear here due to repetitive finger motion.'**
  String get sunAnatomyBody;

  /// No description provided for @sunHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Often described as a sign of recognition or artistry in older texts.'**
  String get sunHistoryBody;

  /// No description provided for @sunPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Note where you feel most expressive and what nurtures confidence.'**
  String get sunPracticeBody;

  /// No description provided for @lineHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Line'**
  String get lineHealthTitle;

  /// No description provided for @lineHealthSummary.
  ///
  /// In en, this message translates to:
  /// **'Diagonal line toward the little finger. Interpreted cautiously.'**
  String get lineHealthSummary;

  /// No description provided for @healthAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'May reflect muscle tension and habitual palm pressure.'**
  String get healthAnatomyBody;

  /// No description provided for @healthHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Some cultures link it to wellbeing; modern views avoid medical claims.'**
  String get healthHistoryBody;

  /// No description provided for @healthPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Use it as a cue to check stress, sleep, and hydration.'**
  String get healthPracticeBody;

  /// No description provided for @lineMarriageTitle.
  ///
  /// In en, this message translates to:
  /// **'Marriage Line'**
  String get lineMarriageTitle;

  /// No description provided for @lineMarriageSummary.
  ///
  /// In en, this message translates to:
  /// **'Short lines on the outer edge below the little finger.'**
  String get lineMarriageSummary;

  /// No description provided for @marriageAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'Small creases from skin folding near the side of the palm.'**
  String get marriageAnatomyBody;

  /// No description provided for @marriageHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Historically linked to partnership timing, now seen as symbolic.'**
  String get marriageHistoryBody;

  /// No description provided for @marriagePracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Reflect on how you communicate needs and commitments.'**
  String get marriagePracticeBody;

  /// No description provided for @lineTravelTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel Line'**
  String get lineTravelTitle;

  /// No description provided for @lineTravelSummary.
  ///
  /// In en, this message translates to:
  /// **'Short lines on the lower outer palm.'**
  String get lineTravelSummary;

  /// No description provided for @travelAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'Creases created by wrist rotation and palm stretching.'**
  String get travelAnatomyBody;

  /// No description provided for @travelHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Folklore connects them with movement and life changes.'**
  String get travelHistoryBody;

  /// No description provided for @travelPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Consider how new environments affect your energy and perspective.'**
  String get travelPracticeBody;

  /// No description provided for @lineIntuitionTitle.
  ///
  /// In en, this message translates to:
  /// **'Intuition Line'**
  String get lineIntuitionTitle;

  /// No description provided for @lineIntuitionSummary.
  ///
  /// In en, this message translates to:
  /// **'Curved line along the outer palm, associated with sensitivity.'**
  String get lineIntuitionSummary;

  /// No description provided for @intuitionAnatomyBody.
  ///
  /// In en, this message translates to:
  /// **'Often a fine crease from habitual hand positioning.'**
  String get intuitionAnatomyBody;

  /// No description provided for @intuitionHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Used to describe intuition in some traditions, absent in others.'**
  String get intuitionHistoryBody;

  /// No description provided for @intuitionPracticeBody.
  ///
  /// In en, this message translates to:
  /// **'Notice how you pick up subtle cues and when to verify them.'**
  String get intuitionPracticeBody;

  /// No description provided for @handInsightTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a line or a chip to open details.'**
  String get handInsightTapHint;

  /// No description provided for @insightHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Personal Fortune'**
  String get insightHeroTitle;

  /// No description provided for @insightHeroDescription.
  ///
  /// In en, this message translates to:
  /// **'AI reads your fortune from profile data and palm images.'**
  String get insightHeroDescription;

  /// No description provided for @handInsightAnalysisError.
  ///
  /// In en, this message translates to:
  /// **'Palm reading error: {error}'**
  String handInsightAnalysisError(Object error);

  /// No description provided for @overviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTitle;

  /// No description provided for @scoreExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get scoreExcellent;

  /// No description provided for @scoreVeryGood.
  ///
  /// In en, this message translates to:
  /// **'Very Good'**
  String get scoreVeryGood;

  /// No description provided for @scoreGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get scoreGood;

  /// No description provided for @scoreFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get scoreFair;

  /// No description provided for @scoreNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs Attention'**
  String get scoreNeedsAttention;

  /// No description provided for @viewOtherRecommendations.
  ///
  /// In en, this message translates to:
  /// **'View other recommendations'**
  String get viewOtherRecommendations;

  /// No description provided for @tabExplore.
  ///
  /// In en, this message translates to:
  /// **'Fortune'**
  String get tabExplore;

  /// No description provided for @tabMyReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get tabMyReports;

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Fortune Menu'**
  String get exploreTitle;

  /// No description provided for @exploreAiAnalysis.
  ///
  /// In en, this message translates to:
  /// **'AI Fortune'**
  String get exploreAiAnalysis;

  /// No description provided for @exploreDailyInsights.
  ///
  /// In en, this message translates to:
  /// **'Daily Fortune'**
  String get exploreDailyInsights;

  /// No description provided for @myReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'My History'**
  String get myReportsTitle;

  /// No description provided for @myReportsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved results yet'**
  String get myReportsEmpty;

  /// No description provided for @myReportsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Your fortune results will be saved here'**
  String get myReportsEmptyHint;

  /// No description provided for @myReportsViewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get myReportsViewAll;

  /// No description provided for @myReportsRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent Results'**
  String get myReportsRecent;

  /// No description provided for @myReportsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get myReportsDelete;

  /// No description provided for @myReportsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this result?'**
  String get myReportsDeleteConfirm;

  /// No description provided for @myReportsDeleteDone.
  ///
  /// In en, this message translates to:
  /// **'Result deleted'**
  String get myReportsDeleteDone;

  /// No description provided for @myReportsClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get myReportsClearAll;

  /// No description provided for @myReportsClearConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all results?'**
  String get myReportsClearConfirm;

  /// No description provided for @myReportsSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get myReportsSettings;

  /// No description provided for @reportTypePalm.
  ///
  /// In en, this message translates to:
  /// **'Palm'**
  String get reportTypePalm;

  /// No description provided for @reportTypeCouple.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get reportTypeCouple;

  /// No description provided for @reportTypeSaju.
  ///
  /// In en, this message translates to:
  /// **'Four Pillars'**
  String get reportTypeSaju;

  /// No description provided for @reportTypeToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Fortune'**
  String get reportTypeToday;

  /// No description provided for @reportTypeMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly Fortune'**
  String get reportTypeMonthly;

  /// No description provided for @reportTypeBiorhythm.
  ///
  /// In en, this message translates to:
  /// **'Biorhythm'**
  String get reportTypeBiorhythm;

  /// No description provided for @featureNew.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get featureNew;

  /// No description provided for @exploreStartAnalysis.
  ///
  /// In en, this message translates to:
  /// **'See Fortune'**
  String get exploreStartAnalysis;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'AI Fortune Reading'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'From Saju to palm reading and biorhythm,\nAI reads your destiny'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Daily Personal Fortune'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Set up your profile to receive\nyour daily personalized fortune'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Get Started Now'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Check your fortune for free\nand save your results'**
  String get onboardingDesc3;

  /// No description provided for @onboardingSetupProfile.
  ///
  /// In en, this message translates to:
  /// **'Set Up Profile'**
  String get onboardingSetupProfile;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @tarotReading.
  ///
  /// In en, this message translates to:
  /// **'Tarot Cards'**
  String get tarotReading;

  /// No description provided for @tarotDescription.
  ///
  /// In en, this message translates to:
  /// **'AI draws and interprets your personal tarot cards'**
  String get tarotDescription;

  /// No description provided for @tarotInstruction.
  ///
  /// In en, this message translates to:
  /// **'Choose a spread and optionally enter a question\nfor an AI-powered tarot reading'**
  String get tarotInstruction;

  /// No description provided for @selectSpread.
  ///
  /// In en, this message translates to:
  /// **'Choose Spread'**
  String get selectSpread;

  /// No description provided for @threeCardSpread.
  ///
  /// In en, this message translates to:
  /// **'Three Card (Past · Present · Future)'**
  String get threeCardSpread;

  /// No description provided for @fiveCardSpread.
  ///
  /// In en, this message translates to:
  /// **'Five Card (Situation · Obstacle · Advice · Outcome · Potential)'**
  String get fiveCardSpread;

  /// No description provided for @celticCrossSpread.
  ///
  /// In en, this message translates to:
  /// **'Celtic Cross (10-card comprehensive reading)'**
  String get celticCrossSpread;

  /// No description provided for @tarotQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question (optional)'**
  String get tarotQuestion;

  /// No description provided for @tarotQuestionHint.
  ///
  /// In en, this message translates to:
  /// **'Enter what\'s on your mind'**
  String get tarotQuestionHint;

  /// No description provided for @startTarotReading.
  ///
  /// In en, this message translates to:
  /// **'Draw Cards'**
  String get startTarotReading;

  /// No description provided for @generatingTarot.
  ///
  /// In en, this message translates to:
  /// **'Drawing your tarot cards...'**
  String get generatingTarot;

  /// No description provided for @tarotAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Please watch a short video\nto unlock your tarot reading'**
  String get tarotAdRequired;

  /// No description provided for @tarotDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'AI tarot is for fun and self-reflection,\nnot a substitute for professional advice'**
  String get tarotDisclaimer;

  /// No description provided for @shareTarotTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s Tarot Reading ({date})'**
  String shareTarotTitle(String name, String date);

  /// No description provided for @tabTarot.
  ///
  /// In en, this message translates to:
  /// **'Tarot'**
  String get tabTarot;

  /// No description provided for @tabMy.
  ///
  /// In en, this message translates to:
  /// **'MY'**
  String get tabMy;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get quickAccess;

  /// No description provided for @reportTypeFace.
  ///
  /// In en, this message translates to:
  /// **'Face Reading'**
  String get reportTypeFace;

  /// No description provided for @faceReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Face Reading'**
  String get faceReadingTitle;

  /// No description provided for @faceReadingDesc.
  ///
  /// In en, this message translates to:
  /// **'AI reads your face for fortune insights'**
  String get faceReadingDesc;

  /// No description provided for @analyzingFaceReading.
  ///
  /// In en, this message translates to:
  /// **'Analyzing face reading...'**
  String get analyzingFaceReading;

  /// No description provided for @faceAdRequired.
  ///
  /// In en, this message translates to:
  /// **'Watch the ad to access face reading.\nPlease try again.'**
  String get faceAdRequired;

  /// No description provided for @shareFaceReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s Face Reading ({date})'**
  String shareFaceReadingTitle(String name, String date);

  /// No description provided for @analyzeFaceReading.
  ///
  /// In en, this message translates to:
  /// **'Analyze Face'**
  String get analyzeFaceReading;

  /// No description provided for @lockedContent.
  ///
  /// In en, this message translates to:
  /// **'This content is locked'**
  String get lockedContent;

  /// No description provided for @unlockFullReport.
  ///
  /// In en, this message translates to:
  /// **'Unlock Full Report'**
  String get unlockFullReport;

  /// No description provided for @watchAdForSummary.
  ///
  /// In en, this message translates to:
  /// **'Watch Ad for Summary'**
  String get watchAdForSummary;

  /// No description provided for @curiosityHook.
  ///
  /// In en, this message translates to:
  /// **'Want to see the full analysis?'**
  String get curiosityHook;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get clearAllData;

  /// No description provided for @clearAllDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all saved data? This cannot be undone.'**
  String get clearAllDataConfirm;

  /// No description provided for @dataCleared.
  ///
  /// In en, this message translates to:
  /// **'All data cleared'**
  String get dataCleared;

  /// No description provided for @creditBalance.
  ///
  /// In en, this message translates to:
  /// **'Credit Balance'**
  String get creditBalance;

  /// No description provided for @creditCount.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String creditCount(int count);

  /// No description provided for @creditNeeded.
  ///
  /// In en, this message translates to:
  /// **'Credits Required'**
  String get creditNeeded;

  /// No description provided for @creditNeededDesc.
  ///
  /// In en, this message translates to:
  /// **'Each analysis costs 1 credit'**
  String get creditNeededDesc;

  /// No description provided for @creditPack5.
  ///
  /// In en, this message translates to:
  /// **'5 Credits'**
  String get creditPack5;

  /// No description provided for @creditPack15.
  ///
  /// In en, this message translates to:
  /// **'15 Credits'**
  String get creditPack15;

  /// No description provided for @creditPack30.
  ///
  /// In en, this message translates to:
  /// **'30 Credits'**
  String get creditPack30;

  /// No description provided for @creditWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch Ad for Free Credit'**
  String get creditWatchAd;

  /// No description provided for @creditUsed.
  ///
  /// In en, this message translates to:
  /// **'1 credit used ({remaining} remaining)'**
  String creditUsed(int remaining);

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Fortella'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your credits across devices'**
  String get signInSubtitle;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @continueWithoutAccount.
  ///
  /// In en, this message translates to:
  /// **'Continue without account'**
  String get continueWithoutAccount;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSettings;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out? You will switch to an anonymous account.'**
  String get signOutConfirm;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? All cloud data will be permanently deleted.'**
  String get deleteAccountConfirm;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicyContent.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy\n\n1. Data Collected\nSocial login identifier (ID)\n\n2. Purpose\nUser identification and credit management\n\n3. Retention Period\nDeleted immediately upon account deletion\n\n4. Third-Party Sharing\nNone\n\n5. Contact\ncontact@fortella.app'**
  String get privacyPolicyContent;

  /// No description provided for @accountLinked.
  ///
  /// In en, this message translates to:
  /// **'Account linked successfully'**
  String get accountLinked;

  /// No description provided for @linkAccount.
  ///
  /// In en, this message translates to:
  /// **'Link Account'**
  String get linkAccount;

  /// No description provided for @streakTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Streak'**
  String get streakTitle;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count}-day streak'**
  String streakDays(int count);

  /// No description provided for @streakReward.
  ///
  /// In en, this message translates to:
  /// **'Check in 3 days in a row for a free credit'**
  String get streakReward;

  /// No description provided for @streakCongrats.
  ///
  /// In en, this message translates to:
  /// **'Reward!'**
  String get streakCongrats;

  /// No description provided for @streakRewardReceived.
  ///
  /// In en, this message translates to:
  /// **'You earned 1 free credit for your streak!'**
  String get streakRewardReceived;

  /// No description provided for @dailyCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in today!'**
  String get dailyCheckIn;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @dailyMotivation1.
  ///
  /// In en, this message translates to:
  /// **'May good fortune be with you today'**
  String get dailyMotivation1;

  /// No description provided for @dailyMotivation2.
  ///
  /// In en, this message translates to:
  /// **'New possibilities await you'**
  String get dailyMotivation2;

  /// No description provided for @dailyMotivation3.
  ///
  /// In en, this message translates to:
  /// **'Trust your intuition today'**
  String get dailyMotivation3;

  /// No description provided for @dailyMotivation4.
  ///
  /// In en, this message translates to:
  /// **'Small changes bring great luck'**
  String get dailyMotivation4;

  /// No description provided for @dailyMotivation5.
  ///
  /// In en, this message translates to:
  /// **'A special connection may find you today'**
  String get dailyMotivation5;

  /// No description provided for @dailyMotivation6.
  ///
  /// In en, this message translates to:
  /// **'Listen to your inner voice'**
  String get dailyMotivation6;

  /// No description provided for @dailyMotivation7.
  ///
  /// In en, this message translates to:
  /// **'Fill your day with positive energy'**
  String get dailyMotivation7;

  /// No description provided for @emptyStateFirstFortune.
  ///
  /// In en, this message translates to:
  /// **'Get your first reading'**
  String get emptyStateFirstFortune;

  /// No description provided for @sharePromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your result with friends'**
  String get sharePromptTitle;

  /// No description provided for @shareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get shareAsImage;

  /// No description provided for @shareAsText.
  ///
  /// In en, this message translates to:
  /// **'Share as text'**
  String get shareAsText;

  /// No description provided for @onboardingAhaTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Zodiac Fortune'**
  String get onboardingAhaTitle;

  /// No description provided for @onboardingAhaDesc.
  ///
  /// In en, this message translates to:
  /// **'Select your birthday to get an instant mini reading'**
  String get onboardingAhaDesc;

  /// No description provided for @onboardingAhaMore.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile for a deeper analysis ✨'**
  String get onboardingAhaMore;

  /// No description provided for @zodiacAries.
  ///
  /// In en, this message translates to:
  /// **'Aries'**
  String get zodiacAries;

  /// No description provided for @zodiacTaurus.
  ///
  /// In en, this message translates to:
  /// **'Taurus'**
  String get zodiacTaurus;

  /// No description provided for @zodiacGemini.
  ///
  /// In en, this message translates to:
  /// **'Gemini'**
  String get zodiacGemini;

  /// No description provided for @zodiacCancer.
  ///
  /// In en, this message translates to:
  /// **'Cancer'**
  String get zodiacCancer;

  /// No description provided for @zodiacLeo.
  ///
  /// In en, this message translates to:
  /// **'Leo'**
  String get zodiacLeo;

  /// No description provided for @zodiacVirgo.
  ///
  /// In en, this message translates to:
  /// **'Virgo'**
  String get zodiacVirgo;

  /// No description provided for @zodiacLibra.
  ///
  /// In en, this message translates to:
  /// **'Libra'**
  String get zodiacLibra;

  /// No description provided for @zodiacScorpio.
  ///
  /// In en, this message translates to:
  /// **'Scorpio'**
  String get zodiacScorpio;

  /// No description provided for @zodiacSagittarius.
  ///
  /// In en, this message translates to:
  /// **'Sagittarius'**
  String get zodiacSagittarius;

  /// No description provided for @zodiacCapricorn.
  ///
  /// In en, this message translates to:
  /// **'Capricorn'**
  String get zodiacCapricorn;

  /// No description provided for @zodiacAquarius.
  ///
  /// In en, this message translates to:
  /// **'Aquarius'**
  String get zodiacAquarius;

  /// No description provided for @zodiacPisces.
  ///
  /// In en, this message translates to:
  /// **'Pisces'**
  String get zodiacPisces;

  /// No description provided for @zodiacFortuneAries.
  ///
  /// In en, this message translates to:
  /// **'You\'re full of passion and courage! Strong energy for new beginnings surrounds you.'**
  String get zodiacFortuneAries;

  /// No description provided for @zodiacFortuneTaurus.
  ///
  /// In en, this message translates to:
  /// **'You seek stability and abundance! Steady efforts will bear great fruit.'**
  String get zodiacFortuneTaurus;

  /// No description provided for @zodiacFortuneGemini.
  ///
  /// In en, this message translates to:
  /// **'Your wit and communication skills shine! Diverse connections bring you luck.'**
  String get zodiacFortuneGemini;

  /// No description provided for @zodiacFortuneCancer.
  ///
  /// In en, this message translates to:
  /// **'Your warm heart and intuition are strong! Loved ones are the key to your fortune.'**
  String get zodiacFortuneCancer;

  /// No description provided for @zodiacFortuneLeo.
  ///
  /// In en, this message translates to:
  /// **'Charisma and confidence overflow in you! Opportunities for leadership await.'**
  String get zodiacFortuneLeo;

  /// No description provided for @zodiacFortuneVirgo.
  ///
  /// In en, this message translates to:
  /// **'Detailed and analytical, your pursuit of excellence leads to special opportunities.'**
  String get zodiacFortuneVirgo;

  /// No description provided for @zodiacFortuneLibra.
  ///
  /// In en, this message translates to:
  /// **'You love harmony and beauty! Balanced choices bring great fortune.'**
  String get zodiacFortuneLibra;

  /// No description provided for @zodiacFortuneScorpio.
  ///
  /// In en, this message translates to:
  /// **'Deep insight and focus define you! Trust your intuition for a major turning point.'**
  String get zodiacFortuneScorpio;

  /// No description provided for @zodiacFortuneSagittarius.
  ///
  /// In en, this message translates to:
  /// **'You love freedom and adventure! New experiences will enrich your life.'**
  String get zodiacFortuneSagittarius;

  /// No description provided for @zodiacFortuneCapricorn.
  ///
  /// In en, this message translates to:
  /// **'An icon of responsibility and patience! Your quiet efforts will be greatly rewarded.'**
  String get zodiacFortuneCapricorn;

  /// No description provided for @zodiacFortuneAquarius.
  ///
  /// In en, this message translates to:
  /// **'Original and progressive, your unique perspective creates special opportunities.'**
  String get zodiacFortuneAquarius;

  /// No description provided for @zodiacFortunePisces.
  ///
  /// In en, this message translates to:
  /// **'Rich in emotion and imagination! Your artistic sense opens doors to fortune.'**
  String get zodiacFortunePisces;

  /// No description provided for @czRat.
  ///
  /// In en, this message translates to:
  /// **'Rat'**
  String get czRat;

  /// No description provided for @czOx.
  ///
  /// In en, this message translates to:
  /// **'Ox'**
  String get czOx;

  /// No description provided for @czTiger.
  ///
  /// In en, this message translates to:
  /// **'Tiger'**
  String get czTiger;

  /// No description provided for @czRabbit.
  ///
  /// In en, this message translates to:
  /// **'Rabbit'**
  String get czRabbit;

  /// No description provided for @czDragon.
  ///
  /// In en, this message translates to:
  /// **'Dragon'**
  String get czDragon;

  /// No description provided for @czSnake.
  ///
  /// In en, this message translates to:
  /// **'Snake'**
  String get czSnake;

  /// No description provided for @czHorse.
  ///
  /// In en, this message translates to:
  /// **'Horse'**
  String get czHorse;

  /// No description provided for @czGoat.
  ///
  /// In en, this message translates to:
  /// **'Goat'**
  String get czGoat;

  /// No description provided for @czMonkey.
  ///
  /// In en, this message translates to:
  /// **'Monkey'**
  String get czMonkey;

  /// No description provided for @czRooster.
  ///
  /// In en, this message translates to:
  /// **'Rooster'**
  String get czRooster;

  /// No description provided for @czDog.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get czDog;

  /// No description provided for @czPig.
  ///
  /// In en, this message translates to:
  /// **'Pig'**
  String get czPig;

  /// No description provided for @diaryTitle.
  ///
  /// In en, this message translates to:
  /// **'My Fortune Diary'**
  String get diaryTitle;

  /// No description provided for @diaryHint.
  ///
  /// In en, this message translates to:
  /// **'Write your thoughts about this reading...'**
  String get diaryHint;

  /// No description provided for @diarySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get diarySave;

  /// No description provided for @diarySaved.
  ///
  /// In en, this message translates to:
  /// **'Diary saved'**
  String get diarySaved;

  /// No description provided for @diaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap to record your thoughts'**
  String get diaryEmpty;

  /// No description provided for @palmEduTitle.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading Guide'**
  String get palmEduTitle;

  /// No description provided for @palmEduBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn Palm Lines'**
  String get palmEduBannerTitle;

  /// No description provided for @palmEduBannerDesc.
  ///
  /// In en, this message translates to:
  /// **'Discover the meaning behind each palm line'**
  String get palmEduBannerDesc;

  /// No description provided for @palmEduIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Palm Reading Basics'**
  String get palmEduIntroTitle;

  /// No description provided for @palmEduIntroDesc.
  ///
  /// In en, this message translates to:
  /// **'Palm reading is a self-discovery tool with thousands of years of history. Through the lines and shape of your palm, you can read personality, talents, and life flow.'**
  String get palmEduIntroDesc;

  /// No description provided for @palmEduMajorLines.
  ///
  /// In en, this message translates to:
  /// **'MAJOR LINES'**
  String get palmEduMajorLines;

  /// No description provided for @palmEduLifeLine.
  ///
  /// In en, this message translates to:
  /// **'Life Line'**
  String get palmEduLifeLine;

  /// No description provided for @palmEduLifeLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Runs from between the thumb and index finger down toward the wrist. Represents vitality, health, and energy.'**
  String get palmEduLifeLineDesc;

  /// No description provided for @palmEduLifeLineTips.
  ///
  /// In en, this message translates to:
  /// **'The length of the life line is not directly related to lifespan. Depth and clarity matter more — a deep, clear line indicates strong vitality.'**
  String get palmEduLifeLineTips;

  /// No description provided for @palmEduHeadLine.
  ///
  /// In en, this message translates to:
  /// **'Head Line'**
  String get palmEduHeadLine;

  /// No description provided for @palmEduHeadLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Starts between the thumb and index finger and crosses the palm. Shows thinking style, intellectual ability, and learning approach.'**
  String get palmEduHeadLineDesc;

  /// No description provided for @palmEduHeadLineTips.
  ///
  /// In en, this message translates to:
  /// **'A straight line indicates logical/analytical thinking, while a curved line suggests creative/intuitive thinking. Longer lines mean deeper contemplation.'**
  String get palmEduHeadLineTips;

  /// No description provided for @palmEduHeartLine.
  ///
  /// In en, this message translates to:
  /// **'Heart Line'**
  String get palmEduHeartLine;

  /// No description provided for @palmEduHeartLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Starts below the little finger and extends toward the index finger. Represents emotional expression, love, and relationship style.'**
  String get palmEduHeartLineDesc;

  /// No description provided for @palmEduHeartLineTips.
  ///
  /// In en, this message translates to:
  /// **'A long line reaching the index finger suggests idealistic love; ending at the middle finger indicates a practical approach. Deeper curves mean richer emotions.'**
  String get palmEduHeartLineTips;

  /// No description provided for @palmEduFateLine.
  ///
  /// In en, this message translates to:
  /// **'Fate Line'**
  String get palmEduFateLine;

  /// No description provided for @palmEduFateLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Runs vertically from the wrist toward the middle finger. Shows career direction, life purpose, and social achievement.'**
  String get palmEduFateLineDesc;

  /// No description provided for @palmEduFateLineTips.
  ///
  /// In en, this message translates to:
  /// **'No fate line? Don\'t worry — it\'s common for free-spirited individuals. Multiple branches indicate versatility and diverse talents.'**
  String get palmEduFateLineTips;

  /// No description provided for @palmEduMinorLines.
  ///
  /// In en, this message translates to:
  /// **'MINOR LINES'**
  String get palmEduMinorLines;

  /// No description provided for @palmEduSunLine.
  ///
  /// In en, this message translates to:
  /// **'Sun Line (Success Line)'**
  String get palmEduSunLine;

  /// No description provided for @palmEduSunLineDesc.
  ///
  /// In en, this message translates to:
  /// **'A vertical line below the ring finger, associated with fame, success, and artistic talent.'**
  String get palmEduSunLineDesc;

  /// No description provided for @palmEduSunLineTips.
  ///
  /// In en, this message translates to:
  /// **'A clear sun line suggests public recognition. It can appear later in life, so consistent effort matters.'**
  String get palmEduSunLineTips;

  /// No description provided for @palmEduHealthLine.
  ///
  /// In en, this message translates to:
  /// **'Health Line'**
  String get palmEduHealthLine;

  /// No description provided for @palmEduHealthLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Runs from below the little finger toward the wrist, indicating overall health status.'**
  String get palmEduHealthLineDesc;

  /// No description provided for @palmEduHealthLineTips.
  ///
  /// In en, this message translates to:
  /// **'Having no health line is actually a good sign. A prominent line may suggest areas needing health attention.'**
  String get palmEduHealthLineTips;

  /// No description provided for @palmEduMarriageLine.
  ///
  /// In en, this message translates to:
  /// **'Marriage Line'**
  String get palmEduMarriageLine;

  /// No description provided for @palmEduMarriageLineDesc.
  ///
  /// In en, this message translates to:
  /// **'Short horizontal lines below the little finger, above the heart line. Indicates significant relationships and marriage timing.'**
  String get palmEduMarriageLineDesc;

  /// No description provided for @palmEduMarriageLineTips.
  ///
  /// In en, this message translates to:
  /// **'The number of lines doesn\'t mean number of marriages — they represent deep connections. The longest, clearest line is your most significant bond.'**
  String get palmEduMarriageLineTips;

  /// No description provided for @palmEduHandShape.
  ///
  /// In en, this message translates to:
  /// **'HAND SHAPE ANALYSIS'**
  String get palmEduHandShape;

  /// No description provided for @palmEduHandShapeTitle.
  ///
  /// In en, this message translates to:
  /// **'Palm and Finger Shape'**
  String get palmEduHandShapeTitle;

  /// No description provided for @palmEduHandShapeDesc.
  ///
  /// In en, this message translates to:
  /// **'Palm size, finger length ratio, and knuckle shape are also important factors in understanding personality and talents.'**
  String get palmEduHandShapeDesc;

  /// No description provided for @palmEduHandShapeTips.
  ///
  /// In en, this message translates to:
  /// **'Wide palms with short fingers indicate practical nature; narrow palms with long fingers suggest analytical/scholarly tendencies. Prominent knuckles prefer systematic thinking.'**
  String get palmEduHandShapeTips;

  /// No description provided for @palmEduTipTitle.
  ///
  /// In en, this message translates to:
  /// **'For More Accurate Readings'**
  String get palmEduTipTitle;

  /// No description provided for @palmEduTipDesc.
  ///
  /// In en, this message translates to:
  /// **'Analyzing both hands together gives better results. The left hand shows innate traits, the right hand shows current efforts. Take photos in bright lighting with your palm gently open.'**
  String get palmEduTipDesc;

  /// No description provided for @seasonNewYear.
  ///
  /// In en, this message translates to:
  /// **'New Year Fortune'**
  String get seasonNewYear;

  /// No description provided for @seasonNewYearDesc.
  ///
  /// In en, this message translates to:
  /// **'Start the year by checking your fortune for the year ahead'**
  String get seasonNewYearDesc;

  /// No description provided for @seasonSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring New Beginnings'**
  String get seasonSpring;

  /// No description provided for @seasonSpringDesc.
  ///
  /// In en, this message translates to:
  /// **'Check today\'s fortune for your fresh start this spring'**
  String get seasonSpringDesc;

  /// No description provided for @seasonSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer Palm Analysis'**
  String get seasonSummer;

  /// No description provided for @seasonSummerDesc.
  ///
  /// In en, this message translates to:
  /// **'Read your energy through palm reading this vibrant summer'**
  String get seasonSummerDesc;

  /// No description provided for @seasonAutumn.
  ///
  /// In en, this message translates to:
  /// **'Autumn Face Reading'**
  String get seasonAutumn;

  /// No description provided for @seasonAutumnDesc.
  ///
  /// In en, this message translates to:
  /// **'In this season of harvest, discover the story in your face'**
  String get seasonAutumnDesc;

  /// No description provided for @seasonYearEnd.
  ///
  /// In en, this message translates to:
  /// **'Next Year Preview'**
  String get seasonYearEnd;

  /// No description provided for @seasonYearEndDesc.
  ///
  /// In en, this message translates to:
  /// **'As the year wraps up, preview your fortune for next year'**
  String get seasonYearEndDesc;

  /// No description provided for @seasonTagSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring Pick'**
  String get seasonTagSpring;

  /// No description provided for @seasonTagSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer Pick'**
  String get seasonTagSummer;

  /// No description provided for @seasonTagAutumn.
  ///
  /// In en, this message translates to:
  /// **'Autumn Pick'**
  String get seasonTagAutumn;

  /// No description provided for @seasonTagWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter Pick'**
  String get seasonTagWinter;

  /// No description provided for @seasonTagEvent.
  ///
  /// In en, this message translates to:
  /// **'Seasonal Event'**
  String get seasonTagEvent;

  /// No description provided for @referralTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite Friends'**
  String get referralTitle;

  /// No description provided for @referralDesc.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend and you both get 2 free credits!'**
  String get referralDesc;

  /// No description provided for @referralMyCode.
  ///
  /// In en, this message translates to:
  /// **'My Code'**
  String get referralMyCode;

  /// No description provided for @referralEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Have a friend\'s referral code?'**
  String get referralEnterCode;

  /// No description provided for @referralApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get referralApply;

  /// No description provided for @referralShareText.
  ///
  /// In en, this message translates to:
  /// **'Get free AI fortune readings on Fortella! Referral code: {code}\nhttps://fortella.app'**
  String referralShareText(String code);

  /// No description provided for @referralCount.
  ///
  /// In en, this message translates to:
  /// **'{count} friends accepted your invitation'**
  String referralCount(int count);

  /// No description provided for @referralSuccess.
  ///
  /// In en, this message translates to:
  /// **'Referral code applied! You received {credits} credits'**
  String referralSuccess(int credits);

  /// No description provided for @referralInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid referral code'**
  String get referralInvalidCode;

  /// No description provided for @referralOwnCode.
  ///
  /// In en, this message translates to:
  /// **'You cannot use your own referral code'**
  String get referralOwnCode;

  /// No description provided for @referralAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'You have already used a referral code'**
  String get referralAlreadyUsed;

  /// No description provided for @referralAlreadyApplied.
  ///
  /// In en, this message translates to:
  /// **'Referral code applied'**
  String get referralAlreadyApplied;

  /// No description provided for @referralError.
  ///
  /// In en, this message translates to:
  /// **'Error processing referral code'**
  String get referralError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'en',
        'hi',
        'ja',
        'ko',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
