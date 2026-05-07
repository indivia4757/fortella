// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Fortella';

  @override
  String get palmReading => 'हस्तरेखा विश्लेषण';

  @override
  String get faceReading => 'चेहरा विश्लेषण';

  @override
  String get palmInstruction => 'हस्तरेखाओं से अपनी किस्मत जानें';

  @override
  String get faceInstruction => 'अपने चेहरे की फ़ोटो लें या चुनें';

  @override
  String get aiAnalysisDescription =>
      'AI आपके भाग्य का विश्लेषण करके\nव्यक्तिगत रिपोर्ट देता है';

  @override
  String get palmAnalysisDescription =>
      'एक हाथ से भी विश्लेषण संभव है।\nदोनों हाथों से सटीकता बढ़ती है';

  @override
  String get leftHand => 'बायाँ हाथ';

  @override
  String get rightHand => 'दायाँ हाथ';

  @override
  String get leftHandDescription => 'मूल प्रवृत्ति';

  @override
  String get rightHandDescription => 'वर्तमान रुझान';

  @override
  String get leftHandDetail => 'जन्मजात स्वभाव और क्षमताएँ';

  @override
  String get rightHandDetail => 'वर्तमान स्थिति और प्रयासों के परिणाम';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get retakePhoto => 'दोबारा लें';

  @override
  String get takeFromCamera => 'कैमरे से लें';

  @override
  String get selectFromGallery => 'गैलरी से चुनें';

  @override
  String get selectAgain => 'दोबारा चुनें';

  @override
  String get analyzeFortune => 'भाग्य देखें';

  @override
  String get comprehensivePalmAnalysis => 'हस्तरेखा विश्लेषण परिणाम';

  @override
  String get leftHandAnalysis => 'बायें हाथ की हस्तरेखा';

  @override
  String get rightHandAnalysis => 'दायें हाथ की हस्तरेखा';

  @override
  String get analyzingPhoto => 'AI आपकी फ़ोटो का विश्लेषण कर रहा है...';

  @override
  String get error => 'त्रुटि';

  @override
  String get ok => 'ठीक है';

  @override
  String imageSelectionError(Object error) {
    return 'चित्र चयन त्रुटि: $error';
  }

  @override
  String fortuneAnalysisError(Object error) {
    return 'विश्लेषण त्रुटि: $error';
  }

  @override
  String get comprehensivePalmResult => 'हस्तरेखा विश्लेषण परिणाम';

  @override
  String get leftHandResult => 'बायें हाथ की हस्तरेखा';

  @override
  String get rightHandResult => 'दायें हाथ की हस्तरेखा';

  @override
  String get faceReadingResult => 'चेहरा विश्लेषण परिणाम';

  @override
  String get aiFortuneDescription => 'AI आपका व्यक्तिगत भाग्य बताता है';

  @override
  String get fortuneCheckDescription =>
      'हथेली की फ़ोटो लें और\nअपना भाग्य जानें';

  @override
  String get leftHandLabel => 'बायाँ हाथ (मूल प्रवृत्ति)';

  @override
  String get rightHandLabel => 'दायाँ हाथ (वर्तमान रुझान)';

  @override
  String get analyzeComprehensivePalm => 'संपूर्ण हस्तरेखा विश्लेषण';

  @override
  String get analyzeLeftHand => 'बायें हाथ की हस्तरेखा';

  @override
  String get analyzeRightHand => 'दायें हाथ की हस्तरेखा';

  @override
  String get analysisInProgress => 'आपका भाग्य पढ़ा जा रहा है...';

  @override
  String get copyResult => 'परिणाम कॉपी करें';

  @override
  String get shareResult => 'परिणाम शेयर करें';

  @override
  String get copiedToClipboard => 'क्लिपबोर्ड पर कॉपी हो गया';

  @override
  String get shareTitle => 'Fortella - भाग्य फल';

  @override
  String get coupleCompatibility => 'अनुकूलता विश्लेषण';

  @override
  String get coupleCompatibilityDescription =>
      'AI दो लोगों की अनुकूलता का विश्लेषण करता है';

  @override
  String get coupleCompatibilityAnalysis => 'अनुकूलता परिणाम';

  @override
  String get faceCompatibilityDescription =>
      'दो चेहरों की फ़ोटो से\nअनुकूलता जानें';

  @override
  String get palmCompatibilityDescription =>
      'दो हस्तरेखा फ़ोटो से\nअनुकूलता जानें';

  @override
  String get analysisMethodSelection => 'विश्लेषण विधि चुनें';

  @override
  String get faceCompatibility => 'चेहरा अनुकूलता';

  @override
  String get faceAnalysis => 'चेहरा विश्लेषण';

  @override
  String get palmCompatibility => 'हस्तरेखा अनुकूलता';

  @override
  String get palmAnalysis => 'हस्तरेखा विश्लेषण';

  @override
  String get firstPerson => 'पहला व्यक्ति';

  @override
  String get secondPerson => 'दूसरा व्यक्ति';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get analyzeCompatibility => 'अनुकूलता जाँचें';

  @override
  String get analyzePalmCompatibility => 'हस्तरेखा अनुकूलता जाँचें';

  @override
  String get analyzingCompatibility => 'अनुकूलता का विश्लेषण हो रहा है...';

  @override
  String get analyzingPalmCompatibility =>
      'हस्तरेखा अनुकूलता का विश्लेषण हो रहा है...';

  @override
  String get compatibilityAnalysisResult => 'अनुकूलता परिणाम';

  @override
  String get palmCompatibilityAnalysisResult => 'हस्तरेखा अनुकूलता परिणाम';

  @override
  String compatibilityAnalysisError(Object error) {
    return 'अनुकूलता विश्लेषण त्रुटि: $error';
  }

  @override
  String get reportContent => 'सामग्री रिपोर्ट';

  @override
  String get reportTitle => 'अनुचित सामग्री की रिपोर्ट करें';

  @override
  String get reportDescription =>
      'यदि आपको अनुचित या आपत्तिजनक सामग्री मिली है, तो कृपया हमें बताएँ।';

  @override
  String get reportReasonHint => 'कृपया रिपोर्ट का कारण बताएँ...';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get submit => 'भेजें';

  @override
  String get reportSubmitted => 'रिपोर्ट सफलतापूर्वक दर्ज हो गई';

  @override
  String reportError(Object error) {
    return 'रिपोर्ट भेजने में विफल: $error';
  }

  @override
  String get adWatchedAutoAnalysis =>
      'विज्ञापन देखा गया - विश्लेषण स्वचालित रूप से शुरू हो रहा है।';

  @override
  String get adSkippedPalmMessage =>
      'हस्तरेखा विश्लेषण के लिए विज्ञापन देखें। कृपया बटन दोबारा दबाएँ।';

  @override
  String get adSkippedFaceMessage =>
      'चेहरा विश्लेषण के लिए विज्ञापन देखें। कृपया बटन दोबारा दबाएँ।';

  @override
  String get adLoadingPalmMessage =>
      'विज्ञापन लोड हो रहा है। कृपया थोड़ी देर बाद हस्तरेखा विश्लेषण पुनः प्रयास करें।';

  @override
  String get adLoadingFaceMessage =>
      'विज्ञापन लोड हो रहा है। कृपया थोड़ी देर बाद चेहरा विश्लेषण पुनः प्रयास करें।';

  @override
  String get adNotWatchedMessage =>
      'विज्ञापन नहीं देखा गया। कृपया विश्लेषण बटन दोबारा दबाएँ या विज्ञापन देखें।';

  @override
  String get adLoadingWaitMessage =>
      'विज्ञापन लोड हो रहा है। कृपया थोड़ी देर बाद पुनः प्रयास करें।';

  @override
  String copyFailed(Object error) {
    return 'कॉपी विफल: $error';
  }

  @override
  String shareFailed(Object error) {
    return 'शेयर विफल: $error';
  }

  @override
  String get reportProcessing => 'रिपोर्ट प्रोसेस हो रही है...';

  @override
  String get unknownError => 'एक अज्ञात त्रुटि हुई।';

  @override
  String get profileSettings => 'प्रोफ़ाइल सेटिंग्स';

  @override
  String get name => 'नाम';

  @override
  String get nameHint => 'अपना नाम दर्ज करें';

  @override
  String get birthDate => 'जन्म तिथि';

  @override
  String get birthDateHint => 'अपनी जन्म तिथि चुनें';

  @override
  String get birthTime => 'जन्म समय';

  @override
  String get birthTimeHint => 'अपना जन्म समय चुनें';

  @override
  String get gender => 'लिंग';

  @override
  String get male => 'पुरुष';

  @override
  String get female => 'महिला';

  @override
  String get profileInfo => 'प्रोफ़ाइल जानकारी';

  @override
  String get saveProfile => 'प्रोफ़ाइल सहेजें';

  @override
  String get profileSaved => 'प्रोफ़ाइल सफलतापूर्वक सहेजी गई।';

  @override
  String get notification => 'सूचना';

  @override
  String get enterName => 'कृपया अपना नाम दर्ज करें।';

  @override
  String get selectBirthDate => 'कृपया अपनी जन्म तिथि चुनें।';

  @override
  String get selectBirthTime => 'कृपया अपना जन्म समय चुनें।';

  @override
  String get selectGender => 'कृपया अपना लिंग चुनें।';

  @override
  String get age => 'उम्र';

  @override
  String ageYears(Object age) {
    return '$age वर्ष';
  }

  @override
  String get birthTimeLabel => 'जन्म समय';

  @override
  String get fortuneInfo => 'भाग्य प्रोफ़ाइल';

  @override
  String get zodiacSign => 'राशि';

  @override
  String get chineseZodiac => 'चीनी राशि';

  @override
  String get fourPillars => 'जन्म कुंडली';

  @override
  String get palmImages => 'हस्तरेखा चित्र';

  @override
  String get addImage => 'जोड़ें';

  @override
  String get changeImage => 'बदलें';

  @override
  String get deleteImage => 'हटाएँ';

  @override
  String get selectImageSource => 'चित्र स्रोत चुनें';

  @override
  String get leftHandImageSaved => 'बायें हाथ का चित्र सहेजा गया।';

  @override
  String get rightHandImageSaved => 'दायें हाथ का चित्र सहेजा गया।';

  @override
  String get imageSaveFailed => 'चित्र सहेजने में विफल।';

  @override
  String imageSelectionFailed(Object error) {
    return 'चित्र चयन त्रुटि: $error';
  }

  @override
  String get deleteImageTitle => 'चित्र हटाएँ';

  @override
  String get deleteLeftHandConfirm =>
      'क्या आप बायें हाथ का चित्र हटाना चाहते हैं?';

  @override
  String get deleteRightHandConfirm =>
      'क्या आप दायें हाथ का चित्र हटाना चाहते हैं?';

  @override
  String get leftHandImageDeleted => 'बायें हाथ का चित्र हटा दिया गया।';

  @override
  String get rightHandImageDeleted => 'दायें हाथ का चित्र हटा दिया गया।';

  @override
  String get selectImageMethod => 'चित्र चयन विधि';

  @override
  String get useProfileImage => 'प्रोफ़ाइल चित्र का उपयोग करें';

  @override
  String noProfileImage(Object hand) {
    return 'प्रोफ़ाइल में $hand का चित्र सहेजा नहीं गया है।';
  }

  @override
  String get sajuFortune => 'जन्म कुंडली विश्लेषण';

  @override
  String get sajuFortuneDescription => 'जन्म डेटा से अपनी जन्मजात किस्मत जानें';

  @override
  String get biorhythm => 'बायोरिदम';

  @override
  String get todayFortune => 'आज का भाग्य';

  @override
  String get monthlyFortune => 'मासिक भाग्य';

  @override
  String get biorhythmDescription => 'शरीर, मन और बुद्धि की स्थिति जानें';

  @override
  String get todayFortuneDescription => 'आज आपके लिए कैसी ऊर्जा और भाग्य है';

  @override
  String get monthlyFortuneDescription => 'इस माह के प्रमुख रुझान और शुभ समय';

  @override
  String get adRequired => 'विज्ञापन आवश्यक';

  @override
  String adRequiredMessage(Object feature) {
    return 'विज्ञापन पूरा नहीं देखा गया।\n$feature देखने के लिए कृपया विज्ञापन देखें।';
  }

  @override
  String get biorhythmAdRequired =>
      'बायोरिदम देखने के लिए कृपया विज्ञापन देखें।';

  @override
  String get todayFortuneAdRequired =>
      'आज का भाग्य देखने के लिए विज्ञापन देखें।';

  @override
  String get monthlyFortuneAdRequired =>
      'मासिक भाग्य देखने के लिए विज्ञापन देखें।';

  @override
  String get palmAdRequired =>
      'हस्तरेखा विश्लेषण के लिए विज्ञापन देखें।\nकृपया पुनः प्रयास करें।';

  @override
  String get sajuAdRequired =>
      'जन्म कुंडली विश्लेषण के लिए विज्ञापन देखें।\nकृपया पुनः प्रयास करें।';

  @override
  String get compatibilityAdRequired =>
      'अनुकूलता विश्लेषण के लिए विज्ञापन देखें।\nकृपया पुनः प्रयास करें।';

  @override
  String get analyzing => 'विश्लेषण जारी';

  @override
  String get calculatingBiorhythm => 'बायोरिदम की गणना हो रही है...';

  @override
  String get generatingTodayFortune =>
      'आपकी प्रोफ़ाइल के आधार पर\nआज का भाग्य तैयार हो रहा है...';

  @override
  String get generatingMonthlyFortune =>
      'आपकी प्रोफ़ाइल के आधार पर\nमासिक भाग्य तैयार हो रहा है...';

  @override
  String get analyzeBiorhythm => 'बायोरिदम जाँचें';

  @override
  String get generateTodayFortune => 'आज का भाग्य देखें';

  @override
  String get generateMonthlyFortune => 'मासिक भाग्य देखें';

  @override
  String get biorhythmAnalysisDescription =>
      'आपकी जन्म तिथि के आधार पर\nशरीर, मन और बुद्धि की लय का विश्लेषण।';

  @override
  String get todayFortuneAnalysisDescription =>
      'आपकी प्रोफ़ाइल के आधार पर\nAI आज का भाग्य बताता है।';

  @override
  String get monthlyFortuneAnalysisDescription =>
      'आपकी प्रोफ़ाइल के आधार पर\nAI मासिक भाग्य बताता है।';

  @override
  String get profileRequired => 'प्रोफ़ाइल आवश्यक है';

  @override
  String get palmImageRequired => 'हस्तरेखा चित्र आवश्यक';

  @override
  String profileRequiredMessage(Object feature) {
    return '$feature देखने के लिए\nकृपया अपनी प्रोफ़ाइल पूरी करें।';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return '$feature के लिए\nकृपया हस्तरेखा फ़ोटो अपलोड करें।';
  }

  @override
  String get goToProfileSettings => 'प्रोफ़ाइल सेटिंग्स पर जाएँ';

  @override
  String get dateSelection => 'तिथि चयन';

  @override
  String get monthSelection => 'माह चयन';

  @override
  String get yesterday => 'कल (बीता)';

  @override
  String get today => 'आज';

  @override
  String get tomorrow => 'कल (आने वाला)';

  @override
  String get lastMonth => 'पिछला माह';

  @override
  String get thisMonth => 'इस माह';

  @override
  String get nextMonth => 'अगला माह';

  @override
  String get biorhythmChart => 'बायोरिदम चार्ट';

  @override
  String get biorhythmDetails => 'बायोरिदम विवरण';

  @override
  String get todaysAdvice => 'आज की सलाह';

  @override
  String get physicalRhythm => 'शारीरिक लय';

  @override
  String get emotionalRhythm => 'भावनात्मक लय';

  @override
  String get intellectualRhythm => 'बौद्धिक लय';

  @override
  String get physical => 'शारीरिक';

  @override
  String get emotional => 'भावनात्मक';

  @override
  String get intellectual => 'बौद्धिक';

  @override
  String get physicalDescription => 'शारीरिक शक्ति, स्वास्थ्य, व्यायाम क्षमता';

  @override
  String get emotionalDescription => 'मनोदशा, भावनाएँ, रचनात्मकता';

  @override
  String get intellectualDescription =>
      'विचार शक्ति, एकाग्रता, सीखने की क्षमता';

  @override
  String get high => 'उच्च';

  @override
  String get medium => 'मध्यम';

  @override
  String get low => 'निम्न';

  @override
  String get fortuneResult => 'भाग्य परिणाम';

  @override
  String get fortuneDisclaimer => '* यह केवल मनोरंजन और आत्म-चिंतन के लिए है।';

  @override
  String get share => 'शेयर करें';

  @override
  String get refresh => 'रिफ्रेश';

  @override
  String get send => 'भेजें';

  @override
  String get close => 'बंद करें';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get viewFortune => 'भाग्य देखें';

  @override
  String get chineseName => 'चीनी नाम';

  @override
  String get chineseNameOptional => 'चीनी नाम (वैकल्पिक)';

  @override
  String get chineseNameHint => 'उदा., 金英熙';

  @override
  String get chineseNameHelper => 'पंचतत्व विश्लेषण के लिए चीनी नाम दर्ज करें';

  @override
  String get nameLabel => 'नाम';

  @override
  String get ageLabel => 'उम्र';

  @override
  String get genderLabel => 'लिंग';

  @override
  String get zodiacSignLabel => 'राशि';

  @override
  String get chineseZodiacLabel => 'चीनी राशि';

  @override
  String get dailyFortune => 'आज का भाग्य';

  @override
  String get analysisInterrupted => 'विश्लेषण बाधित';

  @override
  String get analysisInterruptedMessage =>
      'अभी आपका भाग्य पढ़ा जा रहा है।\nक्या आप रुककर बाहर जाना चाहते हैं?';

  @override
  String get continueAnalysis => 'विश्लेषण जारी रखें';

  @override
  String get stopAndExit => 'रुकें और बाहर जाएँ';

  @override
  String estimatedTime(Object seconds) {
    return 'अनुमानित समय: लगभग $seconds सेकंड';
  }

  @override
  String get almostDone => 'लगभग पूरा हो गया...';

  @override
  String get couplePalmCompatibilityAnalysis => 'हस्तरेखा अनुकूलता विश्लेषण';

  @override
  String get adSkippedCompatibilityMessage =>
      'अनुकूलता विश्लेषण के लिए विज्ञापन देखना आवश्यक है। कृपया बटन दोबारा दबाएँ।';

  @override
  String get adLoadingCompatibilityMessage =>
      'विज्ञापन लोड हो रहा है। कृपया थोड़ी देर बाद अनुकूलता विश्लेषण पुनः प्रयास करें।';

  @override
  String get biorhythmAllHigh =>
      'सभी लय चरम पर हैं! महत्वपूर्ण निर्णय लेने या नई चुनौतियों के लिए यह उत्तम समय है।';

  @override
  String get biorhythmAllLow =>
      'सभी लय निम्न हैं। आज आराम करें और ऊर्जा संचित करें।';

  @override
  String get biorhythmPhysicalHigh =>
      'शारीरिक लय सक्रिय है। व्यायाम या शारीरिक कार्यों के लिए अच्छा समय है।';

  @override
  String get biorhythmEmotionalHigh =>
      'भावनात्मक लय अच्छी है। रचनात्मक कार्य या संवाद पर ध्यान दें।';

  @override
  String get biorhythmIntellectualHigh =>
      'बौद्धिक लय उत्कृष्ट है। पढ़ाई या जटिल समस्याओं को सुलझाने का शानदार दिन है।';

  @override
  String get biorhythmStable =>
      'आज संतुलित स्थिति है। दैनिक गतिविधियाँ जारी रखें और संतुलन बनाएँ।';

  @override
  String profileInfoTitle(Object name) {
    return '$name की जानकारी';
  }

  @override
  String get sajuAnalysisTitle => 'जन्म कुंडली विश्लेषण';

  @override
  String get sajuAnalysisDescription =>
      'AI आपके जन्म डेटा से कुंडली विश्लेषण तैयार करता है।\nचीनी नाम जोड़ने पर पंचतत्व विश्लेषण भी शामिल होता है।';

  @override
  String get sajuProfileRequiredMessage =>
      'जन्म कुंडली विश्लेषण के लिए अपनी प्रोफ़ाइल पूरी करें।';

  @override
  String get viewSajuFortune => 'जन्म कुंडली देखें';

  @override
  String get analyzingSaju => 'जन्म कुंडली विश्लेषण तैयार हो रहा है...';

  @override
  String get sajuResultTitle => 'जन्म कुंडली परिणाम';

  @override
  String get adSkippedSajuMessage =>
      'जन्म कुंडली विश्लेषण देखने के लिए कृपया विज्ञापन देखें।';

  @override
  String fortuneGenerationError(Object error) {
    return 'भाग्य फल बनाने में त्रुटि: $error';
  }

  @override
  String get shareSajuTitle => 'मेरा जन्म कुंडली विश्लेषण';

  @override
  String get shareAppFooter => '- Fortella भाग्य फल';

  @override
  String shareTodayFortuneTitle(Object date, Object name) {
    return '$name का आज का भाग्य ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(Object month, Object name) {
    return '$name का $month भाग्य';
  }

  @override
  String get myProfile => 'मेरी प्रोफ़ाइल';

  @override
  String get partnerProfile => 'साथी की प्रोफ़ाइल';

  @override
  String get profileRequiredTitle => 'प्रोफ़ाइल जानकारी आवश्यक है';

  @override
  String get destinyMatch => 'भाग्य मिलान';

  @override
  String get findDestinyMatch => 'अपना जोड़ा खोजें';

  @override
  String get chatList => 'चैट सूची';

  @override
  String get searchingDestiny => 'अनुकूल साथी खोजा जा रहा है...';

  @override
  String get noMatchesFound => 'कोई मिलान नहीं मिला';

  @override
  String get tryAgainLater => 'कृपया बाद में पुनः प्रयास करें';

  @override
  String get completeProfileFirst => 'कृपया पहले अपनी प्रोफ़ाइल पूरी करें';

  @override
  String get profileRequiredInfoMatching =>
      'नाम, जन्म तिथि, जन्म समय और लिंग\nआवश्यक है।';

  @override
  String get goBack => 'वापस जाएँ';

  @override
  String get compatibilityAnalysis => 'अनुकूलता परिणाम';

  @override
  String get matchRequest => 'मिलान अनुरोध';

  @override
  String matchRequestSent(Object name) {
    return '$name को मिलान अनुरोध भेज दिया गया!';
  }

  @override
  String get matchRequestFailed => 'मिलान अनुरोध विफल। कृपया पुनः प्रयास करें।';

  @override
  String get errorOccurred => 'एक त्रुटि हुई';

  @override
  String get retry => 'पुनः प्रयास';

  @override
  String get zodiacCompatibility => 'राशि';

  @override
  String get chineseZodiacCompatibility => 'चीनी राशि';

  @override
  String get sajuCompatibility => 'जन्म कुंडली';

  @override
  String get ageCompatibility => 'उम्र';

  @override
  String compatibilityAnalysisFor(Object name) {
    return '$name के साथ अनुकूलता';
  }

  @override
  String get sajuBasedCompatibility => 'जन्म कुंडली आधारित अनुकूलता';

  @override
  String get totalAdvice => 'समग्र सलाह';

  @override
  String get perfectMatch => 'परम जोड़ी';

  @override
  String get goodMatch => 'उच्च अनुकूलता';

  @override
  String get averageMatch => 'सामान्य';

  @override
  String get needsEffort => 'प्रयास आवश्यक';

  @override
  String get notCompatible => 'असंगत';

  @override
  String bornInYear(Object year) {
    return '$year में जन्मे';
  }

  @override
  String points(Object score) {
    return '$score अंक';
  }

  @override
  String scoreOutOf(Object max, Object score) {
    return '$score/$max अंक';
  }

  @override
  String get me => 'मैं';

  @override
  String get partner => 'साथी';

  @override
  String get cannotAnalyze => 'विश्लेषण संभव नहीं';

  @override
  String get sajuFourPillars => 'जन्म कुंडली (四柱) विश्लेषण';

  @override
  String get dayPillar => 'दिन स्तंभ';

  @override
  String get yearPillar => 'वर्ष स्तंभ';

  @override
  String get monthPillar => 'माह स्तंभ';

  @override
  String get hourPillar => 'समय स्तंभ';

  @override
  String get spouseDestiny => 'जीवनसाथी लक्षण';

  @override
  String get ancestorDestiny => 'पारिवारिक पृष्ठभूमि';

  @override
  String get parentDestiny => 'पालन-पोषण';

  @override
  String get childDestiny => 'उत्तर जीवन का ध्यान';

  @override
  String get zodiacCompatibilityTitle => 'राशि अनुकूलता';

  @override
  String get chineseZodiacCompatibilityTitle => 'चीनी राशि अनुकूलता';

  @override
  String get ageCompatibilityTitle => 'उम्र विश्लेषण';

  @override
  String get heavenlyStem => 'स्वर्गीय तना';

  @override
  String get earthlyBranch => 'सांसारिक शाखा';

  @override
  String get analyzingSajuInfo =>
      'जन्म प्रोफ़ाइल जानकारी का विश्लेषण हो रहा है...';

  @override
  String get loadingDetailInfo => 'विस्तृत जानकारी लोड हो रही है...';

  @override
  String get gradeDescriptionPerfect =>
      'बहुत उच्च अनुकूलता। आप एक-दूसरे के पूरक हैं।';

  @override
  String get gradeDescriptionGood =>
      'उच्च अनुकूलता। आपमें कई चीज़ें मेल खाती हैं।';

  @override
  String get gradeDescriptionAverage =>
      'मध्यम अनुकूलता। प्रयास से अच्छा रिश्ता बन सकता है।';

  @override
  String get gradeDescriptionChallenge =>
      'चुनौतीपूर्ण जोड़ी। एक-दूसरे को समझने के लिए प्रयास ज़रूरी है।';

  @override
  String get gradeDescriptionDifficult =>
      'विपरीत प्रवृत्तियाँ। समझदारी और धैर्य से सुधार संभव है।';

  @override
  String get advicePerfect =>
      'अनुकूलता बहुत अच्छी है। एक-दूसरे की ताकत को उजागर कर रिश्ते को मज़बूत रखें।';

  @override
  String get adviceGood =>
      'अनुकूलता अच्छी है। खुला संवाद समझ को और गहरा करता है।';

  @override
  String get adviceAverage =>
      'अनुकूलता सामान्य है। भिन्नताओं का सम्मान करें तो रिश्ता और गहरा होगा।';

  @override
  String get adviceChallenge =>
      'चुनौतीपूर्ण जोड़ी, लेकिन असंभव नहीं। भिन्नताओं को समझना ज़रूरी है।';

  @override
  String get adviceDifficult =>
      'चुनौतीपूर्ण जोड़ी। धैर्य और देखभाल से बंधन मज़बूत हो सकता है।';

  @override
  String get bornYear => 'जन्म वर्ष';

  @override
  String get findDestinyMatchDescription => 'अपने भाग्य के साथी को खोजें';

  @override
  String get chatListDescription => 'मिलान हुए साथियों से बात करें';

  @override
  String get chineseZodiacSuffix => '';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderFemale => 'महिला';

  @override
  String get countryLabel => 'देश';

  @override
  String get selectCountry => 'देश चुनें';

  @override
  String get countrySouthKorea => 'दक्षिण कोरिया';

  @override
  String get countryUSA => 'अमेरिका';

  @override
  String get countryChina => 'चीन';

  @override
  String get countryJapan => 'जापान';

  @override
  String get countryUK => 'ब्रिटेन';

  @override
  String get countryFrance => 'फ़्रांस';

  @override
  String get countryGermany => 'जर्मनी';

  @override
  String get countryCanada => 'कनाडा';

  @override
  String get countryAustralia => 'ऑस्ट्रेलिया';

  @override
  String get countryTaiwan => 'ताइवान';

  @override
  String get countryHongKong => 'हांगकांग';

  @override
  String get countrySingapore => 'सिंगापुर';

  @override
  String get countryThailand => 'थाईलैंड';

  @override
  String get countryVietnam => 'वियतनाम';

  @override
  String get countryOther => 'अन्य';

  @override
  String get elementFire => 'अग्नि';

  @override
  String get elementEarth => 'पृथ्वी';

  @override
  String get elementAir => 'वायु';

  @override
  String get elementWater => 'जल';

  @override
  String get elementUnknown => 'अज्ञात';

  @override
  String get relationSameElement => 'समान तत्व (उच्च अनुकूलता)';

  @override
  String get relationCompatible => 'अनुकूल';

  @override
  String get relationConflicting => 'विरोधी';

  @override
  String get relationNeutral => 'तटस्थ';

  @override
  String get relationCannotAnalyze => 'विश्लेषण संभव नहीं';

  @override
  String zodiacDescSameElement(Object element) {
    return 'आप दोनों $element तत्व के हैं, जिसका अर्थ है कि आपके स्वभाव और मूल्य अच्छी तरह मेल खाते हैं। आप गहरे जुड़ाव बना सकते हैं और एक-दूसरे को सहज रूप से समझ सकते हैं।';
  }

  @override
  String zodiacDescCompatible(Object elementA, Object elementB) {
    return '$elementA और $elementB एक-दूसरे के पूरक हैं। आप एक-दूसरे की ताकत उजागर कर सकते हैं और कमियों को पूरा कर सकते हैं।';
  }

  @override
  String zodiacDescConflicting(Object elementA, Object elementB) {
    return '$elementA और $elementB में टकराव हो सकता है। अलग-अलग प्रवृत्तियों से मतभेद हो सकते हैं, लेकिन प्रयास से संतुलन बन सकता है।';
  }

  @override
  String zodiacDescNeutral(Object elementA, Object elementB) {
    return '$elementA और $elementB का तटस्थ संबंध है। न विशेष अच्छा न बुरा, आपसी प्रयास से रिश्ता बढ़ सकता है।';
  }

  @override
  String get zodiacDescNoInfo =>
      'सटीक विश्लेषण के लिए राशि की जानकारी अपर्याप्त है।';

  @override
  String get noInfo => 'जानकारी नहीं';

  @override
  String get chineseZodiacRelationSamhap => 'उच्च संरेखण';

  @override
  String get chineseZodiacRelationYukhap => 'स्थिर संरेखण';

  @override
  String get chineseZodiacRelationSangchung => 'संभावित तनाव';

  @override
  String get chineseZodiacRelationNormal => 'तटस्थ संरेखण';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA और $zodiacB उच्च संरेखण दिखाते हैं। आपकी ऊर्जाएँ अच्छी तरह मेल खाती हैं और तालमेल बनाती हैं।';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA और $zodiacB स्थिर संरेखण दिखाते हैं जो निकटता बढ़ाता है।';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA और $zodiacB में विपरीत प्रवृत्तियाँ हो सकती हैं। समझदारी और विचारशीलता से अच्छा रिश्ता बन सकता है।';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA और $zodiacB तटस्थ संरेखण दिखाते हैं। आपसी प्रयास से अच्छा रिश्ता बनाया जा सकता है।';
  }

  @override
  String get chineseZodiacDescNoInfo =>
      'सटीक विश्लेषण के लिए चीनी राशि की जानकारी अपर्याप्त है।';

  @override
  String get ageRelationPeers => 'हमउम्र (सर्वोत्तम)';

  @override
  String get ageRelationModerate => 'उचित अंतर';

  @override
  String get ageRelationSomeDiff => 'कुछ अंतर';

  @override
  String get ageRelationLargeDiff => 'बड़ा अंतर';

  @override
  String ageDescPeers(Object diff) {
    return '$diff वर्ष का अंतर - आप लगभग हमउम्र हैं। एक ही पीढ़ी के रूप में संस्कृति और मूल्य आसानी से साझा कर सकते हैं और समान रिश्ता बना सकते हैं।';
  }

  @override
  String ageDescModerate(Object diff) {
    return '$diff वर्ष का अंतर उचित है। आप अलग-अलग अनुभव साझा कर सकते हैं और पीढ़ी का अंतर भी अधिक नहीं है।';
  }

  @override
  String ageDescSomeDiff(Object diff) {
    return '$diff वर्ष का अंतर है। पीढ़ी का फ़र्क़ महसूस हो सकता है, लेकिन अलग दृष्टिकोण रिश्ते में ताज़गी ला सकता है।';
  }

  @override
  String ageDescLargeDiff(Object diff) {
    return '$diff वर्ष का बड़ा अंतर है। पीढ़ीगत मूल्यों में भिन्नता हो सकती है, लेकिन आपसी सम्मान और समझ से इसे पार किया जा सकता है।';
  }

  @override
  String get ageDescNoInfo =>
      'सटीक विश्लेषण के लिए उम्र की जानकारी अपर्याप्त है।';

  @override
  String ageYearsOld(Object age) {
    return '$age वर्ष';
  }

  @override
  String get sajuDescExcellent =>
      'जन्म कुंडली अनुकूलता उत्कृष्ट है। आपकी ऊर्जाएँ स्थिर रिश्ते के लिए मेल खाती हैं।';

  @override
  String get sajuDescGood =>
      'जन्म कुंडली अनुकूलता अच्छी है। प्रयास से मज़बूत रिश्ता संभव है।';

  @override
  String get sajuDescAverage =>
      'जन्म कुंडली अनुकूलता सामान्य है। भिन्नताओं को स्वीकार करना ज़रूरी है।';

  @override
  String get sajuDescChallenging =>
      'जन्म कुंडली में चुनौतीपूर्ण जोड़ी। लेकिन यह केवल मार्गदर्शन है — प्रेम और प्रयास सब पार कर सकते हैं।';

  @override
  String get sajuDescNoInfo =>
      'सटीक विश्लेषण के लिए जन्म कुंडली डेटा अपर्याप्त है।';

  @override
  String get pillarDayImportance =>
      'दिन स्तंभ मूल स्वभाव और जीवनसाथी की गतिशीलता को दर्शाता है।';

  @override
  String get pillarYearImportance =>
      'वर्ष स्तंभ पारिवारिक पृष्ठभूमि और प्रारंभिक वातावरण को दर्शाता है।';

  @override
  String get pillarMonthImportance =>
      'माह स्तंभ पालन-पोषण और युवा जीवन के पैटर्न को दर्शाता है।';

  @override
  String get pillarHourImportance =>
      'समय स्तंभ उत्तर जीवन के पैटर्न को दर्शाता है।';

  @override
  String pillarDescExcellent(Object importance, Object pillar) {
    return '$pillar बहुत अच्छा मेल खाता है! स्वर्गीय तना और सांसारिक शाखा दोनों सामंजस्यपूर्ण हैं। $importance';
  }

  @override
  String pillarDescGood(Object importance, Object pillar) {
    return '$pillar काफ़ी अच्छा है। $importance';
  }

  @override
  String pillarDescSomeConflict(Object importance, Object pillar) {
    return '$pillar में कुछ विरोध है। $importance';
  }

  @override
  String pillarDescConflict(Object importance, Object pillar) {
    return '$pillar में विरोध है जिस पर ध्यान देना ज़रूरी है। लेकिन प्रयास से इसे पार किया जा सकता है। $importance';
  }

  @override
  String pillarDescNoInfo(Object importance, Object pillar) {
    return '$pillar की जानकारी अपर्याप्त है। $importance';
  }

  @override
  String get stemRelationHap =>
      'स्वर्गीय तना सामंजस्य - एक-दूसरे की ओर आकर्षित';

  @override
  String get stemRelationChung => 'स्वर्गीय तना विरोध - टकरावपूर्ण';

  @override
  String get stemRelationNormal => 'सामान्य संबंध';

  @override
  String get branchRelationHap => 'सांसारिक शाखा सामंजस्य - तालमेलपूर्ण';

  @override
  String get branchRelationChung => 'सांसारिक शाखा विरोध - टकरावपूर्ण';

  @override
  String get branchRelationNormal => 'सामान्य संबंध';

  @override
  String get matchRequests => 'मिलान अनुरोध';

  @override
  String get matchRequestsDescription => 'आने वाले मिलान अनुरोध देखें';

  @override
  String get noMatchRequests => 'कोई मिलान अनुरोध नहीं मिला';

  @override
  String matchRequestFrom(Object name) {
    return '$name ने आपको मिलान अनुरोध भेजा है';
  }

  @override
  String get viewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get acceptMatch => 'स्वीकार करें';

  @override
  String get rejectMatch => 'अस्वीकार करें';

  @override
  String get matchAccepted => 'मिलान अनुरोध स्वीकार किया गया';

  @override
  String get matchRejected => 'मिलान अनुरोध अस्वीकार किया गया';

  @override
  String get matchActionFailed => 'कार्रवाई विफल। कृपया पुनः प्रयास करें';

  @override
  String get userProfile => 'प्रोफ़ाइल';

  @override
  String get basicInfo => 'मूल जानकारी';

  @override
  String get requestedAt => 'अनुरोध समय';

  @override
  String get noProfileData => 'प्रोफ़ाइल डेटा उपलब्ध नहीं है';

  @override
  String get acceptedMatches => 'स्वीकृत मिलान';

  @override
  String get acceptedMatchesDescription =>
      'जिन लोगों ने आपका अनुरोध स्वीकार किया';

  @override
  String get noAcceptedMatches => 'अभी तक कोई स्वीकृत मिलान नहीं';

  @override
  String matchAcceptedBy(Object name) {
    return '$name ने आपका मिलान अनुरोध स्वीकार किया';
  }

  @override
  String get acceptedAt => 'स्वीकृति समय';

  @override
  String get incomingRequests => 'आने वाले अनुरोध';

  @override
  String get acceptedNotifications => 'स्वीकृत';

  @override
  String get tabHome => 'होम';

  @override
  String get tabReadings => 'भाग्य';

  @override
  String get tabMatching => 'मिलान';

  @override
  String get tabChat => 'चैट';

  @override
  String get tabProfile => 'प्रोफ़ाइल';

  @override
  String get readingsHubTitle => 'भाग्य मेनू';

  @override
  String get readingsSectionTitle => 'मेनू';

  @override
  String get dailyInsightsTitle => 'दैनिक भाग्य';

  @override
  String get relationshipInsightsTitle => 'अनुकूलता';

  @override
  String get connectSectionTitle => 'जुड़ाव';

  @override
  String get homeGreetingTitle => 'नमस्ते';

  @override
  String get homeGreetingSubtitle => 'आज का अपना भाग्य जानें।';

  @override
  String get startInsight => 'भाग्य देखें';

  @override
  String get noActiveChats => 'अभी कोई सक्रिय चैट नहीं';

  @override
  String get chatStartPrompt => 'बातचीत शुरू करें';

  @override
  String get chatInputHint => 'संदेश लिखें...';

  @override
  String get handInsightTitle => 'हस्तरेखा विश्लेषण';

  @override
  String get handInsightSubtitle =>
      'हथेली की फ़ोटो लें और AI से अपनी रेखाएँ पढ़वाएँ।';

  @override
  String get handInsightCaptureTitle => 'हाथ की फ़ोटो लें';

  @override
  String get handInsightCaptureHint =>
      'स्पष्ट, अच्छी रोशनी में हथेली की फ़ोटो लें।';

  @override
  String get handInsightSideTitle => 'हाथ की दिशा चुनें';

  @override
  String get handInsightAnalyze => 'मेरी हस्तरेखा पढ़ें';

  @override
  String get handInsightResultTitle => 'हस्तरेखा विश्लेषण रिपोर्ट';

  @override
  String get handInsightEducationNote =>
      'यह दृश्य हाथ की संरचना और सांस्कृतिक संदर्भों पर आधारित शैक्षिक ओवरले है। भविष्यवाणी नहीं।';

  @override
  String get handInsightSummaryTitle => 'सारांश';

  @override
  String get handInsightExploreTitle => 'रेखाएँ जानें';

  @override
  String get handInsightDetailTitle => 'रेखा विवरण';

  @override
  String get lineCardAnatomyTitle => 'शरीर रचना';

  @override
  String get lineCardHistoryTitle => 'इतिहास और संस्कृति';

  @override
  String get lineCardPracticeTitle => 'आत्म-चिंतन अभ्यास';

  @override
  String get summaryCard1Title => 'अवलोकन बिंदु';

  @override
  String get summaryCard1Body =>
      'विस्तार में जाने से पहले हथेली का आकार, त्वचा की बनावट और प्रमुख रेखाएँ देखें।';

  @override
  String get summaryCard2Title => 'रेखा विविधता';

  @override
  String get summaryCard2Body =>
      'रेखाओं की गहराई और निरंतरता स्वाभाविक रूप से भिन्न होती है; अंतर अक्सर गतिविधि, कार्य और आदतों को दर्शाते हैं।';

  @override
  String get summaryCard3Title => 'संदर्भ महत्वपूर्ण है';

  @override
  String get summaryCard3Body =>
      'सांस्कृतिक व्याख्याएँ क्षेत्र और युग के अनुसार भिन्न होती हैं; इन्हें कहानियों की तरह लें, तथ्य नहीं।';

  @override
  String get summaryCard4Title => 'आत्म-चिंतन';

  @override
  String get summaryCard4Body =>
      'ओवरले का उपयोग करके अपनी आदतों, तनाव और संवाद शैली पर विचार करें।';

  @override
  String get summaryCard5Title => 'देखभाल और जागरूकता';

  @override
  String get summaryCard5Body =>
      'यदि कोई जलन या दर्द हो, तो पहले देखभाल करें और ज़रूरत पड़ने पर विशेषज्ञ से मिलें।';

  @override
  String get lineLifeTitle => 'जीवन रेखा';

  @override
  String get lineLifeSummary =>
      'अँगूठे के पास एक प्रमुख वक्र। सांस्कृतिक रूप से जीवन शक्ति से जोड़ा जाता है।';

  @override
  String get lifeAnatomyBody =>
      'यह रेखा अँगूठे की गति और पकड़ से बनी स्वाभाविक मोड़ की सिलवटों का अनुसरण करती है।';

  @override
  String get lifeHistoryBody =>
      'कई परंपराएँ इसे जीवन शक्ति से जोड़ती हैं; आधुनिक दृष्टिकोण इसे प्रतीकात्मक कथा मानता है।';

  @override
  String get lifePracticeBody =>
      'आराम, गतिविधि और दैनिक दिनचर्या की जाँच करें जो स्थिर ऊर्जा बनाए रखें।';

  @override
  String get lineHeadTitle => 'मस्तिष्क रेखा';

  @override
  String get lineHeadSummary =>
      'बीच में एक क्षैतिज रेखा। सांस्कृतिक रूप से सोच की शैली से जुड़ी।';

  @override
  String get headAnatomyBody =>
      'बार-बार हथेली मोड़ने, विशेषकर पकड़ और उपकरण उपयोग से बनती है।';

  @override
  String get headHistoryBody =>
      'शास्त्रीय ग्रंथों में ध्यान और सोच शैली की चर्चा के लिए उपयोग की जाती है।';

  @override
  String get headPracticeBody =>
      'विचार करें कि आप सबसे अच्छे कैसे सीखते हैं और कहाँ स्पष्टता या संरचना चाहिए।';

  @override
  String get lineHeartTitle => 'हृदय रेखा';

  @override
  String get lineHeartSummary =>
      'उँगलियों के नीचे की ऊपरी रेखा। लोककथाओं में भावनाओं से जुड़ी।';

  @override
  String get heartAnatomyBody =>
      'उँगलियों के मोड़ और हथेली के तनाव से उँगलियों के आधार पर बनी सिलवट।';

  @override
  String get heartHistoryBody =>
      'कई परंपराओं में सहानुभूति और जुड़ाव के प्रतीक के रूप में दिखती है।';

  @override
  String get heartPracticeBody =>
      'हाल के रिश्तों में जुड़ाव और सीमाओं पर विचार करें।';

  @override
  String get lineFateTitle => 'भाग्य रेखा';

  @override
  String get lineFateSummary =>
      'हथेली के आधार से ऊपर उठती खड़ी रेखा। कहानियों में जीवन दिशा से जुड़ी।';

  @override
  String get fateAnatomyBody =>
      'सबकी हथेली पर स्पष्ट खड़ी सिलवट नहीं होती; भिन्नता सामान्य है।';

  @override
  String get fateHistoryBody =>
      'कुछ परंपराएँ इसे काम या उद्देश्य से जोड़ती हैं, अन्य इसे अनदेखा करती हैं।';

  @override
  String get fatePracticeBody =>
      'दीर्घकालिक लक्ष्यों और प्रगति मापने के तरीके पर विचार करें।';

  @override
  String get lineSunTitle => 'सूर्य रेखा';

  @override
  String get lineSunSummary =>
      'अनामिका के नीचे की रेखा, लोककथाओं में अभिव्यक्ति और रचनात्मकता से जुड़ी।';

  @override
  String get sunAnatomyBody =>
      'बार-बार उँगली हिलाने से यहाँ सूक्ष्म सिलवटें बन सकती हैं।';

  @override
  String get sunHistoryBody =>
      'पुराने ग्रंथों में प्रसिद्धि या कलात्मकता के चिह्न के रूप में वर्णित।';

  @override
  String get sunPracticeBody =>
      'ध्यान दें कि आप कहाँ सबसे अधिक अभिव्यक्तिशील महसूस करते हैं और क्या आत्मविश्वास बढ़ाता है।';

  @override
  String get lineHealthTitle => 'स्वास्थ्य रेखा';

  @override
  String get lineHealthSummary =>
      'कनिष्ठिका की ओर तिरछी रेखा। सावधानीपूर्वक व्याख्या की जाती है।';

  @override
  String get healthAnatomyBody =>
      'माँसपेशियों के तनाव और हथेली पर दबाव की आदत से बन सकती है।';

  @override
  String get healthHistoryBody =>
      'कुछ संस्कृतियाँ इसे स्वास्थ्य से जोड़ती हैं; आधुनिक दृष्टिकोण चिकित्सकीय दावों से बचता है।';

  @override
  String get healthPracticeBody =>
      'इसे तनाव, नींद और जलयोजन की जाँच का संकेत मानें।';

  @override
  String get lineMarriageTitle => 'विवाह रेखा';

  @override
  String get lineMarriageSummary =>
      'कनिष्ठिका के नीचे बाहरी किनारे पर छोटी रेखाएँ।';

  @override
  String get marriageAnatomyBody =>
      'हथेली के किनारे पर त्वचा की तह से बनी छोटी सिलवटें।';

  @override
  String get marriageHistoryBody =>
      'ऐतिहासिक रूप से साझेदारी के समय से जुड़ी, अब प्रतीकात्मक मानी जाती है।';

  @override
  String get marriagePracticeBody =>
      'विचार करें कि आप ज़रूरतों और प्रतिबद्धताओं को कैसे व्यक्त करते हैं।';

  @override
  String get lineTravelTitle => 'यात्रा रेखा';

  @override
  String get lineTravelSummary => 'हथेली के निचले बाहरी भाग पर छोटी रेखाएँ।';

  @override
  String get travelAnatomyBody =>
      'कलाई के घुमाव और हथेली के खिंचाव से बनी सिलवटें।';

  @override
  String get travelHistoryBody =>
      'लोककथाएँ इन्हें यात्रा और जीवन परिवर्तनों से जोड़ती हैं।';

  @override
  String get travelPracticeBody =>
      'विचार करें कि नए वातावरण आपकी ऊर्जा और दृष्टिकोण को कैसे प्रभावित करते हैं।';

  @override
  String get lineIntuitionTitle => 'अंतर्ज्ञान रेखा';

  @override
  String get lineIntuitionSummary =>
      'हथेली के बाहरी हिस्से पर घुमावदार रेखा, संवेदनशीलता से जुड़ी।';

  @override
  String get intuitionAnatomyBody =>
      'आमतौर पर हाथ रखने की आदत से बनी सूक्ष्म सिलवट।';

  @override
  String get intuitionHistoryBody =>
      'कुछ परंपराओं में अंतर्ज्ञान का वर्णन करने के लिए उपयोग की जाती है, अन्य में अनुपस्थित।';

  @override
  String get intuitionPracticeBody =>
      'ध्यान दें कि आप सूक्ष्म संकेतों को कैसे पकड़ते हैं और कब उन्हें सत्यापित करें।';

  @override
  String get handInsightTapHint =>
      'विवरण देखने के लिए किसी रेखा या चिप पर टैप करें।';

  @override
  String get insightHeroTitle => 'आपका व्यक्तिगत भाग्य';

  @override
  String get insightHeroDescription =>
      'AI आपकी प्रोफ़ाइल डेटा और हस्तरेखा चित्रों से भाग्य पढ़ता है।';

  @override
  String handInsightAnalysisError(Object error) {
    return 'हस्तरेखा विश्लेषण त्रुटि: $error';
  }

  @override
  String get overviewTitle => 'अवलोकन';

  @override
  String get scoreExcellent => 'उत्कृष्ट';

  @override
  String get scoreVeryGood => 'बहुत अच्छा';

  @override
  String get scoreGood => 'अच्छा';

  @override
  String get scoreFair => 'ठीक-ठाक';

  @override
  String get scoreNeedsAttention => 'ध्यान आवश्यक';

  @override
  String get viewOtherRecommendations => 'अन्य सुझाव देखें';

  @override
  String get tabExplore => 'भाग्य';

  @override
  String get tabMyReports => 'रिपोर्ट';

  @override
  String get exploreTitle => 'भाग्य मेनू';

  @override
  String get exploreAiAnalysis => 'AI भाग्य';

  @override
  String get exploreDailyInsights => 'दैनिक भाग्य';

  @override
  String get myReportsTitle => 'मेरा इतिहास';

  @override
  String get myReportsEmpty => 'अभी तक कोई सहेजा गया परिणाम नहीं';

  @override
  String get myReportsEmptyHint => 'आपके भाग्य परिणाम यहाँ सहेजे जाएँगे';

  @override
  String get myReportsViewAll => 'सभी देखें';

  @override
  String get myReportsRecent => 'हाल के परिणाम';

  @override
  String get myReportsDelete => 'हटाएँ';

  @override
  String get myReportsDeleteConfirm => 'यह परिणाम हटाएँ?';

  @override
  String get myReportsDeleteDone => 'परिणाम हटा दिया गया';

  @override
  String get myReportsClearAll => 'सभी हटाएँ';

  @override
  String get myReportsClearConfirm => 'सभी परिणाम हटाएँ?';

  @override
  String get myReportsSettings => 'सेटिंग्स';

  @override
  String get reportTypePalm => 'हस्तरेखा';

  @override
  String get reportTypeCouple => 'अनुकूलता';

  @override
  String get reportTypeSaju => 'जन्म कुंडली';

  @override
  String get reportTypeToday => 'आज का भाग्य';

  @override
  String get reportTypeMonthly => 'मासिक भाग्य';

  @override
  String get reportTypeBiorhythm => 'बायोरिदम';

  @override
  String get featureNew => 'NEW';

  @override
  String get exploreStartAnalysis => 'भाग्य देखें';

  @override
  String get onboardingTitle1 => 'AI भाग्य विश्लेषण';

  @override
  String get onboardingDesc1 =>
      'जन्म कुंडली से हस्तरेखा और बायोरिदम तक,\nAI आपकी किस्मत पढ़ता है';

  @override
  String get onboardingTitle2 => 'दैनिक व्यक्तिगत भाग्य';

  @override
  String get onboardingDesc2 =>
      'अपनी प्रोफ़ाइल सेट करें और\nरोज़ अपना व्यक्तिगत भाग्य पाएँ';

  @override
  String get onboardingTitle3 => 'अभी शुरू करें';

  @override
  String get onboardingDesc3 => 'मुफ़्त में अपना भाग्य जानें\nऔर परिणाम सहेजें';

  @override
  String get onboardingSetupProfile => 'प्रोफ़ाइल सेट करें';

  @override
  String get onboardingSkip => 'बाद में';

  @override
  String get onboardingNext => 'अगला';

  @override
  String get tarotReading => 'टैरो कार्ड';

  @override
  String get tarotDescription =>
      'AI आपके लिए टैरो कार्ड निकालकर उनकी व्याख्या करता है';

  @override
  String get tarotInstruction =>
      'स्प्रेड चुनें और वैकल्पिक रूप से प्रश्न दर्ज करें\nAI द्वारा टैरो रीडिंग के लिए';

  @override
  String get selectSpread => 'स्प्रेड चुनें';

  @override
  String get threeCardSpread => 'तीन कार्ड (भूत · वर्तमान · भविष्य)';

  @override
  String get fiveCardSpread =>
      'पाँच कार्ड (स्थिति · बाधा · सलाह · परिणाम · संभावना)';

  @override
  String get celticCrossSpread => 'सेल्टिक क्रॉस (10-कार्ड विस्तृत रीडिंग)';

  @override
  String get tarotQuestion => 'प्रश्न (वैकल्पिक)';

  @override
  String get tarotQuestionHint => 'अपने मन की बात लिखें';

  @override
  String get startTarotReading => 'कार्ड निकालें';

  @override
  String get generatingTarot => 'आपके टैरो कार्ड निकाले जा रहे हैं...';

  @override
  String get tarotAdRequired =>
      'टैरो रीडिंग के लिए\nकृपया एक छोटा वीडियो देखें';

  @override
  String get tarotDisclaimer =>
      'AI टैरो मनोरंजन और आत्म-चिंतन के लिए है,\nपेशेवर सलाह का विकल्प नहीं है';

  @override
  String shareTarotTitle(String name, String date) {
    return '$name की टैरो रीडिंग ($date)';
  }

  @override
  String get tabTarot => 'टैरो';

  @override
  String get tabMy => 'मेरा';

  @override
  String get quickAccess => 'त्वरित पहुँच';

  @override
  String get reportTypeFace => 'मुख विश्लेषण';

  @override
  String get faceReadingTitle => 'मुख विश्लेषण';

  @override
  String get faceReadingDesc =>
      'AI आपके चेहरे की फोटो से भाग्य का विश्लेषण करता है';

  @override
  String get analyzingFaceReading => 'मुख विश्लेषण हो रहा है...';

  @override
  String get faceAdRequired =>
      'मुख विश्लेषण के लिए विज्ञापन देखें।\nकृपया पुनः प्रयास करें।';

  @override
  String shareFaceReadingTitle(String name, String date) {
    return '$name का मुख विश्लेषण ($date)';
  }

  @override
  String get analyzeFaceReading => 'मुख विश्लेषण करें';

  @override
  String get lockedContent => 'यह सामग्री लॉक है';

  @override
  String get unlockFullReport => 'पूर्ण रिपोर्ट देखें';

  @override
  String get watchAdForSummary => 'सारांश के लिए विज्ञापन देखें';

  @override
  String get curiosityHook => 'पूर्ण विश्लेषण देखना चाहते हैं?';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get clearAllData => 'सभी डेटा मिटाएं';

  @override
  String get clearAllDataConfirm =>
      'सभी सहेजे गए डेटा को हटाएं? यह पूर्ववत नहीं किया जा सकता।';

  @override
  String get dataCleared => 'सभी डेटा मिटा दिया गया';

  @override
  String get creditBalance => 'क्रेडिट शेष';

  @override
  String creditCount(int count) {
    return '$count';
  }

  @override
  String get creditNeeded => 'क्रेडिट आवश्यक';

  @override
  String get creditNeededDesc => 'प्रत्येक विश्लेषण के लिए 1 क्रेडिट';

  @override
  String get creditPack5 => '5 क्रेडिट';

  @override
  String get creditPack15 => '15 क्रेडिट';

  @override
  String get creditPack30 => '30 क्रेडिट';

  @override
  String get creditWatchAd => 'विज्ञापन देखें, मुफ्त क्रेडिट पाएं';

  @override
  String creditUsed(int remaining) {
    return '1 क्रेडिट उपयोग ($remaining शेष)';
  }

  @override
  String get signInTitle => 'Fortella में आपका स्वागत है';

  @override
  String get signInSubtitle =>
      'साइन इन करें और सभी डिवाइस में क्रेडिट सिंक करें';

  @override
  String get signInWithApple => 'Apple से साइन इन करें';

  @override
  String get signInWithGoogle => 'Google से साइन इन करें';

  @override
  String get continueWithoutAccount => 'बिना खाते के जारी रखें';

  @override
  String get accountSettings => 'खाता';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirm =>
      'क्या आप साइन आउट करना चाहते हैं? आप अनाम खाते पर स्विच हो जाएंगे।';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountConfirm =>
      'क्या आप अपना खाता हटाना चाहते हैं? सभी क्लाउड डेटा स्थायी रूप से हटा दिया जाएगा।';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get privacyPolicyContent =>
      'गोपनीयता नीति\n\n1. एकत्रित जानकारी\nसोशल लॉगिन पहचानकर्ता (ID)\n\n2. उद्देश्य\nउपयोगकर्ता पहचान और क्रेडिट प्रबंधन\n\n3. रखरखाव अवधि\nखाता हटाने पर तुरंत नष्ट\n\n4. तृतीय पक्ष साझाकरण\nकोई नहीं\n\n5. संपर्क\ncontact@fortella.app';

  @override
  String get accountLinked => 'खाता सफलतापूर्वक जुड़ गया';

  @override
  String get linkAccount => 'खाता जोड़ें';

  @override
  String get streakTitle => 'दैनिक स्ट्रीक';

  @override
  String streakDays(int count) {
    return '$count दिन लगातार';
  }

  @override
  String get streakReward => 'लगातार 3 दिन चेक-इन करें और 1 मुफ्त क्रेडिट पाएं';

  @override
  String get streakCongrats => 'इनाम मिला!';

  @override
  String get streakRewardReceived => 'स्ट्रीक बोनस: 1 मुफ्त क्रेडिट मिला!';

  @override
  String get dailyCheckIn => 'आज का चेक-इन पूरा!';

  @override
  String get greetingMorning => 'शुभ प्रभात';

  @override
  String get greetingAfternoon => 'नमस्ते';

  @override
  String get greetingEvening => 'शुभ संध्या';

  @override
  String get dailyMotivation1 => 'आज का दिन शुभ हो';

  @override
  String get dailyMotivation2 => 'नई संभावनाएं आपका इंतजार कर रही हैं';

  @override
  String get dailyMotivation3 => 'आज अपनी अंतर्ज्ञान पर भरोसा करें';

  @override
  String get dailyMotivation4 => 'छोटे बदलाव बड़ी किस्मत लाते हैं';

  @override
  String get dailyMotivation5 => 'आज कोई खास रिश्ता आपसे मिल सकता है';

  @override
  String get dailyMotivation6 => 'अपने दिल की आवाज सुनें';

  @override
  String get dailyMotivation7 => 'सकारात्मक ऊर्जा से भरा दिन हो';

  @override
  String get emptyStateFirstFortune => 'पहला भाग्य देखें';

  @override
  String get sharePromptTitle => 'दोस्तों के साथ परिणाम साझा करें';

  @override
  String get shareAsImage => 'छवि के रूप में साझा करें';

  @override
  String get shareAsText => 'पाठ के रूप में साझा करें';

  @override
  String get onboardingAhaTitle => 'आपकी राशि का भाग्य';

  @override
  String get onboardingAhaDesc =>
      'जन्मतिथि चुनें और तुरंत मिनी भविष्यवाणी देखें';

  @override
  String get onboardingAhaMore =>
      'प्रोफ़ाइल पूरा करें और विस्तृत विश्लेषण पाएं ✨';

  @override
  String get zodiacAries => 'मेष';

  @override
  String get zodiacTaurus => 'वृषभ';

  @override
  String get zodiacGemini => 'मिथुन';

  @override
  String get zodiacCancer => 'कर्क';

  @override
  String get zodiacLeo => 'सिंह';

  @override
  String get zodiacVirgo => 'कन्या';

  @override
  String get zodiacLibra => 'तुला';

  @override
  String get zodiacScorpio => 'वृश्चिक';

  @override
  String get zodiacSagittarius => 'धनु';

  @override
  String get zodiacCapricorn => 'मकर';

  @override
  String get zodiacAquarius => 'कुंभ';

  @override
  String get zodiacPisces => 'मीन';

  @override
  String get zodiacFortuneAries =>
      'जुनून और साहस से भरपूर! नई शुरुआत के लिए मजबूत ऊर्जा आपके साथ है।';

  @override
  String get zodiacFortuneTaurus =>
      'स्थिरता और समृद्धि की तलाश! लगातार प्रयास बड़ा फल देंगे।';

  @override
  String get zodiacFortuneGemini =>
      'बुद्धि और संवाद कौशल में निपुण! विविध संबंध आपके लिए सौभाग्य लाते हैं।';

  @override
  String get zodiacFortuneCancer =>
      'गर्म दिल और तेज अंतर्ज्ञान! करीबी लोग आपके भाग्य की कुंजी हैं।';

  @override
  String get zodiacFortuneLeo =>
      'करिश्मा और आत्मविश्वास से भरपूर! नेतृत्व के अवसर आपका इंतजार कर रहे हैं।';

  @override
  String get zodiacFortuneVirgo =>
      'सूक्ष्म और विश्लेषणात्मक! उत्कृष्टता की खोज विशेष अवसर लाती है।';

  @override
  String get zodiacFortuneLibra =>
      'सामंजस्य और सुंदरता के प्रेमी! संतुलित चुनाव सौभाग्य लाते हैं।';

  @override
  String get zodiacFortuneScorpio =>
      'गहन अंतर्दृष्टि और एकाग्रता! अंतर्ज्ञान पर भरोसा करें, बड़ा मोड़ आने वाला है।';

  @override
  String get zodiacFortuneSagittarius =>
      'स्वतंत्रता और रोमांच के प्रेमी! नए अनुभव जीवन को समृद्ध बनाएंगे।';

  @override
  String get zodiacFortuneCapricorn =>
      'जिम्मेदारी और धैर्य का प्रतीक! शांत प्रयासों को जल्द बड़ा पुरस्कार मिलेगा।';

  @override
  String get zodiacFortuneAquarius =>
      'मौलिक और प्रगतिशील! आपका अनोखा दृष्टिकोण विशेष अवसर बनाता है।';

  @override
  String get zodiacFortunePisces =>
      'भावना और कल्पना से भरपूर! कलात्मक समझ सौभाग्य के द्वार खोलती है।';

  @override
  String get czRat => 'चूहा';

  @override
  String get czOx => 'बैल';

  @override
  String get czTiger => 'बाघ';

  @override
  String get czRabbit => 'खरगोश';

  @override
  String get czDragon => 'ड्रैगन';

  @override
  String get czSnake => 'सांप';

  @override
  String get czHorse => 'घोड़ा';

  @override
  String get czGoat => 'बकरी';

  @override
  String get czMonkey => 'बंदर';

  @override
  String get czRooster => 'मुर्गा';

  @override
  String get czDog => 'कुत्ता';

  @override
  String get czPig => 'सूअर';

  @override
  String get diaryTitle => 'मेरी भाग्य डायरी';

  @override
  String get diaryHint => 'इस भविष्यवाणी के बारे में अपने विचार लिखें...';

  @override
  String get diarySave => 'सेव करें';

  @override
  String get diarySaved => 'डायरी सेव हो गई';

  @override
  String get diaryEmpty => 'अपने विचार दर्ज करने के लिए टैप करें';

  @override
  String get palmEduTitle => 'हस्तरेखा गाइड';

  @override
  String get palmEduBannerTitle => 'हस्तरेखाएँ सीखें';

  @override
  String get palmEduBannerDesc => 'प्रत्येक हस्तरेखा का अर्थ और व्याख्या जानें';

  @override
  String get palmEduIntroTitle => 'हस्तरेखा विज्ञान की मूल बातें';

  @override
  String get palmEduIntroDesc =>
      'हस्तरेखा विज्ञान हजारों वर्षों का इतिहास रखने वाला आत्म-खोज का साधन है। हथेली की रेखाओं और आकार के माध्यम से व्यक्तित्व, प्रतिभा और जीवन की दिशा पढ़ी जा सकती है।';

  @override
  String get palmEduMajorLines => 'मुख्य 4 रेखाएँ';

  @override
  String get palmEduLifeLine => 'जीवन रेखा';

  @override
  String get palmEduLifeLineDesc =>
      'अंगूठे और तर्जनी के बीच से कलाई की ओर चलती है। जीवन शक्ति, स्वास्थ्य और ऊर्जा का प्रतिनिधित्व करती है।';

  @override
  String get palmEduLifeLineTips =>
      'जीवन रेखा की लंबाई का आयु से सीधा संबंध नहीं है। रेखा की गहराई और स्पष्टता अधिक महत्वपूर्ण है — गहरी और स्पष्ट रेखा मजबूत जीवन शक्ति दर्शाती है।';

  @override
  String get palmEduHeadLine => 'मस्तिष्क रेखा';

  @override
  String get palmEduHeadLineDesc =>
      'अंगूठे और तर्जनी के बीच से शुरू होकर हथेली को पार करती है। सोचने का तरीका, बौद्धिक क्षमता और सीखने की शैली दिखाती है।';

  @override
  String get palmEduHeadLineTips =>
      'सीधी रेखा तार्किक/विश्लेषणात्मक सोच, घुमावदार रेखा रचनात्मक/सहज सोच दर्शाती है। लंबी रेखा गहन चिंतन का संकेत है।';

  @override
  String get palmEduHeartLine => 'हृदय रेखा';

  @override
  String get palmEduHeartLineDesc =>
      'छोटी उंगली के नीचे से तर्जनी की ओर फैलती है। भावनात्मक अभिव्यक्ति, प्रेम और संबंध शैली दर्शाती है।';

  @override
  String get palmEduHeartLineTips =>
      'तर्जनी तक पहुँचने वाली रेखा आदर्श प्रेम की खोज दर्शाती है; मध्यमा पर समाप्त होना व्यावहारिक दृष्टिकोण दर्शाता है। गहरी वक्र का अर्थ है समृद्ध भावनाएँ।';

  @override
  String get palmEduFateLine => 'भाग्य रेखा';

  @override
  String get palmEduFateLineDesc =>
      'कलाई से मध्यमा की ओर सीधी ऊपर चलती है। करियर की दिशा, जीवन का उद्देश्य और सामाजिक उपलब्धि दिखाती है।';

  @override
  String get palmEduFateLineTips =>
      'भाग्य रेखा न होने पर चिंता न करें — यह स्वतंत्र जीवन जीने वालों में आम है। कई शाखाएँ बहुमुखी प्रतिभा दर्शाती हैं।';

  @override
  String get palmEduMinorLines => 'सहायक रेखाएँ';

  @override
  String get palmEduSunLine => 'सूर्य रेखा (सफलता रेखा)';

  @override
  String get palmEduSunLineDesc =>
      'अनामिका के नीचे की ऊर्ध्वाधर रेखा, प्रसिद्धि, सफलता और कलात्मक प्रतिभा से जुड़ी है।';

  @override
  String get palmEduSunLineTips =>
      'स्पष्ट सूर्य रेखा सार्वजनिक मान्यता का संकेत है। यह बाद में भी प्रकट हो सकती है इसलिए निरंतर प्रयास महत्वपूर्ण है।';

  @override
  String get palmEduHealthLine => 'स्वास्थ्य रेखा';

  @override
  String get palmEduHealthLineDesc =>
      'छोटी उंगली के नीचे से कलाई की ओर चलती है, समग्र स्वास्थ्य स्थिति दर्शाती है।';

  @override
  String get palmEduHealthLineTips =>
      'स्वास्थ्य रेखा का न होना वास्तव में अच्छा संकेत है। स्पष्ट रेखा का अर्थ हो सकता है कि स्वास्थ्य पर अधिक ध्यान देने की आवश्यकता है।';

  @override
  String get palmEduMarriageLine => 'विवाह रेखा';

  @override
  String get palmEduMarriageLineDesc =>
      'छोटी उंगली के नीचे, हृदय रेखा के ऊपर छोटी क्षैतिज रेखाएँ। महत्वपूर्ण संबंध और विवाह का समय दर्शाती हैं।';

  @override
  String get palmEduMarriageLineTips =>
      'रेखाओं की संख्या विवाह की संख्या नहीं — बल्कि गहरे संबंधों की संख्या है। सबसे लंबी और स्पष्ट रेखा सबसे महत्वपूर्ण संबंध है।';

  @override
  String get palmEduHandShape => 'हाथ का आकार विश्लेषण';

  @override
  String get palmEduHandShapeTitle => 'हथेली और उंगलियों का आकार';

  @override
  String get palmEduHandShapeDesc =>
      'हथेली का आकार, उंगलियों की लंबाई का अनुपात और जोड़ों का आकार भी व्यक्तित्व और प्रतिभा को समझने के महत्वपूर्ण कारक हैं।';

  @override
  String get palmEduHandShapeTips =>
      'चौड़ी हथेली छोटी उंगलियाँ व्यावहारिक स्वभाव; संकरी हथेली लंबी उंगलियाँ विश्लेषणात्मक/शैक्षणिक प्रवृत्ति दर्शाती हैं। उभरे हुए जोड़ व्यवस्थित सोच पसंद करते हैं।';

  @override
  String get palmEduTipTitle => 'अधिक सटीक विश्लेषण के लिए';

  @override
  String get palmEduTipDesc =>
      'दोनों हाथों का एक साथ विश्लेषण बेहतर परिणाम देता है। बायाँ हाथ जन्मजात गुण दिखाता है, दायाँ हाथ वर्तमान प्रयासों का परिणाम। अच्छी रोशनी में हथेली हल्के से खोलकर फोटो लें।';

  @override
  String get seasonNewYear => 'नव वर्ष भाग्य';

  @override
  String get seasonNewYearDesc => 'नए साल की शुरुआत अपना भाग्य जानकर करें';

  @override
  String get seasonSpring => 'वसंत की नई शुरुआत';

  @override
  String get seasonSpringDesc => 'नई शुरुआत के लिए आज का भाग्य देखें';

  @override
  String get seasonSummer => 'ग्रीष्म हस्तरेखा विश्लेषण';

  @override
  String get seasonSummerDesc =>
      'ऊर्जावान गर्मी में हस्तरेखा से अपनी ऊर्जा पढ़ें';

  @override
  String get seasonAutumn => 'शरद मुखाकृति विश्लेषण';

  @override
  String get seasonAutumnDesc => 'फसल के मौसम में, अपने चेहरे की कहानी खोजें';

  @override
  String get seasonYearEnd => 'अगले साल का पूर्वावलोकन';

  @override
  String get seasonYearEndDesc =>
      'साल के अंत में, अगले साल का भाग्य पहले से देखें';

  @override
  String get seasonTagSpring => 'वसंत चयन';

  @override
  String get seasonTagSummer => 'ग्रीष्म चयन';

  @override
  String get seasonTagAutumn => 'शरद चयन';

  @override
  String get seasonTagWinter => 'शीत चयन';

  @override
  String get seasonTagEvent => 'मौसमी कार्यक्रम';

  @override
  String get referralTitle => 'मित्रों को आमंत्रित करें';

  @override
  String get referralDesc =>
      'मित्र को आमंत्रित करें और दोनों को 2 मुफ्त क्रेडिट मिलें!';

  @override
  String get referralMyCode => 'मेरा कोड';

  @override
  String get referralEnterCode => 'क्या आपके पास मित्र का रेफरल कोड है?';

  @override
  String get referralApply => 'लागू करें';

  @override
  String referralShareText(String code) {
    return 'Fortella पर मुफ्त AI भाग्य पढ़ें! रेफरल कोड: $code\nhttps://fortella.app';
  }

  @override
  String referralCount(int count) {
    return '$count मित्रों ने आमंत्रण स्वीकार किया';
  }

  @override
  String referralSuccess(int credits) {
    return 'रेफरल कोड लागू! आपको $credits क्रेडिट मिले';
  }

  @override
  String get referralInvalidCode => 'अमान्य रेफरल कोड';

  @override
  String get referralOwnCode => 'अपना रेफरल कोड उपयोग नहीं कर सकते';

  @override
  String get referralAlreadyUsed => 'आपने पहले ही रेफरल कोड उपयोग किया है';

  @override
  String get referralAlreadyApplied => 'रेफरल कोड लागू';

  @override
  String get referralError => 'रेफरल कोड प्रोसेसिंग में त्रुटि';
}
