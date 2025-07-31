// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Fortella';

  @override
  String get palmReading => '손금 보기';

  @override
  String get faceReading => '관상 보기';

  @override
  String get palmInstruction => '왼손과 오른손 사진을 모두 촬영해주세요';

  @override
  String get faceInstruction => '얼굴 사진을 촬영하거나 선택해주세요';

  @override
  String get aiAnalysisDescription => 'AI가 사진을 분석하여\n당신만의 특별한 운세를 알려드립니다';

  @override
  String get palmAnalysisDescription => 'AI가 양손을 종합적으로 분석하여\n더 정확한 운세를 알려드립니다';

  @override
  String get leftHand => '왼손';

  @override
  String get rightHand => '오른손';

  @override
  String get leftHandDescription => '선천적 운세';

  @override
  String get rightHandDescription => '후천적 운세';

  @override
  String get leftHandDetail => '타고난 성격과 능력';

  @override
  String get rightHandDetail => '현재 상황과 노력의 결과';

  @override
  String get takePhoto => '사진 촬영';

  @override
  String get retakePhoto => '다시 촬영';

  @override
  String get takeFromCamera => '카메라로 촬영';

  @override
  String get selectFromGallery => '갤러리에서 선택';

  @override
  String get selectAgain => '다시 선택';

  @override
  String get analyzeFortune => '운세 분석';

  @override
  String get comprehensivePalmAnalysis => '종합 손금 분석';

  @override
  String get leftHandAnalysis => '왼손 손금 분석';

  @override
  String get rightHandAnalysis => '오른손 손금 분석';

  @override
  String get analyzingPhoto => 'AI가 사진을 분석하고 있습니다...';

  @override
  String get error => '오류';

  @override
  String get ok => '확인';

  @override
  String imageSelectionError(String error) {
    return '이미지 선택 오류: $error';
  }

  @override
  String fortuneAnalysisError(String error) {
    return '운세 분석 오류: $error';
  }

  @override
  String get comprehensivePalmResult => '종합 손금 분석 결과';

  @override
  String get leftHandResult => '왼손 손금 분석 결과';

  @override
  String get rightHandResult => '오른손 손금 분석 결과';

  @override
  String get faceReadingResult => '관상 보기 결과';

  @override
  String get aiFortuneDescription => 'AI가 당신의 운세를 봐드립니다';

  @override
  String get fortuneCheckDescription => '손금이나 관상을 통해\n당신만의 특별한 운세를 확인해보세요';

  @override
  String get leftHandLabel => '왼손 (선천적 운세)';

  @override
  String get rightHandLabel => '오른손 (후천적 운세)';

  @override
  String get analyzeComprehensivePalm => '종합 손금 분석';

  @override
  String get analyzeLeftHand => '왼손 손금 분석';

  @override
  String get analyzeRightHand => '오른손 손금 분석';

  @override
  String get analysisInProgress => 'AI가 사진을 분석하고 있습니다...';

  @override
  String get copyResult => '결과 복사';

  @override
  String get shareResult => '결과 공유';

  @override
  String get copiedToClipboard => '클립보드에 복사되었습니다';

  @override
  String get shareTitle => 'Fortella - AI 운세 분석 결과';
}
