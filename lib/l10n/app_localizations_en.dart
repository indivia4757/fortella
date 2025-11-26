// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Fortella';

  @override
  String get palmReading => 'Palm Reading';

  @override
  String get faceReading => 'Face Reading';

  @override
  String get palmInstruction =>
      'Take photos of your left hand, right hand, or both';

  @override
  String get faceInstruction => 'Take or select a photo of your face';

  @override
  String get aiAnalysisDescription =>
      'AI analyzes your photos to provide personalized fortune readings';

  @override
  String get palmAnalysisDescription =>
      'Analysis is possible with just one hand\nBoth hands provide more accurate results';

  @override
  String get leftHand => 'Left Hand';

  @override
  String get rightHand => 'Right Hand';

  @override
  String get leftHandDescription => 'Innate Fortune';

  @override
  String get rightHandDescription => 'Acquired Fortune';

  @override
  String get leftHandDetail => 'Natural personality and abilities';

  @override
  String get rightHandDetail => 'Current situation and effort results';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get retakePhoto => 'Retake';

  @override
  String get takeFromCamera => 'Take from Camera';

  @override
  String get selectFromGallery => 'Select from Gallery';

  @override
  String get selectAgain => 'Select Again';

  @override
  String get analyzeFortune => 'Analyze Fortune';

  @override
  String get comprehensivePalmAnalysis => 'Comprehensive Palm Analysis';

  @override
  String get leftHandAnalysis => 'Left Hand Analysis';

  @override
  String get rightHandAnalysis => 'Right Hand Analysis';

  @override
  String get analyzingPhoto => 'AI is analyzing your photo...';

  @override
  String get error => 'Error';

  @override
  String get ok => 'OK';

  @override
  String imageSelectionError(String error) {
    return 'Image selection error: $error';
  }

  @override
  String fortuneAnalysisError(String error) {
    return 'Fortune analysis error: $error';
  }

  @override
  String get comprehensivePalmResult => 'Comprehensive Palm Analysis Result';

  @override
  String get leftHandResult => 'Left Hand Analysis Result';

  @override
  String get rightHandResult => 'Right Hand Analysis Result';

  @override
  String get faceReadingResult => 'Face Reading Result';

  @override
  String get aiFortuneDescription => 'AI provides your fortune reading';

  @override
  String get fortuneCheckDescription =>
      'Check your unique fortune through palm or face reading';

  @override
  String get leftHandLabel => 'Left Hand (Innate Fortune)';

  @override
  String get rightHandLabel => 'Right Hand (Acquired Fortune)';

  @override
  String get analyzeComprehensivePalm => 'Comprehensive Palm Analysis';

  @override
  String get analyzeLeftHand => 'Left Hand Analysis';

  @override
  String get analyzeRightHand => 'Right Hand Analysis';

  @override
  String get analysisInProgress => 'AI is analyzing your photo...';

  @override
  String get copyResult => 'Copy Result';

  @override
  String get shareResult => 'Share Result';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get shareTitle => 'Fortella - AI Fortune Analysis Result';

  @override
  String get coupleCompatibility => 'Couple Compatibility';

  @override
  String get coupleCompatibilityDescription =>
      'Check compatibility with two photos';

  @override
  String get coupleCompatibilityAnalysis => 'Couple Compatibility Analysis';

  @override
  String get faceCompatibilityDescription =>
      'Upload photos of two people\'s faces and AI will analyze their compatibility';

  @override
  String get palmCompatibilityDescription =>
      'Upload palm photos of two people and AI will analyze their palm compatibility';

  @override
  String get analysisMethodSelection => 'Select Analysis Method';

  @override
  String get faceCompatibility => 'Face Compatibility';

  @override
  String get faceAnalysis => 'Face Analysis';

  @override
  String get palmCompatibility => 'Palm Compatibility';

  @override
  String get palmAnalysis => 'Palm Analysis';

  @override
  String get firstPerson => 'First Person';

  @override
  String get secondPerson => 'Second Person';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get analyzeCompatibility => 'Analyze Compatibility';

  @override
  String get analyzePalmCompatibility => 'Analyze Palm Compatibility';

  @override
  String get analyzingCompatibility => 'Analyzing compatibility...';

  @override
  String get analyzingPalmCompatibility => 'Analyzing palm compatibility...';

  @override
  String get compatibilityAnalysisResult => 'Compatibility Analysis Result';

  @override
  String get palmCompatibilityAnalysisResult =>
      'Palm Compatibility Analysis Result';

  @override
  String compatibilityAnalysisError(String error) {
    return 'Compatibility analysis error: $error';
  }

  @override
  String get reportContent => 'Report Content';

  @override
  String get reportTitle => 'Report Inappropriate Content';

  @override
  String get reportDescription =>
      'If you found inappropriate or offensive content, please let us know.';

  @override
  String get reportReasonHint => 'Please describe the reason for reporting...';

  @override
  String get cancel => 'Cancel';

  @override
  String get submit => 'Submit';

  @override
  String get reportSubmitted => 'Report submitted successfully';

  @override
  String reportError(String error) {
    return 'Failed to submit report: $error';
  }

  @override
  String get adWatchedAutoAnalysis =>
      'Ad watched - starting analysis automatically.';

  @override
  String get adSkippedPalmMessage =>
      'You need to watch the ad to analyze palm reading. Please press the button again.';

  @override
  String get adSkippedFaceMessage =>
      'You need to watch the ad to analyze face reading. Please press the button again.';

  @override
  String get adLoadingPalmMessage =>
      'Loading ad. Please try palm reading analysis again in a moment.';

  @override
  String get adLoadingFaceMessage =>
      'Loading ad. Please try face reading analysis again in a moment.';

  @override
  String get adNotWatchedMessage =>
      'Ad not watched. Please press the analysis button again or watch the ad.';

  @override
  String get adLoadingWaitMessage =>
      'Loading ad. Please try again in a moment.';

  @override
  String copyFailed(String error) {
    return 'Copy failed: $error';
  }

  @override
  String shareFailed(String error) {
    return 'Share failed: $error';
  }

  @override
  String get reportProcessing => 'Processing report...';

  @override
  String get unknownError => 'An unknown error occurred.';

  @override
  String get profileSettings => 'Profile Settings';

  @override
  String get name => 'Name';

  @override
  String get nameHint => 'Enter your name';

  @override
  String get birthDate => 'Birth Date';

  @override
  String get birthDateHint => 'Select your birth date';

  @override
  String get birthTime => 'Birth Time';

  @override
  String get birthTimeHint => 'Select your birth time';

  @override
  String get gender => 'Gender';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get profileInfo => 'Profile Information';

  @override
  String get saveProfile => 'Save Profile';

  @override
  String get profileSaved => 'Profile saved successfully.';

  @override
  String get notification => 'Notification';

  @override
  String get enterName => 'Please enter your name.';

  @override
  String get selectBirthDate => 'Please select your birth date.';

  @override
  String get selectBirthTime => 'Please select your birth time.';

  @override
  String get selectGender => 'Please select your gender.';

  @override
  String get age => 'Age';

  @override
  String ageYears(Object age) {
    return '$age years old';
  }

  @override
  String get birthTimeLabel => 'Birth Time';

  @override
  String get fortuneInfo => 'Fortune Information';

  @override
  String get zodiacSign => 'Zodiac Sign';

  @override
  String get chineseZodiac => 'Chinese Zodiac';

  @override
  String get fourPillars => 'Four Pillars';

  @override
  String get palmImages => 'Palm Images';

  @override
  String get addImage => 'Add';

  @override
  String get changeImage => 'Change';

  @override
  String get deleteImage => 'Delete';

  @override
  String get selectImageSource => 'Select Image Source';

  @override
  String get leftHandImageSaved => 'Left hand image saved successfully.';

  @override
  String get rightHandImageSaved => 'Right hand image saved successfully.';

  @override
  String get imageSaveFailed => 'Failed to save image.';

  @override
  String imageSelectionFailed(Object error) {
    return 'Image selection error: $error';
  }

  @override
  String get deleteImageTitle => 'Delete Image';

  @override
  String get deleteLeftHandConfirm =>
      'Do you want to delete the left hand image?';

  @override
  String get deleteRightHandConfirm =>
      'Do you want to delete the right hand image?';

  @override
  String get leftHandImageDeleted => 'Left hand image deleted successfully.';

  @override
  String get rightHandImageDeleted => 'Right hand image deleted successfully.';

  @override
  String get selectImageMethod => 'Select Image Method';

  @override
  String get useProfileImage => 'Use Profile Image';

  @override
  String noProfileImage(Object hand) {
    return 'No $hand image saved in profile.';
  }

  @override
  String get sajuFortune => 'Saju Fortune';

  @override
  String get sajuFortuneDescription => 'Analyze Saju with birth date and time';

  @override
  String get biorhythm => 'Biorhythm';

  @override
  String get todayFortune => 'Today\'s Fortune';

  @override
  String get monthlyFortune => 'Monthly Fortune';

  @override
  String get biorhythmDescription => 'Physical, Emotional, Intellectual Rhythm';

  @override
  String get todayFortuneDescription => 'Today\'s fortune reading';

  @override
  String get monthlyFortuneDescription => 'This month\'s fortune reading';

  @override
  String get adRequired => 'Ad Required';

  @override
  String adRequiredMessage(Object feature) {
    return 'Ad not fully watched.\nPlease watch the ad to access $feature.';
  }

  @override
  String get biorhythmAdRequired => 'Please watch the ad to view biorhythm.';

  @override
  String get todayFortuneAdRequired =>
      'Please watch the ad to view today\'s fortune.';

  @override
  String get monthlyFortuneAdRequired =>
      'Please watch the ad to view monthly fortune.';

  @override
  String get analyzing => 'Analyzing...';

  @override
  String get calculatingBiorhythm => 'Calculating biorhythm...';

  @override
  String get generatingTodayFortune =>
      'AI is analyzing your palm and Saju\nto generate today\'s fortune...';

  @override
  String get generatingMonthlyFortune =>
      'AI is analyzing your palm and Saju\nto generate this month\'s fortune...';

  @override
  String get analyzeBiorhythm => 'Analyze Biorhythm';

  @override
  String get generateTodayFortune => 'Generate Today\'s Fortune';

  @override
  String get generateMonthlyFortune => 'Generate Monthly Fortune';

  @override
  String get biorhythmAnalysisDescription =>
      'Analyze physical, emotional, and intellectual\nrhythms based on your birth date.';

  @override
  String get todayFortuneAnalysisDescription =>
      'AI analyzes today\'s fortune based on\nyour palm and Saju information.';

  @override
  String get monthlyFortuneAnalysisDescription =>
      'AI analyzes this month\'s fortune based on\nyour palm and Saju information.';

  @override
  String get profileRequired => 'Profile Required';

  @override
  String get palmImageRequired => 'Palm Image Required';

  @override
  String profileRequiredMessage(Object feature) {
    return 'Please complete your profile\nto view $feature.';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return 'Please register palm photos\nto view $feature.';
  }

  @override
  String get goToProfileSettings => 'Go to Profile Settings';

  @override
  String get dateSelection => 'Date Selection';

  @override
  String get monthSelection => 'Month Selection';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get lastMonth => 'Last Month';

  @override
  String get thisMonth => 'This Month';

  @override
  String get nextMonth => 'Next Month';

  @override
  String get biorhythmChart => 'Biorhythm Chart';

  @override
  String get biorhythmDetails => 'Biorhythm Details';

  @override
  String get todaysAdvice => 'Today\'s Advice';

  @override
  String get physicalRhythm => 'Physical Rhythm';

  @override
  String get emotionalRhythm => 'Emotional Rhythm';

  @override
  String get intellectualRhythm => 'Intellectual Rhythm';

  @override
  String get physical => 'Physical';

  @override
  String get emotional => 'Emotional';

  @override
  String get intellectual => 'Intellectual';

  @override
  String get physicalDescription => 'Stamina, Health, Athletic Ability';

  @override
  String get emotionalDescription => 'Mood, Emotion, Creativity';

  @override
  String get intellectualDescription => 'Thinking, Concentration, Learning';

  @override
  String get high => 'High';

  @override
  String get medium => 'Medium';

  @override
  String get low => 'Low';

  @override
  String get fortuneResult => 'Fortune Result';

  @override
  String get fortuneDisclaimer =>
      '* This fortune is generated by AI based on palm reading and Saju information, for reference only.';

  @override
  String get share => 'Share';

  @override
  String get refresh => 'Refresh';

  @override
  String get viewFortune => 'View Fortune';

  @override
  String get chineseName => 'Chinese Name';

  @override
  String get chineseNameOptional => 'Chinese Name (Optional)';

  @override
  String get chineseNameHint => 'e.g., 金英熙';

  @override
  String get chineseNameHelper =>
      'Enter Chinese name for Five Elements analysis';

  @override
  String get nameLabel => 'Name';

  @override
  String get ageLabel => 'Age';

  @override
  String get genderLabel => 'Gender';

  @override
  String get zodiacSignLabel => 'Zodiac Sign';

  @override
  String get chineseZodiacLabel => 'Chinese Zodiac';

  @override
  String get dailyFortune => 'Daily Fortune';

  @override
  String get analysisInterrupted => 'Analysis Interrupted';

  @override
  String get analysisInterruptedMessage =>
      'Currently analyzing palm reading.\nDo you want to stop and exit?';

  @override
  String get continueAnalysis => 'Continue Analysis';

  @override
  String get stopAndExit => 'Stop and Exit';

  @override
  String estimatedTime(String seconds) {
    return 'Estimated time: about $seconds seconds';
  }

  @override
  String get almostDone => 'Almost done...';

  @override
  String get couplePalmCompatibilityAnalysis =>
      'Couple Palm Compatibility Analysis';

  @override
  String get adSkippedCompatibilityMessage =>
      'You need to watch the ad to analyze compatibility. Please press the button again.';

  @override
  String get adLoadingCompatibilityMessage =>
      'Loading ad. Please try compatibility analysis again in a moment.';

  @override
  String get biorhythmAllHigh =>
      'All rhythms are at their peak! Perfect time for important decisions or new challenges.';

  @override
  String get biorhythmAllLow =>
      'All rhythms are low. Focus on rest and recharging today.';

  @override
  String get biorhythmPhysicalHigh =>
      'Physical rhythm is active. Good time for exercise or active tasks.';

  @override
  String get biorhythmEmotionalHigh =>
      'Emotional rhythm is good. Focus on creative activities or communication.';

  @override
  String get biorhythmIntellectualHigh =>
      'Intellectual rhythm is excellent. Great day for learning or solving complex problems.';

  @override
  String get biorhythmStable =>
      'Today is stable. Maintain routine activities and find balance.';

  @override
  String profileInfoTitle(String name) {
    return '$name\'s Information';
  }

  @override
  String get sajuAnalysisTitle => 'Saju Fortune Analysis';

  @override
  String get sajuAnalysisDescription =>
      'AI analyzes your Saju and fortune in detail based on your birth date and time.\nEntering your Chinese name includes Five Elements analysis.';

  @override
  String get sajuProfileRequiredMessage =>
      'To view Saju fortune, please enter your name, birth date, birth time, and gender in your profile first.';

  @override
  String get viewSajuFortune => 'View Saju Fortune';

  @override
  String get analyzingSaju => 'Analyzing Saju...';

  @override
  String get sajuResultTitle => 'Saju Fortune Analysis Result';

  @override
  String get adSkippedSajuMessage =>
      'You didn\'t watch the ad. Please watch the ad to the end to view Saju analysis.';

  @override
  String fortuneGenerationError(String error) {
    return 'Error generating fortune: $error';
  }

  @override
  String get shareSajuTitle => 'My Saju Fortune';

  @override
  String get shareAppFooter => '- Generated by Fortella AI Fortune App';

  @override
  String shareTodayFortuneTitle(String name, String date) {
    return '$name\'s Today\'s Fortune ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(String name, String month) {
    return '$name\'s $month Fortune';
  }

  @override
  String get myProfile => 'My Profile';

  @override
  String get profileRequiredTitle => 'Profile Information Required';
}
