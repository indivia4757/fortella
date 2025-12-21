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
  String get analyzing => '분석 중';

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

  @override
  String get destinyMatch => '운명의 상대';

  @override
  String get findDestinyMatch => '운명의 상대 찾기';

  @override
  String get chatList => '채팅 목록';

  @override
  String get searchingDestiny => '운명의 상대를 찾고 있습니다...';

  @override
  String get noMatchesFound => '추천할 상대를 찾지 못했습니다';

  @override
  String get tryAgainLater => '나중에 다시 시도해주세요';

  @override
  String get completeProfileFirst => '프로필을 먼저 완성해주세요';

  @override
  String get profileRequiredInfoMatching => '이름, 생년월일, 출생시간, 성별 정보가\n필요합니다.';

  @override
  String get goBack => '돌아가기';

  @override
  String get compatibilityAnalysis => '궁합 분석';

  @override
  String get matchRequest => '매칭 요청';

  @override
  String matchRequestSent(Object name) {
    return '$name님께 매칭 요청을 보냈습니다!';
  }

  @override
  String get matchRequestFailed => '매칭 요청에 실패했습니다. 다시 시도해주세요.';

  @override
  String get errorOccurred => '오류가 발생했습니다';

  @override
  String get retry => '다시 시도';

  @override
  String get zodiacCompatibility => '별자리';

  @override
  String get chineseZodiacCompatibility => '띠';

  @override
  String get sajuCompatibility => '사주';

  @override
  String get ageCompatibility => '나이';

  @override
  String compatibilityAnalysisFor(Object name) {
    return '$name님과의 궁합 분석';
  }

  @override
  String get sajuBasedCompatibility => '사주 기반 상세 궁합 정보';

  @override
  String get totalAdvice => '종합 조언';

  @override
  String get perfectMatch => '천생연분';

  @override
  String get goodMatch => '좋은 궁합';

  @override
  String get averageMatch => '보통';

  @override
  String get needsEffort => '노력 필요';

  @override
  String get notCompatible => '상극';

  @override
  String bornInYear(Object year) {
    return '$year년생';
  }

  @override
  String points(Object score) {
    return '$score점';
  }

  @override
  String scoreOutOf(Object max, Object score) {
    return '$score/$max점';
  }

  @override
  String get me => '나';

  @override
  String get partner => '상대';

  @override
  String get cannotAnalyze => '분석 불가';

  @override
  String get sajuFourPillars => '사주 (四柱) 궁합';

  @override
  String get dayPillar => '일주 (日柱)';

  @override
  String get yearPillar => '년주 (年柱)';

  @override
  String get monthPillar => '월주 (月柱)';

  @override
  String get hourPillar => '시주 (時柱)';

  @override
  String get spouseDestiny => '배우자 운, 본질';

  @override
  String get ancestorDestiny => '조상 운';

  @override
  String get parentDestiny => '부모 운';

  @override
  String get childDestiny => '자녀 운';

  @override
  String get zodiacCompatibilityTitle => '별자리 궁합';

  @override
  String get chineseZodiacCompatibilityTitle => '띠 궁합';

  @override
  String get ageCompatibilityTitle => '나이 궁합';

  @override
  String get heavenlyStem => '천간';

  @override
  String get earthlyBranch => '지지';

  @override
  String get analyzingSajuInfo => '사주 정보를 분석 중입니다.';

  @override
  String get loadingDetailInfo => '상세 정보를 불러오는 중입니다.';

  @override
  String get gradeDescriptionPerfect => '운명적인 만남! 서로를 완벽하게 보완하는 관계입니다.';

  @override
  String get gradeDescriptionGood => '좋은 궁합입니다. 서로 잘 맞는 부분이 많습니다.';

  @override
  String get gradeDescriptionAverage => '무난한 궁합입니다. 노력하면 좋은 관계를 만들 수 있습니다.';

  @override
  String get gradeDescriptionChallenge => '도전적인 조합입니다. 서로 이해하려는 노력이 필요합니다.';

  @override
  String get gradeDescriptionDifficult => '상극 관계입니다. 하지만 사랑으로 극복할 수 있습니다.';

  @override
  String get advicePerfect =>
      '천생연분의 궁합입니다! 두 분은 마치 퍼즐 조각처럼 서로를 완벽하게 보완합니다. 자연스럽게 통하는 부분이 많아 편안한 관계를 유지할 수 있습니다. 이런 인연을 소중히 여기세요!';

  @override
  String get adviceGood =>
      '좋은 궁합을 가지고 계십니다. 서로의 장점을 살려주고 단점을 보완해줄 수 있는 관계입니다. 열린 마음으로 소통하면 더욱 깊은 관계로 발전할 수 있습니다.';

  @override
  String get adviceAverage =>
      '보통의 궁합이지만, 관계는 노력으로 만들어가는 것입니다. 서로의 다른 점을 인정하고 존중하면 충분히 좋은 관계를 만들 수 있습니다. 소통과 배려가 핵심입니다.';

  @override
  String get adviceChallenge =>
      '도전적인 조합이지만, 불가능한 것은 아닙니다. 서로의 차이를 이해하고 받아들이려는 노력이 필요합니다. 갈등이 생기면 대화로 해결하고, 작은 것에 감사하는 마음을 가지세요.';

  @override
  String get adviceDifficult =>
      '사주적으로는 어려운 조합이지만, 사랑은 운명을 넘어섭니다. 서로에 대한 깊은 이해와 인내가 필요합니다. 어려움을 함께 극복하면 더 단단한 관계가 될 수 있습니다.';

  @override
  String get bornYear => '년생';

  @override
  String get findDestinyMatchDescription => '나와 잘 맞는 상대를 찾아보세요';

  @override
  String get chatListDescription => '매칭된 상대와 대화를 나눠보세요';

  @override
  String get chineseZodiacSuffix => '띠';

  @override
  String get genderMale => '남성';

  @override
  String get genderFemale => '여성';

  @override
  String get countryLabel => '국가';

  @override
  String get selectCountry => '국가를 선택하세요';

  @override
  String get countrySouthKorea => '대한민국';

  @override
  String get countryUSA => '미국';

  @override
  String get countryChina => '중국';

  @override
  String get countryJapan => '일본';

  @override
  String get countryUK => '영국';

  @override
  String get countryFrance => '프랑스';

  @override
  String get countryGermany => '독일';

  @override
  String get countryCanada => '캐나다';

  @override
  String get countryAustralia => '호주';

  @override
  String get countryTaiwan => '대만';

  @override
  String get countryHongKong => '홍콩';

  @override
  String get countrySingapore => '싱가포르';

  @override
  String get countryThailand => '태국';

  @override
  String get countryVietnam => '베트남';

  @override
  String get countryOther => '기타';

  @override
  String get elementFire => '불';

  @override
  String get elementEarth => '흙';

  @override
  String get elementAir => '바람';

  @override
  String get elementWater => '물';

  @override
  String get elementUnknown => '알 수 없음';

  @override
  String get relationSameElement => '같은 원소 (최고 궁합)';

  @override
  String get relationCompatible => '상생 관계';

  @override
  String get relationConflicting => '상극 관계';

  @override
  String get relationNeutral => '중립 관계';

  @override
  String get relationCannotAnalyze => '분석 불가';

  @override
  String zodiacDescSameElement(Object element) {
    return '두 분 모두 $element 원소로, 서로의 성격과 가치관이 잘 맞습니다. 깊은 유대감을 형성하고 서로를 본능적으로 이해할 수 있습니다.';
  }

  @override
  String zodiacDescCompatible(Object elementA, Object elementB) {
    return '$elementA와(과) $elementB는 서로를 보완하는 관계입니다. 서로의 장점을 살려주고 부족한 부분을 채워줄 수 있습니다.';
  }

  @override
  String zodiacDescConflicting(Object elementA, Object elementB) {
    return '$elementA와(과) $elementB는 충돌할 수 있는 관계입니다. 서로 다른 성향으로 갈등이 생길 수 있지만, 노력하면 균형을 찾을 수 있습니다.';
  }

  @override
  String zodiacDescNeutral(Object elementA, Object elementB) {
    return '$elementA와(과) $elementB는 무난한 관계입니다. 특별히 좋거나 나쁘지 않으며, 서로의 노력에 따라 관계가 발전할 수 있습니다.';
  }

  @override
  String get zodiacDescNoInfo => '별자리 정보가 부족하여 정확한 분석이 어렵습니다.';

  @override
  String get noInfo => '정보 없음';

  @override
  String get chineseZodiacRelationSamhap => '삼합 (三合) - 최고 궁합';

  @override
  String get chineseZodiacRelationYukhap => '육합 (六合) - 좋은 궁합';

  @override
  String get chineseZodiacRelationSangchung => '상충 (相沖) - 주의 필요';

  @override
  String get chineseZodiacRelationNormal => '일반 관계';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA띠와 $zodiacB띠는 삼합 관계로 최고의 궁합입니다! 서로의 기운이 조화롭게 어우러져 큰 시너지를 발휘합니다. 함께하면 어떤 일이든 성공할 수 있는 황금 조합입니다.';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA띠와 $zodiacB띠는 육합 관계로 매우 좋은 궁합입니다. 서로 끌리는 인연이며, 만나면 자연스럽게 가까워지는 관계입니다.';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA띠와 $zodiacB띠는 상충 관계로 충돌이 있을 수 있습니다. 서로 다른 기질로 갈등이 생길 수 있지만, 서로를 이해하고 배려하면 극복 가능합니다.';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA띠와 $zodiacB띠는 특별히 좋거나 나쁜 관계는 아닙니다. 서로의 노력에 따라 좋은 관계를 만들어갈 수 있습니다.';
  }

  @override
  String get chineseZodiacDescNoInfo => '띠 정보가 부족하여 정확한 분석이 어렵습니다.';

  @override
  String get ageRelationPeers => '또래 (최적)';

  @override
  String get ageRelationModerate => '적당한 차이';

  @override
  String get ageRelationSomeDiff => '다소 차이 있음';

  @override
  String get ageRelationLargeDiff => '많은 차이';

  @override
  String ageDescPeers(Object diff) {
    return '$diff살 차이로 비슷한 또래입니다. 같은 세대로서 문화와 가치관을 공유하기 쉽고, 대등한 관계를 형성할 수 있습니다.';
  }

  @override
  String ageDescModerate(Object diff) {
    return '$diff살 차이는 적당한 나이 차이입니다. 서로 다른 경험을 나눌 수 있으면서도 세대 차이가 크지 않습니다.';
  }

  @override
  String ageDescSomeDiff(Object diff) {
    return '$diff살 차이가 있습니다. 세대 차이가 느껴질 수 있지만, 서로의 다른 시각이 관계에 새로움을 줄 수 있습니다.';
  }

  @override
  String ageDescLargeDiff(Object diff) {
    return '$diff살의 큰 나이 차이가 있습니다. 세대 간 가치관 차이가 있을 수 있지만, 서로 존중하고 이해하면 극복할 수 있습니다.';
  }

  @override
  String get ageDescNoInfo => '나이 정보가 부족하여 정확한 분석이 어렵습니다.';

  @override
  String ageYearsOld(Object age) {
    return '$age세';
  }

  @override
  String get sajuDescExcellent =>
      '사주 궁합이 매우 좋습니다! 특히 일주가 잘 맞아 배우자로서 천생연분입니다. 서로의 기운이 조화롭게 어우러져 행복한 가정을 이룰 수 있습니다.';

  @override
  String get sajuDescGood =>
      '사주 궁합이 좋은 편입니다. 대체로 잘 맞는 부분이 많아 서로 노력하면 좋은 관계를 유지할 수 있습니다.';

  @override
  String get sajuDescAverage =>
      '사주 궁합이 보통입니다. 잘 맞는 부분과 그렇지 않은 부분이 있어 서로의 차이를 인정하고 배려하는 것이 중요합니다.';

  @override
  String get sajuDescChallenging =>
      '사주적으로 도전적인 조합입니다. 하지만 사주는 참고일 뿐, 서로에 대한 사랑과 노력으로 충분히 극복할 수 있습니다.';

  @override
  String get sajuDescNoInfo => '사주 정보가 부족하여 정확한 분석이 어렵습니다.';

  @override
  String get pillarDayImportance => '일주는 자신의 본질과 배우자 운을 나타내는 가장 중요한 기둥입니다.';

  @override
  String get pillarYearImportance => '년주는 조상운과 어린 시절의 환경을 나타냅니다.';

  @override
  String get pillarMonthImportance => '월주는 부모운과 청년기의 운세를 나타냅니다.';

  @override
  String get pillarHourImportance => '시주는 자녀운과 말년의 운세를 나타냅니다.';

  @override
  String pillarDescExcellent(Object importance, Object pillar) {
    return '$pillar가 매우 잘 맞습니다! 천간과 지지 모두 조화롭습니다. $importance';
  }

  @override
  String pillarDescGood(Object importance, Object pillar) {
    return '$pillar가 괜찮은 편입니다. $importance';
  }

  @override
  String pillarDescSomeConflict(Object importance, Object pillar) {
    return '$pillar에서 일부 충돌이 있습니다. $importance';
  }

  @override
  String pillarDescConflict(Object importance, Object pillar) {
    return '$pillar에서 충돌이 있어 주의가 필요합니다. 하지만 노력으로 극복 가능합니다. $importance';
  }

  @override
  String pillarDescNoInfo(Object importance, Object pillar) {
    return '$pillar 정보가 부족합니다. $importance';
  }

  @override
  String get stemRelationHap => '천간합 (天干合) - 서로 끌리는 관계';

  @override
  String get stemRelationChung => '천간충 (天干沖) - 충돌 관계';

  @override
  String get stemRelationNormal => '일반 관계';

  @override
  String get branchRelationHap => '지지합 (地支合) - 조화로운 관계';

  @override
  String get branchRelationChung => '지지충 (地支沖) - 충돌 관계';

  @override
  String get branchRelationNormal => '일반 관계';

  @override
  String get matchRequests => '매칭 요청';

  @override
  String get matchRequestsDescription => '나에게 온 매칭 요청을 확인하세요';

  @override
  String get noMatchRequests => '받은 매칭 요청이 없습니다';

  @override
  String matchRequestFrom(Object name) {
    return '$name님이 매칭을 요청했습니다';
  }

  @override
  String get viewProfile => '프로필 보기';

  @override
  String get acceptMatch => '수락';

  @override
  String get rejectMatch => '거절';

  @override
  String get matchAccepted => '매칭 요청을 수락했습니다';

  @override
  String get matchRejected => '매칭 요청을 거절했습니다';

  @override
  String get matchActionFailed => '처리에 실패했습니다. 다시 시도해주세요';

  @override
  String get userProfile => '프로필';

  @override
  String get basicInfo => '기본 정보';

  @override
  String get requestedAt => '요청일시';

  @override
  String get noProfileData => '프로필 정보가 없습니다';

  @override
  String get acceptedMatches => '수락된 매칭';

  @override
  String get acceptedMatchesDescription => '내 요청을 수락한 사람들';

  @override
  String get noAcceptedMatches => '수락된 매칭이 없습니다';

  @override
  String matchAcceptedBy(Object name) {
    return '$name님이 매칭을 수락했습니다';
  }

  @override
  String get acceptedAt => '수락일시';

  @override
  String get incomingRequests => '받은 요청';

  @override
  String get acceptedNotifications => '수락 알림';
}
