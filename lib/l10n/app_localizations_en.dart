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
  String get palmInstruction => 'Take photos of both your left and right hands';

  @override
  String get faceInstruction => 'Take or select a photo of your face';

  @override
  String get aiAnalysisDescription =>
      'AI analyzes your photos to provide personalized fortune readings';

  @override
  String get palmAnalysisDescription =>
      'AI comprehensively analyzes both hands for more accurate fortune readings';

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
  String get retakePhoto => 'Retake Photo';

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
}
