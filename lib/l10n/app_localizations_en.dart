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
  String get fortuneInfo => 'Fortune Info';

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
  String get analyzing => 'Analyzing';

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

  @override
  String get destinyMatch => 'Destiny Match';

  @override
  String get findDestinyMatch => 'Find Destiny Match';

  @override
  String get chatList => 'Chat List';

  @override
  String get searchingDestiny => 'Searching for your destiny...';

  @override
  String get noMatchesFound => 'No matches found';

  @override
  String get tryAgainLater => 'Please try again later';

  @override
  String get completeProfileFirst => 'Please complete your profile first';

  @override
  String get profileRequiredInfoMatching =>
      'Name, birth date, birth time, and gender\nare required.';

  @override
  String get goBack => 'Go Back';

  @override
  String get compatibilityAnalysis => 'Analysis';

  @override
  String get matchRequest => 'Match Request';

  @override
  String matchRequestSent(Object name) {
    return 'Match request sent to $name!';
  }

  @override
  String get matchRequestFailed => 'Match request failed. Please try again.';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get retry => 'Retry';

  @override
  String get zodiacCompatibility => 'Zodiac';

  @override
  String get chineseZodiacCompatibility => 'Chinese Zodiac';

  @override
  String get sajuCompatibility => 'Saju';

  @override
  String get ageCompatibility => 'Age';

  @override
  String compatibilityAnalysisFor(Object name) {
    return 'Compatibility with $name';
  }

  @override
  String get sajuBasedCompatibility => 'Saju-based compatibility details';

  @override
  String get totalAdvice => 'Overall Advice';

  @override
  String get perfectMatch => 'Perfect Match';

  @override
  String get goodMatch => 'Good Match';

  @override
  String get averageMatch => 'Average';

  @override
  String get needsEffort => 'Needs Effort';

  @override
  String get notCompatible => 'Not Compatible';

  @override
  String bornInYear(Object year) {
    return 'Born in $year';
  }

  @override
  String points(Object score) {
    return '$score pts';
  }

  @override
  String scoreOutOf(Object max, Object score) {
    return '$score/$max pts';
  }

  @override
  String get me => 'Me';

  @override
  String get partner => 'Partner';

  @override
  String get cannotAnalyze => 'Cannot analyze';

  @override
  String get sajuFourPillars => 'Saju (Four Pillars)';

  @override
  String get dayPillar => 'Day Pillar';

  @override
  String get yearPillar => 'Year Pillar';

  @override
  String get monthPillar => 'Month Pillar';

  @override
  String get hourPillar => 'Hour Pillar';

  @override
  String get spouseDestiny => 'Spouse destiny';

  @override
  String get ancestorDestiny => 'Ancestor destiny';

  @override
  String get parentDestiny => 'Parent destiny';

  @override
  String get childDestiny => 'Child destiny';

  @override
  String get zodiacCompatibilityTitle => 'Zodiac Compatibility';

  @override
  String get chineseZodiacCompatibilityTitle => 'Chinese Zodiac Compatibility';

  @override
  String get ageCompatibilityTitle => 'Age Compatibility';

  @override
  String get heavenlyStem => 'Heavenly Stem';

  @override
  String get earthlyBranch => 'Earthly Branch';

  @override
  String get analyzingSajuInfo => 'Analyzing Saju information...';

  @override
  String get loadingDetailInfo => 'Loading detailed information...';

  @override
  String get gradeDescriptionPerfect =>
      'A destined encounter! You complement each other perfectly.';

  @override
  String get gradeDescriptionGood =>
      'Good compatibility. You have many matching aspects.';

  @override
  String get gradeDescriptionAverage =>
      'Average compatibility. With effort, you can build a good relationship.';

  @override
  String get gradeDescriptionChallenge =>
      'A challenging combination. Understanding each other requires effort.';

  @override
  String get gradeDescriptionDifficult =>
      'Opposing relationship. But love can overcome it.';

  @override
  String get advicePerfect =>
      'A match made in heaven! You complement each other like puzzle pieces. With many naturally connecting aspects, you can maintain a comfortable relationship. Cherish this connection!';

  @override
  String get adviceGood =>
      'You have good compatibility. You can highlight each other\'s strengths and compensate for weaknesses. Open communication can deepen your relationship.';

  @override
  String get adviceAverage =>
      'While average compatibility, relationships are built through effort. Recognizing and respecting differences can create a great relationship. Communication and consideration are key.';

  @override
  String get adviceChallenge =>
      'A challenging combination, but not impossible. Understanding and accepting differences is needed. Resolve conflicts through dialogue and appreciate the small things.';

  @override
  String get adviceDifficult =>
      'Astrologically challenging, but love transcends destiny. Deep understanding and patience are required. Overcoming difficulties together will strengthen your bond.';

  @override
  String get bornYear => 'born';

  @override
  String get findDestinyMatchDescription => 'Find someone who matches you well';

  @override
  String get chatListDescription => 'Chat with your matched partners';

  @override
  String get chineseZodiacSuffix => '';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get countryLabel => 'Country';

  @override
  String get selectCountry => 'Select a country';

  @override
  String get countrySouthKorea => 'South Korea';

  @override
  String get countryUSA => 'USA';

  @override
  String get countryChina => 'China';

  @override
  String get countryJapan => 'Japan';

  @override
  String get countryUK => 'UK';

  @override
  String get countryFrance => 'France';

  @override
  String get countryGermany => 'Germany';

  @override
  String get countryCanada => 'Canada';

  @override
  String get countryAustralia => 'Australia';

  @override
  String get countryTaiwan => 'Taiwan';

  @override
  String get countryHongKong => 'Hong Kong';

  @override
  String get countrySingapore => 'Singapore';

  @override
  String get countryThailand => 'Thailand';

  @override
  String get countryVietnam => 'Vietnam';

  @override
  String get countryOther => 'Other';

  @override
  String get elementFire => 'Fire';

  @override
  String get elementEarth => 'Earth';

  @override
  String get elementAir => 'Air';

  @override
  String get elementWater => 'Water';

  @override
  String get elementUnknown => 'Unknown';

  @override
  String get relationSameElement => 'Same Element (Best Match)';

  @override
  String get relationCompatible => 'Compatible';

  @override
  String get relationConflicting => 'Conflicting';

  @override
  String get relationNeutral => 'Neutral';

  @override
  String get relationCannotAnalyze => 'Cannot Analyze';

  @override
  String zodiacDescSameElement(Object element) {
    return 'Both of you share the $element element, meaning your personalities and values align well. You can form deep bonds and understand each other intuitively.';
  }

  @override
  String zodiacDescCompatible(Object elementA, Object elementB) {
    return '$elementA and $elementB complement each other. You can bring out each other\'s strengths and fill in the gaps.';
  }

  @override
  String zodiacDescConflicting(Object elementA, Object elementB) {
    return '$elementA and $elementB may clash. Different tendencies can cause conflicts, but with effort, you can find balance.';
  }

  @override
  String zodiacDescNeutral(Object elementA, Object elementB) {
    return '$elementA and $elementB have a neutral relationship. Neither particularly good nor bad, your relationship can grow with mutual effort.';
  }

  @override
  String get zodiacDescNoInfo =>
      'Zodiac information is insufficient for accurate analysis.';

  @override
  String get noInfo => 'No Info';

  @override
  String get chineseZodiacRelationSamhap => 'Samhap (三合) - Best Match';

  @override
  String get chineseZodiacRelationYukhap => 'Yukhap (六合) - Good Match';

  @override
  String get chineseZodiacRelationSangchung =>
      'Sangchung (相沖) - Caution Needed';

  @override
  String get chineseZodiacRelationNormal => 'Normal Relationship';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB are in a Samhap relationship - the best compatibility! Your energies harmonize perfectly, creating great synergy. Together, you can succeed in anything.';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB are in a Yukhap relationship - very good compatibility. You are naturally drawn to each other and become close easily.';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB are in a Sangchung relationship, which may cause conflicts. Different temperaments can lead to disagreements, but understanding and consideration can overcome this.';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB have neither particularly good nor bad relationship. With mutual effort, you can build a good relationship.';
  }

  @override
  String get chineseZodiacDescNoInfo =>
      'Chinese zodiac information is insufficient for accurate analysis.';

  @override
  String get ageRelationPeers => 'Peers (Optimal)';

  @override
  String get ageRelationModerate => 'Moderate Difference';

  @override
  String get ageRelationSomeDiff => 'Some Difference';

  @override
  String get ageRelationLargeDiff => 'Large Difference';

  @override
  String ageDescPeers(Object diff) {
    return '$diff year difference - you\'re similar in age. As the same generation, you can easily share culture and values, forming an equal relationship.';
  }

  @override
  String ageDescModerate(Object diff) {
    return '$diff year difference is an appropriate age gap. You can share different experiences while not having a significant generation gap.';
  }

  @override
  String ageDescSomeDiff(Object diff) {
    return '$diff year difference. You may feel a generation gap, but different perspectives can bring freshness to the relationship.';
  }

  @override
  String ageDescLargeDiff(Object diff) {
    return '$diff year difference is significant. There may be generational value differences, but mutual respect and understanding can overcome this.';
  }

  @override
  String get ageDescNoInfo =>
      'Age information is insufficient for accurate analysis.';

  @override
  String ageYearsOld(Object age) {
    return '$age years old';
  }

  @override
  String get sajuDescExcellent =>
      'Excellent Saju compatibility! Especially with matching Day Pillars, you are destined partners. Your energies harmonize to create a happy family.';

  @override
  String get sajuDescGood =>
      'Good Saju compatibility. Many aspects match well, and with effort, you can maintain a good relationship.';

  @override
  String get sajuDescAverage =>
      'Average Saju compatibility. There are both matching and non-matching aspects, so acknowledging differences and being considerate is important.';

  @override
  String get sajuDescChallenging =>
      'A challenging Saju combination. However, Saju is just a reference - love and effort can overcome anything.';

  @override
  String get sajuDescNoInfo =>
      'Saju information is insufficient for accurate analysis.';

  @override
  String get pillarDayImportance =>
      'The Day Pillar represents your essence and spouse destiny - the most important pillar.';

  @override
  String get pillarYearImportance =>
      'The Year Pillar represents ancestral fortune and childhood environment.';

  @override
  String get pillarMonthImportance =>
      'The Month Pillar represents parental fortune and young adult destiny.';

  @override
  String get pillarHourImportance =>
      'The Hour Pillar represents children\'s fortune and later life destiny.';

  @override
  String pillarDescExcellent(Object importance, Object pillar) {
    return '$pillar matches excellently! Both Heavenly Stem and Earthly Branch are harmonious. $importance';
  }

  @override
  String pillarDescGood(Object importance, Object pillar) {
    return '$pillar is reasonably good. $importance';
  }

  @override
  String pillarDescSomeConflict(Object importance, Object pillar) {
    return '$pillar has some conflicts. $importance';
  }

  @override
  String pillarDescConflict(Object importance, Object pillar) {
    return '$pillar has conflicts requiring attention. But this can be overcome with effort. $importance';
  }

  @override
  String pillarDescNoInfo(Object importance, Object pillar) {
    return '$pillar information is insufficient. $importance';
  }

  @override
  String get stemRelationHap =>
      'Heavenly Stem Harmony - Attracted to each other';

  @override
  String get stemRelationChung => 'Heavenly Stem Clash - Conflicting';

  @override
  String get stemRelationNormal => 'Normal Relationship';

  @override
  String get branchRelationHap => 'Earthly Branch Harmony - Harmonious';

  @override
  String get branchRelationChung => 'Earthly Branch Clash - Conflicting';

  @override
  String get branchRelationNormal => 'Normal Relationship';

  @override
  String get matchRequests => 'Match Requests';

  @override
  String get matchRequestsDescription => 'Check incoming match requests';

  @override
  String get noMatchRequests => 'No match requests received';

  @override
  String matchRequestFrom(Object name) {
    return '$name sent you a match request';
  }

  @override
  String get viewProfile => 'View Profile';

  @override
  String get acceptMatch => 'Accept';

  @override
  String get rejectMatch => 'Reject';

  @override
  String get matchAccepted => 'Match request accepted';

  @override
  String get matchRejected => 'Match request rejected';

  @override
  String get matchActionFailed => 'Action failed. Please try again';

  @override
  String get userProfile => 'Profile';

  @override
  String get basicInfo => 'Basic Info';

  @override
  String get requestedAt => 'Requested at';

  @override
  String get noProfileData => 'No profile data available';

  @override
  String get acceptedMatches => 'Accepted Matches';

  @override
  String get acceptedMatchesDescription => 'People who accepted your requests';

  @override
  String get noAcceptedMatches => 'No accepted matches yet';

  @override
  String matchAcceptedBy(Object name) {
    return '$name accepted your match request';
  }

  @override
  String get acceptedAt => 'Accepted at';

  @override
  String get incomingRequests => 'Incoming';

  @override
  String get acceptedNotifications => 'Accepted';
}
