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
  String get palmInstruction => '왼손, 오른손 또는 양손 사진을 촬영해주세요';

  @override
  String get faceInstruction => '얼굴 사진을 촬영하거나 선택해주세요';

  @override
  String get aiAnalysisDescription => 'AI가 사진을 분석하여\n당신만의 특별한 운세를 알려드립니다';

  @override
  String get palmAnalysisDescription =>
      '한 손만 촬영해도 분석 가능하며\n양손을 모두 촬영하면 더 정확한 운세를 알 수 있습니다';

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

  @override
  String get coupleCompatibility => '커플 궁합';

  @override
  String get coupleCompatibilityDescription => '두 사람의 사진으로 궁합을 확인해보세요';

  @override
  String get coupleCompatibilityAnalysis => '커플 궁합 분석';

  @override
  String get faceCompatibilityDescription =>
      '두 사람의 얼굴 사진을 업로드하면\nAI가 궁합을 분석해드립니다';

  @override
  String get palmCompatibilityDescription =>
      '두 사람의 손금 사진을 업로드하면\nAI가 손금으로 궁합을 분석해드립니다';

  @override
  String get analysisMethodSelection => '분석 방법 선택';

  @override
  String get faceCompatibility => '관상 궁합';

  @override
  String get faceAnalysis => '얼굴로 분석';

  @override
  String get palmCompatibility => '손금 궁합';

  @override
  String get palmAnalysis => '손금으로 분석';

  @override
  String get firstPerson => '첫 번째 사람';

  @override
  String get secondPerson => '두 번째 사람';

  @override
  String get camera => '카메라';

  @override
  String get gallery => '갤러리';

  @override
  String get analyzeCompatibility => '궁합 분석하기';

  @override
  String get analyzePalmCompatibility => '손금 궁합 분석하기';

  @override
  String get analyzingCompatibility => '궁합을 분석하고 있습니다...';

  @override
  String get analyzingPalmCompatibility => '손금 궁합을 분석하고 있습니다...';

  @override
  String get compatibilityAnalysisResult => '궁합 분석 결과';

  @override
  String get palmCompatibilityAnalysisResult => '손금 궁합 분석 결과';

  @override
  String compatibilityAnalysisError(String error) {
    return '궁합 분석 오류: $error';
  }

  @override
  String get reportContent => '콘텐츠 신고';

  @override
  String get reportTitle => '부적절한 콘텐츠 신고';

  @override
  String get reportDescription => '부적절하거나 불쾌한 콘텐츠를 발견하셨다면 신고해 주세요.';

  @override
  String get reportReasonHint => '신고 사유를 자세히 설명해 주세요...';

  @override
  String get cancel => '취소';

  @override
  String get submit => '전송';

  @override
  String get reportSubmitted => '신고가 성공적으로 접수되었습니다';

  @override
  String reportError(String error) {
    return '신고 전송 실패: $error';
  }

  @override
  String get adWatchedAutoAnalysis => '광고 시청 완료 - 자동으로 분석을 시작합니다.';

  @override
  String get adSkippedPalmMessage =>
      '광고를 시청해야 손금 분석을 할 수 있습니다. 분석하려면 버튼을 다시 눌러주세요.';

  @override
  String get adSkippedFaceMessage =>
      '광고를 시청해야 관상 분석을 할 수 있습니다. 분석하려면 버튼을 다시 눌러주세요.';

  @override
  String get adLoadingPalmMessage => '광고를 불러오는 중입니다. 손금 분석을 위해 잠시 후 다시 시도해주세요.';

  @override
  String get adLoadingFaceMessage => '광고를 불러오는 중입니다. 관상 분석을 위해 잠시 후 다시 시도해주세요.';

  @override
  String get adNotWatchedMessage =>
      '광고를 시청하지 않았습니다. 분석 버튼을 다시 누르거나 광고를 시청해주세요.';

  @override
  String get adLoadingWaitMessage => '광고를 불러오는 중입니다. 잠시 후 다시 시도해주세요.';

  @override
  String copyFailed(String error) {
    return '복사 실패: $error';
  }

  @override
  String shareFailed(String error) {
    return '공유 실패: $error';
  }

  @override
  String get reportProcessing => '신고를 처리하고 있습니다...';

  @override
  String get unknownError => '알 수 없는 오류가 발생했습니다.';

  @override
  String get profileSettings => '프로필 설정';

  @override
  String get name => '이름';

  @override
  String get nameHint => '이름을 입력하세요';

  @override
  String get birthDate => '생년월일';

  @override
  String get birthDateHint => '생년월일을 선택하세요';

  @override
  String get birthTime => '출생 시간';

  @override
  String get birthTimeHint => '출생 시간을 선택하세요';

  @override
  String get gender => '성별';

  @override
  String get male => '남자';

  @override
  String get female => '여자';

  @override
  String get profileInfo => '프로필 정보';

  @override
  String get saveProfile => '프로필 저장';

  @override
  String get profileSaved => '프로필이 저장되었습니다.';

  @override
  String get notification => '알림';

  @override
  String get enterName => '이름을 입력해 주세요.';

  @override
  String get selectBirthDate => '생년월일을 선택해 주세요.';

  @override
  String get selectBirthTime => '출생 시간을 선택해 주세요.';

  @override
  String get selectGender => '성별을 선택해 주세요.';

  @override
  String get age => '나이';

  @override
  String ageYears(Object age) {
    return '$age세';
  }

  @override
  String get birthTimeLabel => '출생시간';

  @override
  String get fortuneInfo => '운세 정보';

  @override
  String get zodiacSign => '별자리';

  @override
  String get chineseZodiac => '띠';

  @override
  String get fourPillars => '사주 팔자';

  @override
  String get palmImages => '손금 이미지';

  @override
  String get addImage => '추가';

  @override
  String get changeImage => '변경';

  @override
  String get deleteImage => '삭제';

  @override
  String get selectImageSource => '이미지 선택';

  @override
  String get leftHandImageSaved => '왼손 이미지가 저장되었습니다.';

  @override
  String get rightHandImageSaved => '오른손 이미지가 저장되었습니다.';

  @override
  String get imageSaveFailed => '이미지 저장에 실패했습니다.';

  @override
  String imageSelectionFailed(Object error) {
    return '이미지 선택 중 오류가 발생했습니다: $error';
  }

  @override
  String get deleteImageTitle => '이미지 삭제';

  @override
  String get deleteLeftHandConfirm => '왼손 이미지를 삭제하시겠습니까?';

  @override
  String get deleteRightHandConfirm => '오른손 이미지를 삭제하시겠습니까?';

  @override
  String get leftHandImageDeleted => '왼손 이미지가 삭제되었습니다.';

  @override
  String get rightHandImageDeleted => '오른손 이미지가 삭제되었습니다.';

  @override
  String get selectImageMethod => '이미지 선택 방법';

  @override
  String get useProfileImage => '프로필 이미지 사용';

  @override
  String noProfileImage(Object hand) {
    return '프로필에 저장된 $hand 이미지가 없습니다.';
  }

  @override
  String get sajuFortune => '사주 운세';

  @override
  String get sajuFortuneDescription => '생년월일과 시간으로 사주를 분석합니다';

  @override
  String get biorhythm => '바이오리듬';

  @override
  String get todayFortune => '오늘의 운세';

  @override
  String get monthlyFortune => '이달의 운세';

  @override
  String get biorhythmDescription => '신체, 감정, 지적 리듬 분석';

  @override
  String get todayFortuneDescription => '오늘 하루의 운세';

  @override
  String get monthlyFortuneDescription => '이번 달의 전체 운세';

  @override
  String get adRequired => '광고 시청 필요';

  @override
  String adRequiredMessage(Object feature) {
    return '광고를 끝까지 시청하지 않았습니다.\n$feature을(를) 확인하려면 광고를 시청해야 합니다.';
  }

  @override
  String get biorhythmAdRequired => '바이오리듬을 확인하려면 광고를 시청해야 합니다.';

  @override
  String get todayFortuneAdRequired => '오늘의 운세를 확인하려면 광고를 시청해야 합니다.';

  @override
  String get monthlyFortuneAdRequired => '이달의 운세를 확인하려면 광고를 시청해야 합니다.';

  @override
  String get analyzing => '분석 중...';

  @override
  String get calculatingBiorhythm => '바이오리듬을 계산하고 있습니다...';

  @override
  String get generatingTodayFortune =>
      'AI가 당신의 손금과 사주를 분석하여\n오늘의 운세를 생성하고 있습니다...';

  @override
  String get generatingMonthlyFortune =>
      'AI가 당신의 손금과 사주를 분석하여\n이달의 전체 운세를 생성하고 있습니다...';

  @override
  String get analyzeBiorhythm => '바이오리듬 분석하기';

  @override
  String get generateTodayFortune => '오늘의 운세 생성하기';

  @override
  String get generateMonthlyFortune => '이달의 운세 생성하기';

  @override
  String get biorhythmAnalysisDescription =>
      '생년월일을 바탕으로\n신체, 감정, 지적 리듬을 분석해드립니다.';

  @override
  String get todayFortuneAnalysisDescription =>
      '손금과 사주 정보를 바탕으로\nAI가 오늘의 운세를 분석해드립니다.';

  @override
  String get monthlyFortuneAnalysisDescription =>
      '손금과 사주 정보를 바탕으로\nAI가 한 달간의 운세를 분석해드립니다.';

  @override
  String get profileRequired => '프로필 설정이 필요합니다';

  @override
  String get palmImageRequired => '손금 이미지가 필요합니다';

  @override
  String profileRequiredMessage(Object feature) {
    return '$feature을(를) 보려면\n프로필을 완성해주세요.';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return '$feature을(를) 보려면\n손금 사진을 등록해주세요.';
  }

  @override
  String get goToProfileSettings => '프로필 설정하러 가기';

  @override
  String get dateSelection => '날짜 선택';

  @override
  String get monthSelection => '월 선택';

  @override
  String get yesterday => '어제';

  @override
  String get today => '오늘';

  @override
  String get tomorrow => '내일';

  @override
  String get lastMonth => '지난달';

  @override
  String get thisMonth => '이번달';

  @override
  String get nextMonth => '다음달';

  @override
  String get biorhythmChart => '바이오리듬 차트';

  @override
  String get biorhythmDetails => '바이오리듬 상세';

  @override
  String get todaysAdvice => '오늘의 조언';

  @override
  String get physicalRhythm => '신체 리듬';

  @override
  String get emotionalRhythm => '감정 리듬';

  @override
  String get intellectualRhythm => '지적 리듬';

  @override
  String get physical => '신체';

  @override
  String get emotional => '감정';

  @override
  String get intellectual => '지적';

  @override
  String get physicalDescription => '체력, 건강, 운동능력';

  @override
  String get emotionalDescription => '기분, 감정, 창의력';

  @override
  String get intellectualDescription => '사고력, 집중력, 학습능력';

  @override
  String get high => '높음';

  @override
  String get medium => '보통';

  @override
  String get low => '낮음';

  @override
  String get fortuneResult => '운세 결과';

  @override
  String get fortuneDisclaimer =>
      '* 이 운세는 손금 분석과 사주 정보를 바탕으로 AI가 생성한 것으로, 참고용으로만 활용해주세요.';

  @override
  String get share => '공유';

  @override
  String get refresh => '새로고침';

  @override
  String get viewFortune => '운세 보기';

  @override
  String get chineseName => '한자 이름';

  @override
  String get chineseNameOptional => '한자 이름 (선택)';

  @override
  String get chineseNameHint => '예: 金英熙';

  @override
  String get chineseNameHelper => '한자 이름을 입력하면 오행 분석이 포함됩니다';

  @override
  String get nameLabel => '이름';

  @override
  String get ageLabel => '나이';

  @override
  String get genderLabel => '성별';

  @override
  String get zodiacSignLabel => '별자리';

  @override
  String get chineseZodiacLabel => '띠';

  @override
  String get dailyFortune => '데일리 운세';

  @override
  String get analysisInterrupted => '분석 중단';

  @override
  String get analysisInterruptedMessage =>
      '현재 손금을 분석하고 있습니다.\n분석을 중단하고 나가시겠습니까?';

  @override
  String get continueAnalysis => '계속 분석';

  @override
  String get stopAndExit => '중단하고 나가기';

  @override
  String estimatedTime(String seconds) {
    return '예상 시간: 약 $seconds초';
  }

  @override
  String get almostDone => '곧 완료됩니다...';

  @override
  String get couplePalmCompatibilityAnalysis => '커플 손금 궁합 분석';

  @override
  String get adSkippedCompatibilityMessage =>
      '광고를 시청해야 궁합 분석을 할 수 있습니다. 분석하려면 버튼을 다시 눌러주세요.';

  @override
  String get adLoadingCompatibilityMessage =>
      '광고를 불러오는 중입니다. 궁합 분석을 위해 잠시 후 다시 시도해주세요.';

  @override
  String get biorhythmAllHigh =>
      '모든 리듬이 최고조에 달했습니다! 중요한 결정을 내리거나 새로운 도전을 시작하기에 완벽한 시기입니다.';

  @override
  String get biorhythmAllLow =>
      '모든 리듬이 저조한 상태입니다. 오늘은 휴식을 취하고 에너지를 충전하는데 집중하세요.';

  @override
  String get biorhythmPhysicalHigh =>
      '신체 리듬이 활발합니다. 운동이나 활동적인 일을 하기에 좋은 시기입니다.';

  @override
  String get biorhythmEmotionalHigh => '감정 리듬이 좋습니다. 창작 활동이나 사람들과의 소통에 집중해보세요.';

  @override
  String get biorhythmIntellectualHigh =>
      '지적 리듬이 뛰어납니다. 학습이나 복잡한 문제 해결에 몰두하기 좋은 날입니다.';

  @override
  String get biorhythmStable => '오늘은 평온한 상태입니다. 일상적인 활동을 유지하며 균형을 잡아보세요.';

  @override
  String profileInfoTitle(String name) {
    return '$name님의 정보';
  }

  @override
  String get sajuAnalysisTitle => '사주팔자 운세 분석';

  @override
  String get sajuAnalysisDescription =>
      'AI가 생년월일, 출생시간을 기반으로\n사주팔자와 운세를 상세히 분석해드립니다.\n한자 이름을 입력하시면 오행 분석도 포함됩니다.';

  @override
  String get sajuProfileRequiredMessage =>
      '사주 운세를 보려면 프로필에서\n이름, 생년월일, 출생시간, 성별을\n먼저 입력해주세요.';

  @override
  String get viewSajuFortune => '사주 운세 보기';

  @override
  String get analyzingSaju => '사주를 분석하는 중...';

  @override
  String get sajuResultTitle => '사주 운세 분석 결과';

  @override
  String get adSkippedSajuMessage =>
      '광고를 시청하지 않았습니다. 사주 분석을 보려면 광고를 끝까지 시청해주세요.';

  @override
  String fortuneGenerationError(String error) {
    return '운세 생성 중 오류가 발생했습니다: $error';
  }

  @override
  String get shareSajuTitle => '내 사주 운세';

  @override
  String get shareAppFooter => '- Fortella AI 운세 앱에서 생성됨';

  @override
  String shareTodayFortuneTitle(String name, String date) {
    return '$name님의 오늘의 운세 ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(String name, String month) {
    return '$name님의 $month 운세';
  }

  @override
  String get myProfile => '내 프로필';

  @override
  String get profileRequiredTitle => '프로필 정보가 필요합니다';
}
