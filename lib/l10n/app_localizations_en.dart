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
  String get faceReading => 'Face Analysis';

  @override
  String get palmInstruction => 'Discover your destiny through palm lines';

  @override
  String get faceInstruction => 'Take or select a photo of your face';

  @override
  String get aiAnalysisDescription =>
      'AI analyzes your fortune and delivers a personalized report';

  @override
  String get palmAnalysisDescription =>
      'One hand is enough.\nBoth hands improve accuracy';

  @override
  String get leftHand => 'Left Hand';

  @override
  String get rightHand => 'Right Hand';

  @override
  String get leftHandDescription => 'Baseline Traits';

  @override
  String get rightHandDescription => 'Current Tendencies';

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
  String get analyzeFortune => 'See Your Fortune';

  @override
  String get comprehensivePalmAnalysis => 'Palm Reading Results';

  @override
  String get leftHandAnalysis => 'Left Palm Reading';

  @override
  String get rightHandAnalysis => 'Right Palm Reading';

  @override
  String get analyzingPhoto => 'AI is analyzing your photo...';

  @override
  String get error => 'Error';

  @override
  String get ok => 'OK';

  @override
  String imageSelectionError(Object error) {
    return 'Image selection error: $error';
  }

  @override
  String fortuneAnalysisError(Object error) {
    return 'Analysis error: $error';
  }

  @override
  String get comprehensivePalmResult => 'Palm Reading Results';

  @override
  String get leftHandResult => 'Left Palm Reading';

  @override
  String get rightHandResult => 'Right Palm Reading';

  @override
  String get faceReadingResult => 'Face Reading Result';

  @override
  String get aiFortuneDescription => 'AI reveals your personal fortune';

  @override
  String get fortuneCheckDescription =>
      'Capture your palm and\ndiscover your fortune';

  @override
  String get leftHandLabel => 'Left Hand (Baseline)';

  @override
  String get rightHandLabel => 'Right Hand (Current)';

  @override
  String get analyzeComprehensivePalm => 'Full Palm Reading';

  @override
  String get analyzeLeftHand => 'Left Palm Reading';

  @override
  String get analyzeRightHand => 'Right Palm Reading';

  @override
  String get analysisInProgress => 'Reading your fortune...';

  @override
  String get copyResult => 'Copy Result';

  @override
  String get shareResult => 'Share Result';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get shareTitle => 'Fortella - Fortune Reading';

  @override
  String get coupleCompatibility => 'Compatibility';

  @override
  String get coupleCompatibilityDescription =>
      'AI analyzes the compatibility between two people';

  @override
  String get coupleCompatibilityAnalysis => 'Compatibility Results';

  @override
  String get faceCompatibilityDescription =>
      'Upload two face photos to\nanalyze compatibility';

  @override
  String get palmCompatibilityDescription =>
      'Upload palm photos to\nanalyze compatibility';

  @override
  String get analysisMethodSelection => 'Select Analysis Method';

  @override
  String get faceCompatibility => 'Face Compatibility';

  @override
  String get faceAnalysis => 'Face Reading';

  @override
  String get palmCompatibility => 'Palm Compatibility';

  @override
  String get palmAnalysis => 'Palm Reading';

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
  String get compatibilityAnalysisResult => 'Compatibility Results';

  @override
  String get palmCompatibilityAnalysisResult => 'Palm Compatibility Results';

  @override
  String compatibilityAnalysisError(Object error) {
    return 'Compatibility error: $error';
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
  String reportError(Object error) {
    return 'Failed to submit report: $error';
  }

  @override
  String get adWatchedAutoAnalysis =>
      'Ad watched - starting analysis automatically.';

  @override
  String get adSkippedPalmMessage =>
      'Watch the ad to access palm reading. Please press the button again.';

  @override
  String get adSkippedFaceMessage =>
      'Watch the ad to access face reading. Please press the button again.';

  @override
  String get adLoadingPalmMessage =>
      'Loading ad. Please try palm reading again shortly.';

  @override
  String get adLoadingFaceMessage =>
      'Loading ad. Please try face reading again shortly.';

  @override
  String get adNotWatchedMessage =>
      'Ad not watched. Please press the analysis button again or watch the ad.';

  @override
  String get adLoadingWaitMessage =>
      'Loading ad. Please try again in a moment.';

  @override
  String copyFailed(Object error) {
    return 'Copy failed: $error';
  }

  @override
  String shareFailed(Object error) {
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
  String get fortuneInfo => 'Fortune Profile';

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
  String get sajuFortune => 'Four Pillars Reading';

  @override
  String get sajuFortuneDescription =>
      'Discover your born destiny through birth data';

  @override
  String get biorhythm => 'Biorhythm';

  @override
  String get todayFortune => 'Today\'s Fortune';

  @override
  String get monthlyFortune => 'Monthly Fortune';

  @override
  String get biorhythmDescription => 'Check your body, mind & brain condition';

  @override
  String get todayFortuneDescription =>
      'Today\'s energy and fortune awaiting you';

  @override
  String get monthlyFortuneDescription =>
      'This month\'s key trends and lucky timing';

  @override
  String get adRequired => 'Ad Required';

  @override
  String adRequiredMessage(Object feature) {
    return 'Ad not fully watched.\nPlease watch the ad to access $feature.';
  }

  @override
  String get biorhythmAdRequired => 'Please watch the ad to view biorhythm.';

  @override
  String get todayFortuneAdRequired => 'Watch the ad to see today\'s fortune.';

  @override
  String get monthlyFortuneAdRequired => 'Watch the ad to see monthly fortune.';

  @override
  String get palmAdRequired =>
      'Watch the ad to access palm reading.\nPlease try again.';

  @override
  String get sajuAdRequired =>
      'Watch the ad to access Four Pillars reading.\nPlease try again.';

  @override
  String get compatibilityAdRequired =>
      'Watch the ad to access compatibility reading.\nPlease try again.';

  @override
  String get analyzing => 'Analyzing';

  @override
  String get calculatingBiorhythm => 'Calculating biorhythm...';

  @override
  String get generatingTodayFortune =>
      'Generating today\'s fortune\nbased on your profile...';

  @override
  String get generatingMonthlyFortune =>
      'Generating monthly fortune\nbased on your profile...';

  @override
  String get analyzeBiorhythm => 'Check Biorhythm';

  @override
  String get generateTodayFortune => 'See Today\'s Fortune';

  @override
  String get generateMonthlyFortune => 'See Monthly Fortune';

  @override
  String get biorhythmAnalysisDescription =>
      'Analyze your body, mind, and brain\nrhythms based on your birth date.';

  @override
  String get todayFortuneAnalysisDescription =>
      'AI generates today\'s fortune\nbased on your profile.';

  @override
  String get monthlyFortuneAnalysisDescription =>
      'AI generates monthly fortune\nbased on your profile.';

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
    return 'Please register palm photos\nto access $feature.';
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
  String get fortuneResult => 'Fortune Results';

  @override
  String get fortuneDisclaimer =>
      '* For entertainment and self-reflection only.';

  @override
  String get share => 'Share';

  @override
  String get refresh => 'Refresh';

  @override
  String get send => 'Send';

  @override
  String get close => 'Close';

  @override
  String get profile => 'Profile';

  @override
  String get viewFortune => 'See Fortune';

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
  String get dailyFortune => 'Today\'s Fortune';

  @override
  String get analysisInterrupted => 'Analysis Interrupted';

  @override
  String get analysisInterruptedMessage =>
      'Currently reading your fortune.\nDo you want to stop and exit?';

  @override
  String get continueAnalysis => 'Continue Analysis';

  @override
  String get stopAndExit => 'Stop and Exit';

  @override
  String estimatedTime(Object seconds) {
    return 'Estimated time: about $seconds seconds';
  }

  @override
  String get almostDone => 'Almost done...';

  @override
  String get couplePalmCompatibilityAnalysis => 'Palm Compatibility Reading';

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
  String profileInfoTitle(Object name) {
    return '$name\'s Information';
  }

  @override
  String get sajuAnalysisTitle => 'Four Pillars Reading';

  @override
  String get sajuAnalysisDescription =>
      'AI generates Four Pillars reading from your birth data.\nChinese name adds Five Elements analysis.';

  @override
  String get sajuProfileRequiredMessage =>
      'Complete your profile to see Four Pillars reading.';

  @override
  String get viewSajuFortune => 'See Four Pillars Reading';

  @override
  String get analyzingSaju => 'Generating Four Pillars reading...';

  @override
  String get sajuResultTitle => 'Four Pillars Reading';

  @override
  String get adSkippedSajuMessage =>
      'Please watch the ad to view Four Pillars reading.';

  @override
  String fortuneGenerationError(Object error) {
    return 'Error generating fortune: $error';
  }

  @override
  String get shareSajuTitle => 'My Four Pillars Reading';

  @override
  String get shareAppFooter => '- Fortella Fortune Reading';

  @override
  String shareTodayFortuneTitle(Object date, Object name) {
    return '$name\'s Today\'s Fortune ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(Object month, Object name) {
    return '$name\'s $month Fortune';
  }

  @override
  String get myProfile => 'My Profile';

  @override
  String get partnerProfile => 'Partner';

  @override
  String get profileRequiredTitle => 'Profile Information Required';

  @override
  String get destinyMatch => 'Destiny Match';

  @override
  String get findDestinyMatch => 'Find Your Match';

  @override
  String get chatList => 'Chat List';

  @override
  String get searchingDestiny => 'Finding compatible matches...';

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
  String get compatibilityAnalysis => 'Compatibility Results';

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
  String get sajuCompatibility => 'Four Pillars';

  @override
  String get ageCompatibility => 'Age';

  @override
  String compatibilityAnalysisFor(Object name) {
    return 'Compatibility with $name';
  }

  @override
  String get sajuBasedCompatibility => 'Four Pillars compatibility';

  @override
  String get totalAdvice => 'Overall Advice';

  @override
  String get perfectMatch => 'Perfect Match';

  @override
  String get goodMatch => 'High Fit';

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
  String get sajuFourPillars => 'Four Pillars (四柱) Reading';

  @override
  String get dayPillar => 'Day Pillar';

  @override
  String get yearPillar => 'Year Pillar';

  @override
  String get monthPillar => 'Month Pillar';

  @override
  String get hourPillar => 'Hour Pillar';

  @override
  String get spouseDestiny => 'Partner traits';

  @override
  String get ancestorDestiny => 'Family background';

  @override
  String get parentDestiny => 'Upbringing';

  @override
  String get childDestiny => 'Later-life focus';

  @override
  String get zodiacCompatibilityTitle => 'Zodiac Compatibility';

  @override
  String get chineseZodiacCompatibilityTitle => 'Chinese Zodiac Compatibility';

  @override
  String get ageCompatibilityTitle => 'Age Analysis';

  @override
  String get heavenlyStem => 'Heavenly Stem';

  @override
  String get earthlyBranch => 'Earthly Branch';

  @override
  String get analyzingSajuInfo => 'Analyzing Birth Profile information...';

  @override
  String get loadingDetailInfo => 'Loading detailed information...';

  @override
  String get gradeDescriptionPerfect =>
      'Very high fit. You complement each other well.';

  @override
  String get gradeDescriptionGood =>
      'High fit. You have many matching aspects.';

  @override
  String get gradeDescriptionAverage =>
      'Moderate fit. With effort, you can build a good relationship.';

  @override
  String get gradeDescriptionChallenge =>
      'A challenging combination. Understanding each other requires effort.';

  @override
  String get gradeDescriptionDifficult =>
      'Conflicting tendencies. Understanding and patience can help.';

  @override
  String get advicePerfect =>
      'Fit is very high. Highlight each other\'s strengths to keep the relationship stable.';

  @override
  String get adviceGood =>
      'Fit is good. Open communication deepens understanding.';

  @override
  String get adviceAverage =>
      'Fit is moderate. Respecting differences helps the relationship grow.';

  @override
  String get adviceChallenge =>
      'A challenging combination, but not impossible. Understanding differences is key.';

  @override
  String get adviceDifficult =>
      'A challenging combination. Patience and care can strengthen the bond.';

  @override
  String get bornYear => 'born';

  @override
  String get findDestinyMatchDescription => 'Find someone destined for you';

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
  String get relationSameElement => 'Same Element (High Fit)';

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
      'Zodiac sign information insufficient for accurate analysis.';

  @override
  String get noInfo => 'No Info';

  @override
  String get chineseZodiacRelationSamhap => 'High Alignment';

  @override
  String get chineseZodiacRelationYukhap => 'Steady Alignment';

  @override
  String get chineseZodiacRelationSangchung => 'Potential Tension';

  @override
  String get chineseZodiacRelationNormal => 'Neutral Alignment';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB show a high alignment pattern. Your energies align well and create synergy.';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB show a steady alignment pattern that supports closeness.';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB may have conflicting tendencies. With understanding and consideration, you can still build a good relationship.';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA and $zodiacB show a neutral alignment pattern. With mutual effort, you can build a good relationship.';
  }

  @override
  String get chineseZodiacDescNoInfo =>
      'Chinese zodiac information insufficient for accurate analysis.';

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
      'Excellent Four Pillars compatibility. Your energies align for a stable relationship.';

  @override
  String get sajuDescGood =>
      'Good Four Pillars compatibility. With effort, a strong relationship is possible.';

  @override
  String get sajuDescAverage =>
      'Average Four Pillars compatibility. Acknowledging differences is key.';

  @override
  String get sajuDescChallenging =>
      'A challenging Four Pillars match. But it\'s just a guide — love and effort overcome all.';

  @override
  String get sajuDescNoInfo =>
      'Four Pillars data insufficient for accurate analysis.';

  @override
  String get pillarDayImportance =>
      'The Day Pillar represents core traits and partner dynamics.';

  @override
  String get pillarYearImportance =>
      'The Year Pillar represents family background and early environment.';

  @override
  String get pillarMonthImportance =>
      'The Month Pillar represents upbringing and early adult patterns.';

  @override
  String get pillarHourImportance =>
      'The Hour Pillar represents later-life patterns.';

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

  @override
  String get tabHome => 'Home';

  @override
  String get tabReadings => 'Fortune';

  @override
  String get tabMatching => 'Matching';

  @override
  String get tabChat => 'Chat';

  @override
  String get tabProfile => 'Profile';

  @override
  String get readingsHubTitle => 'Fortune Menu';

  @override
  String get readingsSectionTitle => 'Menu';

  @override
  String get dailyInsightsTitle => 'Daily Fortune';

  @override
  String get relationshipInsightsTitle => 'Compatibility';

  @override
  String get connectSectionTitle => 'Connections';

  @override
  String get homeGreetingTitle => 'Hello';

  @override
  String get homeGreetingSubtitle => 'Check your fortune for today.';

  @override
  String get startInsight => 'See Fortune';

  @override
  String get noActiveChats => 'No active chats yet';

  @override
  String get chatStartPrompt => 'Start a conversation';

  @override
  String get chatInputHint => 'Write a message...';

  @override
  String get handInsightTitle => 'Palm Reading';

  @override
  String get handInsightSubtitle =>
      'Capture your palm and let AI read your lines.';

  @override
  String get handInsightCaptureTitle => 'Capture Hand Photo';

  @override
  String get handInsightCaptureHint =>
      'Use a clear, well-lit photo of your palm.';

  @override
  String get handInsightSideTitle => 'Select Hand Side';

  @override
  String get handInsightAnalyze => 'Read My Palm';

  @override
  String get handInsightResultTitle => 'Palm Reading Report';

  @override
  String get handInsightEducationNote =>
      'Educational overlays based on visible hand structures and cultural references. No future prediction.';

  @override
  String get handInsightSummaryTitle => 'Summary';

  @override
  String get handInsightExploreTitle => 'Explore Lines';

  @override
  String get handInsightDetailTitle => 'Line Details';

  @override
  String get lineCardAnatomyTitle => 'Anatomy';

  @override
  String get lineCardHistoryTitle => 'History & Culture';

  @override
  String get lineCardPracticeTitle => 'Reflection Practice';

  @override
  String get summaryCard1Title => 'Observation Focus';

  @override
  String get summaryCard1Body =>
      'Notice overall palm shape, skin texture, and major creases before reading details.';

  @override
  String get summaryCard2Title => 'Line Variation';

  @override
  String get summaryCard2Body =>
      'Line depth and continuity vary naturally; differences often reflect movement, work, and habits.';

  @override
  String get summaryCard3Title => 'Context Matters';

  @override
  String get summaryCard3Body =>
      'Cultural interpretations differ by region and era; treat them as stories, not facts.';

  @override
  String get summaryCard4Title => 'Self-Reflection';

  @override
  String get summaryCard4Body =>
      'Use overlays to reflect on habits, stress, and communication style.';

  @override
  String get summaryCard5Title => 'Care & Awareness';

  @override
  String get summaryCard5Body =>
      'If you notice irritation or pain, prioritize care and consult professionals when needed.';

  @override
  String get lineLifeTitle => 'Life Line';

  @override
  String get lineLifeSummary =>
      'A prominent arc near the thumb. Often used to discuss vitality in cultural readings.';

  @override
  String get lifeAnatomyBody =>
      'This line follows natural flexion creases created by thumb movement and grip.';

  @override
  String get lifeHistoryBody =>
      'Many traditions link it to vitality; modern views treat it as symbolic storytelling.';

  @override
  String get lifePracticeBody =>
      'Check rest, movement, and routines that support steady energy.';

  @override
  String get lineHeadTitle => 'Head Line';

  @override
  String get lineHeadSummary =>
      'A horizontal line across the center. Culturally linked to thinking style.';

  @override
  String get headAnatomyBody =>
      'Formed by repeated palm flexion, especially during grasping and tool use.';

  @override
  String get headHistoryBody =>
      'Used in classical texts to discuss focus and thinking style, varying by culture.';

  @override
  String get headPracticeBody =>
      'Consider how you learn best and where you need clarity or structure.';

  @override
  String get lineHeartTitle => 'Heart Line';

  @override
  String get lineHeartSummary =>
      'Upper line below the fingers. Often associated with emotion in folklore.';

  @override
  String get heartAnatomyBody =>
      'A crease shaped by finger flexion and palm tension near the base of the fingers.';

  @override
  String get heartHistoryBody =>
      'Appears in many traditions as a symbol of empathy and connection.';

  @override
  String get heartPracticeBody =>
      'Reflect on recent moments of connection and boundaries in relationships.';

  @override
  String get lineFateTitle => 'Fate Line';

  @override
  String get lineFateSummary =>
      'Vertical line rising from the palm base. Linked to life direction in stories.';

  @override
  String get fateAnatomyBody =>
      'Not everyone has a clear vertical crease; variation is common.';

  @override
  String get fateHistoryBody =>
      'Some traditions interpret it as work or purpose, others ignore it.';

  @override
  String get fatePracticeBody =>
      'Think about long-term projects and how you measure progress.';

  @override
  String get lineSunTitle => 'Sun Line';

  @override
  String get lineSunSummary =>
      'Line under the ring finger, tied to expression and creativity in lore.';

  @override
  String get sunAnatomyBody =>
      'Subtle creases can appear here due to repetitive finger motion.';

  @override
  String get sunHistoryBody =>
      'Often described as a sign of recognition or artistry in older texts.';

  @override
  String get sunPracticeBody =>
      'Note where you feel most expressive and what nurtures confidence.';

  @override
  String get lineHealthTitle => 'Health Line';

  @override
  String get lineHealthSummary =>
      'Diagonal line toward the little finger. Interpreted cautiously.';

  @override
  String get healthAnatomyBody =>
      'May reflect muscle tension and habitual palm pressure.';

  @override
  String get healthHistoryBody =>
      'Some cultures link it to wellbeing; modern views avoid medical claims.';

  @override
  String get healthPracticeBody =>
      'Use it as a cue to check stress, sleep, and hydration.';

  @override
  String get lineMarriageTitle => 'Marriage Line';

  @override
  String get lineMarriageSummary =>
      'Short lines on the outer edge below the little finger.';

  @override
  String get marriageAnatomyBody =>
      'Small creases from skin folding near the side of the palm.';

  @override
  String get marriageHistoryBody =>
      'Historically linked to partnership timing, now seen as symbolic.';

  @override
  String get marriagePracticeBody =>
      'Reflect on how you communicate needs and commitments.';

  @override
  String get lineTravelTitle => 'Travel Line';

  @override
  String get lineTravelSummary => 'Short lines on the lower outer palm.';

  @override
  String get travelAnatomyBody =>
      'Creases created by wrist rotation and palm stretching.';

  @override
  String get travelHistoryBody =>
      'Folklore connects them with movement and life changes.';

  @override
  String get travelPracticeBody =>
      'Consider how new environments affect your energy and perspective.';

  @override
  String get lineIntuitionTitle => 'Intuition Line';

  @override
  String get lineIntuitionSummary =>
      'Curved line along the outer palm, associated with sensitivity.';

  @override
  String get intuitionAnatomyBody =>
      'Often a fine crease from habitual hand positioning.';

  @override
  String get intuitionHistoryBody =>
      'Used to describe intuition in some traditions, absent in others.';

  @override
  String get intuitionPracticeBody =>
      'Notice how you pick up subtle cues and when to verify them.';

  @override
  String get handInsightTapHint => 'Tap a line or a chip to open details.';

  @override
  String get insightHeroTitle => 'Your Personal Fortune';

  @override
  String get insightHeroDescription =>
      'AI reads your fortune from profile data and palm images.';

  @override
  String handInsightAnalysisError(Object error) {
    return 'Palm reading error: $error';
  }

  @override
  String get overviewTitle => 'Overview';

  @override
  String get scoreExcellent => 'Excellent';

  @override
  String get scoreVeryGood => 'Very Good';

  @override
  String get scoreGood => 'Good';

  @override
  String get scoreFair => 'Fair';

  @override
  String get scoreNeedsAttention => 'Needs Attention';

  @override
  String get viewOtherRecommendations => 'View other recommendations';

  @override
  String get tabExplore => 'Fortune';

  @override
  String get tabMyReports => 'Reports';

  @override
  String get exploreTitle => 'Fortune Menu';

  @override
  String get exploreAiAnalysis => 'AI Fortune';

  @override
  String get exploreDailyInsights => 'Daily Fortune';

  @override
  String get myReportsTitle => 'My History';

  @override
  String get myReportsEmpty => 'No saved results yet';

  @override
  String get myReportsEmptyHint => 'Your fortune results will be saved here';

  @override
  String get myReportsViewAll => 'View All';

  @override
  String get myReportsRecent => 'Recent Results';

  @override
  String get myReportsDelete => 'Delete';

  @override
  String get myReportsDeleteConfirm => 'Delete this result?';

  @override
  String get myReportsDeleteDone => 'Result deleted';

  @override
  String get myReportsClearAll => 'Clear All';

  @override
  String get myReportsClearConfirm => 'Delete all results?';

  @override
  String get myReportsSettings => 'Settings';

  @override
  String get reportTypePalm => 'Palm';

  @override
  String get reportTypeCouple => 'Compatibility';

  @override
  String get reportTypeSaju => 'Four Pillars';

  @override
  String get reportTypeToday => 'Today\'s Fortune';

  @override
  String get reportTypeMonthly => 'Monthly Fortune';

  @override
  String get reportTypeBiorhythm => 'Biorhythm';

  @override
  String get featureNew => 'NEW';

  @override
  String get exploreStartAnalysis => 'See Fortune';

  @override
  String get onboardingTitle1 => 'AI Fortune Reading';

  @override
  String get onboardingDesc1 =>
      'From Saju to palm reading and biorhythm,\nAI reads your destiny';

  @override
  String get onboardingTitle2 => 'Daily Personal Fortune';

  @override
  String get onboardingDesc2 =>
      'Set up your profile to receive\nyour daily personalized fortune';

  @override
  String get onboardingTitle3 => 'Get Started Now';

  @override
  String get onboardingDesc3 =>
      'Check your fortune for free\nand save your results';

  @override
  String get onboardingSetupProfile => 'Set Up Profile';

  @override
  String get onboardingSkip => 'Maybe Later';

  @override
  String get onboardingNext => 'Next';

  @override
  String get tarotReading => 'Tarot Cards';

  @override
  String get tarotDescription =>
      'AI draws and interprets your personal tarot cards';

  @override
  String get tarotInstruction =>
      'Choose a spread and optionally enter a question\nfor an AI-powered tarot reading';

  @override
  String get selectSpread => 'Choose Spread';

  @override
  String get threeCardSpread => 'Three Card (Past · Present · Future)';

  @override
  String get fiveCardSpread =>
      'Five Card (Situation · Obstacle · Advice · Outcome · Potential)';

  @override
  String get celticCrossSpread =>
      'Celtic Cross (10-card comprehensive reading)';

  @override
  String get tarotQuestion => 'Question (optional)';

  @override
  String get tarotQuestionHint => 'Enter what\'s on your mind';

  @override
  String get startTarotReading => 'Draw Cards';

  @override
  String get generatingTarot => 'Drawing your tarot cards...';

  @override
  String get tarotAdRequired =>
      'Please watch a short video\nto unlock your tarot reading';

  @override
  String get tarotDisclaimer =>
      'AI tarot is for fun and self-reflection,\nnot a substitute for professional advice';

  @override
  String shareTarotTitle(String name, String date) {
    return '$name\'s Tarot Reading ($date)';
  }

  @override
  String get tabTarot => 'Tarot';

  @override
  String get tabMy => 'MY';

  @override
  String get quickAccess => 'Quick Access';

  @override
  String get reportTypeFace => 'Face Reading';

  @override
  String get faceReadingTitle => 'Face Reading';

  @override
  String get faceReadingDesc => 'AI reads your face for fortune insights';

  @override
  String get analyzingFaceReading => 'Analyzing face reading...';

  @override
  String get faceAdRequired =>
      'Watch the ad to access face reading.\nPlease try again.';

  @override
  String shareFaceReadingTitle(String name, String date) {
    return '$name\'s Face Reading ($date)';
  }

  @override
  String get analyzeFaceReading => 'Analyze Face';

  @override
  String get lockedContent => 'This content is locked';

  @override
  String get unlockFullReport => 'Unlock Full Report';

  @override
  String get watchAdForSummary => 'Watch Ad for Summary';

  @override
  String get curiosityHook => 'Want to see the full analysis?';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get clearAllData => 'Clear All Data';

  @override
  String get clearAllDataConfirm =>
      'Delete all saved data? This cannot be undone.';

  @override
  String get dataCleared => 'All data cleared';

  @override
  String get creditBalance => 'Credit Balance';

  @override
  String creditCount(int count) {
    return '$count';
  }

  @override
  String get creditNeeded => 'Credits Required';

  @override
  String get creditNeededDesc => 'Each analysis costs 1 credit';

  @override
  String get creditPack5 => '5 Credits';

  @override
  String get creditPack15 => '15 Credits';

  @override
  String get creditPack30 => '30 Credits';

  @override
  String get creditWatchAd => 'Watch Ad for Free Credit';

  @override
  String creditUsed(int remaining) {
    return '1 credit used ($remaining remaining)';
  }

  @override
  String get signInTitle => 'Welcome to Fortella';

  @override
  String get signInSubtitle => 'Sign in to sync your credits across devices';

  @override
  String get signInWithApple => 'Sign in with Apple';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get continueWithoutAccount => 'Continue without account';

  @override
  String get accountSettings => 'Account';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutConfirm =>
      'Are you sure you want to sign out? You will switch to an anonymous account.';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirm =>
      'Are you sure you want to delete your account? All cloud data will be permanently deleted.';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get privacyPolicyContent =>
      'Privacy Policy\n\n1. Data Collected\nSocial login identifier (ID)\n\n2. Purpose\nUser identification and credit management\n\n3. Retention Period\nDeleted immediately upon account deletion\n\n4. Third-Party Sharing\nNone\n\n5. Contact\ncontact@fortella.app';

  @override
  String get accountLinked => 'Account linked successfully';

  @override
  String get linkAccount => 'Link Account';

  @override
  String get streakTitle => 'Daily Streak';

  @override
  String streakDays(int count) {
    return '$count-day streak';
  }

  @override
  String get streakReward => 'Check in 3 days in a row for a free credit';

  @override
  String get streakCongrats => 'Reward!';

  @override
  String get streakRewardReceived =>
      'You earned 1 free credit for your streak!';

  @override
  String get dailyCheckIn => 'Checked in today!';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get dailyMotivation1 => 'May good fortune be with you today';

  @override
  String get dailyMotivation2 => 'New possibilities await you';

  @override
  String get dailyMotivation3 => 'Trust your intuition today';

  @override
  String get dailyMotivation4 => 'Small changes bring great luck';

  @override
  String get dailyMotivation5 => 'A special connection may find you today';

  @override
  String get dailyMotivation6 => 'Listen to your inner voice';

  @override
  String get dailyMotivation7 => 'Fill your day with positive energy';

  @override
  String get emptyStateFirstFortune => 'Get your first reading';

  @override
  String get sharePromptTitle => 'Share your result with friends';

  @override
  String get shareAsImage => 'Share as image';

  @override
  String get shareAsText => 'Share as text';

  @override
  String get onboardingAhaTitle => 'Your Zodiac Fortune';

  @override
  String get onboardingAhaDesc =>
      'Select your birthday to get an instant mini reading';

  @override
  String get onboardingAhaMore =>
      'Complete your profile for a deeper analysis ✨';

  @override
  String get zodiacAries => 'Aries';

  @override
  String get zodiacTaurus => 'Taurus';

  @override
  String get zodiacGemini => 'Gemini';

  @override
  String get zodiacCancer => 'Cancer';

  @override
  String get zodiacLeo => 'Leo';

  @override
  String get zodiacVirgo => 'Virgo';

  @override
  String get zodiacLibra => 'Libra';

  @override
  String get zodiacScorpio => 'Scorpio';

  @override
  String get zodiacSagittarius => 'Sagittarius';

  @override
  String get zodiacCapricorn => 'Capricorn';

  @override
  String get zodiacAquarius => 'Aquarius';

  @override
  String get zodiacPisces => 'Pisces';

  @override
  String get zodiacFortuneAries =>
      'You\'re full of passion and courage! Strong energy for new beginnings surrounds you.';

  @override
  String get zodiacFortuneTaurus =>
      'You seek stability and abundance! Steady efforts will bear great fruit.';

  @override
  String get zodiacFortuneGemini =>
      'Your wit and communication skills shine! Diverse connections bring you luck.';

  @override
  String get zodiacFortuneCancer =>
      'Your warm heart and intuition are strong! Loved ones are the key to your fortune.';

  @override
  String get zodiacFortuneLeo =>
      'Charisma and confidence overflow in you! Opportunities for leadership await.';

  @override
  String get zodiacFortuneVirgo =>
      'Detailed and analytical, your pursuit of excellence leads to special opportunities.';

  @override
  String get zodiacFortuneLibra =>
      'You love harmony and beauty! Balanced choices bring great fortune.';

  @override
  String get zodiacFortuneScorpio =>
      'Deep insight and focus define you! Trust your intuition for a major turning point.';

  @override
  String get zodiacFortuneSagittarius =>
      'You love freedom and adventure! New experiences will enrich your life.';

  @override
  String get zodiacFortuneCapricorn =>
      'An icon of responsibility and patience! Your quiet efforts will be greatly rewarded.';

  @override
  String get zodiacFortuneAquarius =>
      'Original and progressive, your unique perspective creates special opportunities.';

  @override
  String get zodiacFortunePisces =>
      'Rich in emotion and imagination! Your artistic sense opens doors to fortune.';

  @override
  String get czRat => 'Rat';

  @override
  String get czOx => 'Ox';

  @override
  String get czTiger => 'Tiger';

  @override
  String get czRabbit => 'Rabbit';

  @override
  String get czDragon => 'Dragon';

  @override
  String get czSnake => 'Snake';

  @override
  String get czHorse => 'Horse';

  @override
  String get czGoat => 'Goat';

  @override
  String get czMonkey => 'Monkey';

  @override
  String get czRooster => 'Rooster';

  @override
  String get czDog => 'Dog';

  @override
  String get czPig => 'Pig';

  @override
  String get diaryTitle => 'My Fortune Diary';

  @override
  String get diaryHint => 'Write your thoughts about this reading...';

  @override
  String get diarySave => 'Save';

  @override
  String get diarySaved => 'Diary saved';

  @override
  String get diaryEmpty => 'Tap to record your thoughts';

  @override
  String get palmEduTitle => 'Palm Reading Guide';

  @override
  String get palmEduBannerTitle => 'Learn Palm Lines';

  @override
  String get palmEduBannerDesc => 'Discover the meaning behind each palm line';

  @override
  String get palmEduIntroTitle => 'Palm Reading Basics';

  @override
  String get palmEduIntroDesc =>
      'Palm reading is a self-discovery tool with thousands of years of history. Through the lines and shape of your palm, you can read personality, talents, and life flow.';

  @override
  String get palmEduMajorLines => 'MAJOR LINES';

  @override
  String get palmEduLifeLine => 'Life Line';

  @override
  String get palmEduLifeLineDesc =>
      'Runs from between the thumb and index finger down toward the wrist. Represents vitality, health, and energy.';

  @override
  String get palmEduLifeLineTips =>
      'The length of the life line is not directly related to lifespan. Depth and clarity matter more — a deep, clear line indicates strong vitality.';

  @override
  String get palmEduHeadLine => 'Head Line';

  @override
  String get palmEduHeadLineDesc =>
      'Starts between the thumb and index finger and crosses the palm. Shows thinking style, intellectual ability, and learning approach.';

  @override
  String get palmEduHeadLineTips =>
      'A straight line indicates logical/analytical thinking, while a curved line suggests creative/intuitive thinking. Longer lines mean deeper contemplation.';

  @override
  String get palmEduHeartLine => 'Heart Line';

  @override
  String get palmEduHeartLineDesc =>
      'Starts below the little finger and extends toward the index finger. Represents emotional expression, love, and relationship style.';

  @override
  String get palmEduHeartLineTips =>
      'A long line reaching the index finger suggests idealistic love; ending at the middle finger indicates a practical approach. Deeper curves mean richer emotions.';

  @override
  String get palmEduFateLine => 'Fate Line';

  @override
  String get palmEduFateLineDesc =>
      'Runs vertically from the wrist toward the middle finger. Shows career direction, life purpose, and social achievement.';

  @override
  String get palmEduFateLineTips =>
      'No fate line? Don\'t worry — it\'s common for free-spirited individuals. Multiple branches indicate versatility and diverse talents.';

  @override
  String get palmEduMinorLines => 'MINOR LINES';

  @override
  String get palmEduSunLine => 'Sun Line (Success Line)';

  @override
  String get palmEduSunLineDesc =>
      'A vertical line below the ring finger, associated with fame, success, and artistic talent.';

  @override
  String get palmEduSunLineTips =>
      'A clear sun line suggests public recognition. It can appear later in life, so consistent effort matters.';

  @override
  String get palmEduHealthLine => 'Health Line';

  @override
  String get palmEduHealthLineDesc =>
      'Runs from below the little finger toward the wrist, indicating overall health status.';

  @override
  String get palmEduHealthLineTips =>
      'Having no health line is actually a good sign. A prominent line may suggest areas needing health attention.';

  @override
  String get palmEduMarriageLine => 'Marriage Line';

  @override
  String get palmEduMarriageLineDesc =>
      'Short horizontal lines below the little finger, above the heart line. Indicates significant relationships and marriage timing.';

  @override
  String get palmEduMarriageLineTips =>
      'The number of lines doesn\'t mean number of marriages — they represent deep connections. The longest, clearest line is your most significant bond.';

  @override
  String get palmEduHandShape => 'HAND SHAPE ANALYSIS';

  @override
  String get palmEduHandShapeTitle => 'Palm and Finger Shape';

  @override
  String get palmEduHandShapeDesc =>
      'Palm size, finger length ratio, and knuckle shape are also important factors in understanding personality and talents.';

  @override
  String get palmEduHandShapeTips =>
      'Wide palms with short fingers indicate practical nature; narrow palms with long fingers suggest analytical/scholarly tendencies. Prominent knuckles prefer systematic thinking.';

  @override
  String get palmEduTipTitle => 'For More Accurate Readings';

  @override
  String get palmEduTipDesc =>
      'Analyzing both hands together gives better results. The left hand shows innate traits, the right hand shows current efforts. Take photos in bright lighting with your palm gently open.';

  @override
  String get seasonNewYear => 'New Year Fortune';

  @override
  String get seasonNewYearDesc =>
      'Start the year by checking your fortune for the year ahead';

  @override
  String get seasonSpring => 'Spring New Beginnings';

  @override
  String get seasonSpringDesc =>
      'Check today\'s fortune for your fresh start this spring';

  @override
  String get seasonSummer => 'Summer Palm Analysis';

  @override
  String get seasonSummerDesc =>
      'Read your energy through palm reading this vibrant summer';

  @override
  String get seasonAutumn => 'Autumn Face Reading';

  @override
  String get seasonAutumnDesc =>
      'In this season of harvest, discover the story in your face';

  @override
  String get seasonYearEnd => 'Next Year Preview';

  @override
  String get seasonYearEndDesc =>
      'As the year wraps up, preview your fortune for next year';

  @override
  String get seasonTagSpring => 'Spring Pick';

  @override
  String get seasonTagSummer => 'Summer Pick';

  @override
  String get seasonTagAutumn => 'Autumn Pick';

  @override
  String get seasonTagWinter => 'Winter Pick';

  @override
  String get seasonTagEvent => 'Seasonal Event';

  @override
  String get referralTitle => 'Invite Friends';

  @override
  String get referralDesc => 'Invite a friend and you both get 2 free credits!';

  @override
  String get referralMyCode => 'My Code';

  @override
  String get referralEnterCode => 'Have a friend\'s referral code?';

  @override
  String get referralApply => 'Apply';

  @override
  String referralShareText(String code) {
    return 'Get free AI fortune readings on Fortella! Referral code: $code\nhttps://fortella.app';
  }

  @override
  String referralCount(int count) {
    return '$count friends accepted your invitation';
  }

  @override
  String referralSuccess(int credits) {
    return 'Referral code applied! You received $credits credits';
  }

  @override
  String get referralInvalidCode => 'Invalid referral code';

  @override
  String get referralOwnCode => 'You cannot use your own referral code';

  @override
  String get referralAlreadyUsed => 'You have already used a referral code';

  @override
  String get referralAlreadyApplied => 'Referral code applied';

  @override
  String get referralError => 'Error processing referral code';
}
