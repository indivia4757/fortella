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
  String get palmReading => '손금 분석';

  @override
  String get faceReading => '얼굴 패턴 분석 결과';

  @override
  String get palmInstruction => '손바닥 사진으로 당신의 운명을 읽어드려요';

  @override
  String get faceInstruction => '얼굴 사진을 촬영하거나 선택해주세요';

  @override
  String get aiAnalysisDescription => 'AI가 당신의 운세를 분석해\n맞춤 리포트를 제공합니다';

  @override
  String get palmAnalysisDescription => '한 손만 촬영해도 분석 가능하며\n양손일수록 정확도가 높아집니다';

  @override
  String get leftHand => '왼손';

  @override
  String get rightHand => '오른손';

  @override
  String get leftHandDescription => '기본 성향';

  @override
  String get rightHandDescription => '현재 경향';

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
  String get analyzeFortune => '운세 보기';

  @override
  String get comprehensivePalmAnalysis => '손금 분석 결과';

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
  String imageSelectionError(Object error) {
    return '이미지 선택 오류: $error';
  }

  @override
  String fortuneAnalysisError(Object error) {
    return '분석 오류: $error';
  }

  @override
  String get comprehensivePalmResult => '손금 분석 결과';

  @override
  String get leftHandResult => '왼손 손금 분석';

  @override
  String get rightHandResult => '오른손 손금 분석';

  @override
  String get faceReadingResult => '관상 분석 결과';

  @override
  String get aiFortuneDescription => 'AI가 당신만의 운세를 알려드려요';

  @override
  String get fortuneCheckDescription => '손바닥 사진을 촬영하고\n나만의 운세를 확인하세요';

  @override
  String get leftHandLabel => '왼손 (기본 성향)';

  @override
  String get rightHandLabel => '오른손 (현재 경향)';

  @override
  String get analyzeComprehensivePalm => '손금 종합 분석';

  @override
  String get analyzeLeftHand => '왼손 손금 분석';

  @override
  String get analyzeRightHand => '오른손 손금 분석';

  @override
  String get analysisInProgress => '운세를 분석하고 있습니다...';

  @override
  String get copyResult => '결과 복사';

  @override
  String get shareResult => '결과 공유';

  @override
  String get copiedToClipboard => '클립보드에 복사되었습니다';

  @override
  String get shareTitle => 'Fortella - 운세 결과';

  @override
  String get coupleCompatibility => '궁합 분석';

  @override
  String get coupleCompatibilityDescription => '두 사람의 궁합을 AI가 분석해드려요';

  @override
  String get coupleCompatibilityAnalysis => '궁합 분석 결과';

  @override
  String get faceCompatibilityDescription => '두 사람의 얼굴 사진으로\n궁합을 분석합니다';

  @override
  String get palmCompatibilityDescription => '두 사람의 손금 사진으로\n궁합을 분석합니다';

  @override
  String get analysisMethodSelection => '분석 방법 선택';

  @override
  String get faceCompatibility => '관상 궁합';

  @override
  String get faceAnalysis => '관상으로 분석';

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
  String get analyzingPalmCompatibility => '손금 기반 궁합을 분석하고 있습니다...';

  @override
  String get compatibilityAnalysisResult => '궁합 분석 결과';

  @override
  String get palmCompatibilityAnalysisResult => '손금 궁합 결과';

  @override
  String compatibilityAnalysisError(Object error) {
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
  String reportError(Object error) {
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
  String copyFailed(Object error) {
    return '복사 실패: $error';
  }

  @override
  String shareFailed(Object error) {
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
  String get fourPillars => '사주팔자';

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
  String get sajuFortune => '사주 분석';

  @override
  String get sajuFortuneDescription => '생년월일로 보는 타고난 운명';

  @override
  String get biorhythm => '바이오리듬';

  @override
  String get todayFortune => '오늘의 운세';

  @override
  String get monthlyFortune => '이달의 운세';

  @override
  String get biorhythmDescription => '몸·마음·머리의 컨디션 체크';

  @override
  String get todayFortuneDescription => '오늘 하루, 당신에게 찾아올 기운';

  @override
  String get monthlyFortuneDescription => '이번 달 주요 흐름과 행운의 타이밍';

  @override
  String get adRequired => '광고 시청 필요';

  @override
  String adRequiredMessage(Object feature) {
    return '광고를 끝까지 시청하지 않았습니다.\n$feature을(를) 보려면 광고를 시청해주세요.';
  }

  @override
  String get biorhythmAdRequired => '바이오리듬을 보려면 광고를 시청해주세요.';

  @override
  String get todayFortuneAdRequired => '오늘의 운세를 보려면 광고를 시청해주세요.';

  @override
  String get monthlyFortuneAdRequired => '이달의 운세를 보려면 광고를 시청해주세요.';

  @override
  String get palmAdRequired => '손금 분석을 보려면 광고를 끝까지 시청해주세요.\n다시 시도해주세요.';

  @override
  String get sajuAdRequired => '사주 분석을 보려면 광고를 끝까지 시청해주세요.\n다시 시도해주세요.';

  @override
  String get compatibilityAdRequired =>
      '궁합 분석을 보려면 광고를 끝까지 시청해주세요.\n다시 시도해주세요.';

  @override
  String get analyzing => '분석 중';

  @override
  String get calculatingBiorhythm => '바이오리듬을 계산하고 있습니다...';

  @override
  String get generatingTodayFortune => '프로필 정보를 바탕으로\n오늘의 운세를 생성하고 있습니다...';

  @override
  String get generatingMonthlyFortune => '프로필 정보를 바탕으로\n이달의 운세를 생성하고 있습니다...';

  @override
  String get analyzeBiorhythm => '바이오리듬 확인하기';

  @override
  String get generateTodayFortune => '오늘의 운세 보기';

  @override
  String get generateMonthlyFortune => '이달의 운세 보기';

  @override
  String get biorhythmAnalysisDescription => '생년월일을 바탕으로\n몸·마음·머리의 리듬을 분석해드려요.';

  @override
  String get todayFortuneAnalysisDescription =>
      '프로필 정보를 바탕으로\nAI가 오늘의 운세를 알려드려요.';

  @override
  String get monthlyFortuneAnalysisDescription =>
      '프로필 정보를 바탕으로\nAI가 이달의 운세를 알려드려요.';

  @override
  String get profileRequired => '프로필 필요';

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
  String get fortuneDisclaimer => '* 이 결과는 재미와 참고용입니다.';

  @override
  String get share => '공유';

  @override
  String get refresh => '새로고침';

  @override
  String get send => '보내기';

  @override
  String get close => '닫기';

  @override
  String get profile => '프로필';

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
  String get dailyFortune => '오늘의 운세';

  @override
  String get analysisInterrupted => '분석 중단';

  @override
  String get analysisInterruptedMessage =>
      '현재 운세를 분석하고 있습니다.\n분석을 중단하고 나가시겠습니까?';

  @override
  String get continueAnalysis => '계속 분석';

  @override
  String get stopAndExit => '중단하고 나가기';

  @override
  String estimatedTime(Object seconds) {
    return '예상 시간: 약 $seconds초';
  }

  @override
  String get almostDone => '곧 완료됩니다...';

  @override
  String get couplePalmCompatibilityAnalysis => '손금 궁합 분석';

  @override
  String get adSkippedCompatibilityMessage =>
      '광고를 시청해야 분석을 할 수 있습니다. 분석하려면 버튼을 다시 눌러주세요.';

  @override
  String get adLoadingCompatibilityMessage =>
      '광고를 불러오는 중입니다. 분석을 위해 잠시 후 다시 시도해주세요.';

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
  String profileInfoTitle(Object name) {
    return '$name님의 정보';
  }

  @override
  String get sajuAnalysisTitle => '사주 분석';

  @override
  String get sajuAnalysisDescription =>
      '생년월일과 출생시간을 기반으로\n사주팔자 분석 결과를 생성합니다.\n한자 이름을 입력하면 오행 분석이 포함됩니다.';

  @override
  String get sajuProfileRequiredMessage => '사주 분석을 보려면\n프로필 정보를 먼저 입력해주세요.';

  @override
  String get viewSajuFortune => '사주 분석 보기';

  @override
  String get analyzingSaju => '사주 분석 결과를 생성하는 중...';

  @override
  String get sajuResultTitle => '사주 분석 결과';

  @override
  String get adSkippedSajuMessage =>
      '광고를 시청하지 않았습니다. 사주 분석을 보려면 광고를 끝까지 시청해주세요.';

  @override
  String fortuneGenerationError(Object error) {
    return '결과 생성 중 오류가 발생했습니다: $error';
  }

  @override
  String get shareSajuTitle => '내 사주 분석 결과';

  @override
  String get shareAppFooter => '- Fortella 운세 결과';

  @override
  String shareTodayFortuneTitle(Object date, Object name) {
    return '$name님의 오늘의 운세 ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(Object month, Object name) {
    return '$name님의 $month 운세';
  }

  @override
  String get myProfile => '내 프로필';

  @override
  String get partnerProfile => '상대 프로필';

  @override
  String get profileRequiredTitle => '프로필 정보가 필요합니다';

  @override
  String get destinyMatch => '인연 매칭';

  @override
  String get findDestinyMatch => '인연 찾기';

  @override
  String get chatList => '채팅 목록';

  @override
  String get searchingDestiny => '인연이 맞는 상대를 찾고 있습니다...';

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
  String get compatibilityAnalysis => '궁합 결과';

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
  String get sajuBasedCompatibility => '사주 기반 궁합 분석';

  @override
  String get totalAdvice => '종합 조언';

  @override
  String get perfectMatch => '천생연분';

  @override
  String get goodMatch => '높은 적합도';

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
  String get sajuFourPillars => '사주팔자 (四柱) 분석';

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
  String get ageCompatibilityTitle => '나이 분석';

  @override
  String get heavenlyStem => '천간';

  @override
  String get earthlyBranch => '지지';

  @override
  String get analyzingSajuInfo => '출생 프로필 정보를 분석 중입니다.';

  @override
  String get loadingDetailInfo => '상세 정보를 불러오는 중입니다.';

  @override
  String get gradeDescriptionPerfect => '적합도가 매우 높습니다. 서로를 잘 보완하는 관계입니다.';

  @override
  String get gradeDescriptionGood => '적합도가 높습니다. 서로 잘 맞는 부분이 많습니다.';

  @override
  String get gradeDescriptionAverage => '보통의 적합도입니다. 노력하면 좋은 관계를 만들 수 있습니다.';

  @override
  String get gradeDescriptionChallenge => '도전적인 조합입니다. 서로 이해하려는 노력이 필요합니다.';

  @override
  String get gradeDescriptionDifficult => '상극 관계입니다. 하지만 사랑으로 극복할 수 있습니다.';

  @override
  String get advicePerfect => '적합도가 매우 높습니다. 서로의 강점을 살리면 안정적인 관계를 만들 수 있습니다.';

  @override
  String get adviceGood => '적합도가 좋은 편입니다. 열린 소통이 관계를 더 깊게 만듭니다.';

  @override
  String get adviceAverage => '보통의 적합도입니다. 차이를 인정하고 존중하면 좋은 관계를 만들 수 있습니다.';

  @override
  String get adviceChallenge => '도전적인 조합일 수 있습니다. 서로의 차이를 이해하려는 노력이 중요합니다.';

  @override
  String get adviceDifficult => '도전적인 조합일 수 있습니다. 깊은 이해와 인내가 관계를 단단하게 만듭니다.';

  @override
  String get bornYear => '년생';

  @override
  String get findDestinyMatchDescription => '나와 인연이 맞는 상대를 찾아보세요';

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
  String get relationSameElement => '같은 원소 (높은 적합도)';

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
  String get chineseZodiacRelationSamhap => '높은 정렬';

  @override
  String get chineseZodiacRelationYukhap => '안정적 정렬';

  @override
  String get chineseZodiacRelationSangchung => '긴장 가능';

  @override
  String get chineseZodiacRelationNormal => '중립 정렬';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA 출생년도 태그와 $zodiacB 출생년도 태그는 높은 정렬 패턴을 보입니다. 서로의 흐름이 잘 맞아 시너지가 있습니다.';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA 출생년도 태그와 $zodiacB 출생년도 태그는 안정적인 정렬 패턴을 보입니다. 자연스럽게 가까워질 수 있습니다.';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA 출생년도 태그와 $zodiacB 출생년도 태그는 상반된 경향이 있을 수 있습니다. 서로를 이해하고 배려하면 충분히 조율 가능합니다.';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA 출생년도 태그와 $zodiacB 출생년도 태그는 중립적인 정렬 패턴을 보입니다. 서로의 노력에 따라 좋은 관계를 만들어갈 수 있습니다.';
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
      '사주 궁합이 매우 좋습니다. 흐름이 잘 맞아 안정적인 관계를 만들 수 있습니다.';

  @override
  String get sajuDescGood => '사주 궁합이 좋은 편입니다. 서로 노력하면 좋은 관계를 유지할 수 있습니다.';

  @override
  String get sajuDescAverage => '사주 궁합이 보통입니다. 서로의 차이를 인정하고 배려하는 것이 중요합니다.';

  @override
  String get sajuDescChallenging =>
      '사주로 보면 도전적인 조합입니다. 하지만 사주는 참고일 뿐, 서로에 대한 사랑과 노력으로 충분히 극복할 수 있습니다.';

  @override
  String get sajuDescNoInfo => '사주 정보가 부족하여 정확한 분석이 어렵습니다.';

  @override
  String get pillarDayImportance => '일주는 자신의 본질과 배우자 운을 나타내는 가장 중요한 기둥입니다.';

  @override
  String get pillarYearImportance => '년주는 조상운과 어린 시절의 환경을 나타냅니다.';

  @override
  String get pillarMonthImportance => '월주는 성장 환경과 청년기의 흐름을 나타냅니다.';

  @override
  String get pillarHourImportance => '시주는 후반기 삶의 흐름을 나타냅니다.';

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

  @override
  String get tabHome => '홈';

  @override
  String get tabReadings => '운세';

  @override
  String get tabMatching => '매칭';

  @override
  String get tabChat => '채팅';

  @override
  String get tabProfile => '프로필';

  @override
  String get readingsHubTitle => '운세 메뉴';

  @override
  String get readingsSectionTitle => '분석 메뉴';

  @override
  String get dailyInsightsTitle => '매일 운세';

  @override
  String get relationshipInsightsTitle => '궁합';

  @override
  String get connectSectionTitle => '인연';

  @override
  String get homeGreetingTitle => '안녕하세요';

  @override
  String get homeGreetingSubtitle => '오늘의 운세를 확인해보세요.';

  @override
  String get startInsight => '운세 보기';

  @override
  String get noActiveChats => '진행 중인 채팅이 없습니다';

  @override
  String get chatStartPrompt => '대화를 시작해보세요';

  @override
  String get chatInputHint => '메시지 입력...';

  @override
  String get handInsightTitle => '손금 분석';

  @override
  String get handInsightSubtitle => '손바닥을 촬영하면 AI가 손금을 분석해드려요.';

  @override
  String get handInsightCaptureTitle => '손 사진 촬영';

  @override
  String get handInsightCaptureHint => '손바닥이 잘 보이도록 밝고 선명하게 촬영하세요.';

  @override
  String get handInsightSideTitle => '손 방향 선택';

  @override
  String get handInsightAnalyze => '손금 분석하기';

  @override
  String get handInsightResultTitle => '손금 분석 결과';

  @override
  String get handInsightEducationNote =>
      '보이는 손 구조를 기반으로 한 교육용 오버레이입니다. 미래 예측은 하지 않습니다.';

  @override
  String get handInsightSummaryTitle => '요약';

  @override
  String get handInsightExploreTitle => '라인 탐색';

  @override
  String get handInsightDetailTitle => '라인 상세';

  @override
  String get lineCardAnatomyTitle => '해부학';

  @override
  String get lineCardHistoryTitle => '역사·문화';

  @override
  String get lineCardPracticeTitle => '성찰 실천';

  @override
  String get summaryCard1Title => '관찰 포인트';

  @override
  String get summaryCard1Body => '손바닥 형태, 피부 질감, 주요 주름을 먼저 관찰하세요.';

  @override
  String get summaryCard2Title => '라인 차이';

  @override
  String get summaryCard2Body => '선의 굵기와 끊김은 자연스러운 변이이며, 움직임·습관의 영향도 큽니다.';

  @override
  String get summaryCard3Title => '맥락';

  @override
  String get summaryCard3Body => '해석은 지역과 시대에 따라 다르며, 이야기로 받아들이는 것이 좋습니다.';

  @override
  String get summaryCard4Title => '자기성찰';

  @override
  String get summaryCard4Body => '오버레이를 통해 습관, 스트레스, 소통 방식에 대해 돌아보세요.';

  @override
  String get summaryCard5Title => '케어';

  @override
  String get summaryCard5Body => '불편함이나 통증이 있으면 우선 관리하고 필요 시 전문가와 상의하세요.';

  @override
  String get lineLifeTitle => '생명선';

  @override
  String get lineLifeSummary => '엄지 근처의 큰 곡선으로, 문화적으로 생동감의 상징으로 쓰입니다.';

  @override
  String get lifeAnatomyBody => '엄지 움직임과 그립 동작에서 생기는 자연스러운 굴곡 주름입니다.';

  @override
  String get lifeHistoryBody => '여러 전통에서 생명력의 상징으로 보았으나, 현대에는 상징적 이야기로 이해합니다.';

  @override
  String get lifePracticeBody => '휴식, 움직임, 루틴을 점검하며 에너지 관리를 떠올려보세요.';

  @override
  String get lineHeadTitle => '지능선';

  @override
  String get lineHeadSummary => '손바닥 중앙을 가로지르는 선으로 사고 스타일의 상징으로 소개됩니다.';

  @override
  String get headAnatomyBody => '손바닥을 쥐는 동작에서 생기는 굴곡 주름이 길게 이어집니다.';

  @override
  String get headHistoryBody => '고전 문헌에서 집중력과 사고의 상징으로 사용되었습니다.';

  @override
  String get headPracticeBody => '학습 방식과 집중을 높이는 환경을 점검해보세요.';

  @override
  String get lineHeartTitle => '감정선';

  @override
  String get lineHeartSummary => '손가락 아래의 윗선으로 감정 표현의 상징으로 알려집니다.';

  @override
  String get heartAnatomyBody => '손가락 굽힘과 손바닥 긴장에 따라 형성되는 주름입니다.';

  @override
  String get heartHistoryBody => '공감과 관계를 상징하는 선으로 설명되어 왔습니다.';

  @override
  String get heartPracticeBody => '최근 관계에서의 감정 표현과 경계를 돌아보세요.';

  @override
  String get lineFateTitle => '운명선';

  @override
  String get lineFateSummary => '손바닥 아래에서 위로 올라가는 선으로 방향성의 상징으로 쓰입니다.';

  @override
  String get fateAnatomyBody => '모두에게 뚜렷하게 나타나지 않는 세로 주름입니다.';

  @override
  String get fateHistoryBody => '일·목적과 연결해 해석한 전통이 있으나 강조하지 않는 문화도 있습니다.';

  @override
  String get fatePracticeBody => '장기 프로젝트의 흐름과 목표 설정을 점검해보세요.';

  @override
  String get lineSunTitle => '태양선';

  @override
  String get lineSunSummary => '약지 아래의 세로선으로 창의·표현의 상징으로 소개됩니다.';

  @override
  String get sunAnatomyBody => '손가락 움직임에 따라 생기는 가는 주름이 이 영역에 나타납니다.';

  @override
  String get sunHistoryBody => '성취나 인정을 상징하는 선으로 묘사되곤 했습니다.';

  @override
  String get sunPracticeBody => '나를 드러내는 방식과 자신감을 높이는 행동을 떠올려보세요.';

  @override
  String get lineHealthTitle => '건강선';

  @override
  String get lineHealthSummary => '새끼손가락 쪽 대각선으로, 해석에는 신중함이 필요합니다.';

  @override
  String get healthAnatomyBody => '손바닥 압력과 근육 긴장에 따라 생길 수 있는 주름입니다.';

  @override
  String get healthHistoryBody => '웰빙과 연결해 본 전통이 있으나 의학적 의미로 보지 않습니다.';

  @override
  String get healthPracticeBody => '수면, 수분, 스트레스 관리 습관을 점검해보세요.';

  @override
  String get lineMarriageTitle => '결혼선';

  @override
  String get lineMarriageSummary => '새끼손가락 아래 바깥쪽의 짧은 선들입니다.';

  @override
  String get marriageAnatomyBody => '손바닥 측면 피부 접힘에서 생기는 작은 주름입니다.';

  @override
  String get marriageHistoryBody => '파트너십의 상징으로 다뤄졌지만 현대에는 비유로 봅니다.';

  @override
  String get marriagePracticeBody => '의사소통과 약속에 대해 스스로 기준을 정리해보세요.';

  @override
  String get lineTravelTitle => '여행선';

  @override
  String get lineTravelSummary => '손바닥 아래 바깥쪽에 짧게 나타나는 선들입니다.';

  @override
  String get travelAnatomyBody => '손목 회전과 손바닥 확장으로 생기는 주름입니다.';

  @override
  String get travelHistoryBody => '이동과 변화의 상징으로 해석되곤 했습니다.';

  @override
  String get travelPracticeBody => '새로운 환경이 주는 자극과 회복 포인트를 생각해보세요.';

  @override
  String get lineIntuitionTitle => '직감선';

  @override
  String get lineIntuitionSummary => '손바깥 곡선 주변의 선으로 민감성의 상징으로 소개됩니다.';

  @override
  String get intuitionAnatomyBody => '손의 자세 습관에 따라 생기는 미세한 주름일 수 있습니다.';

  @override
  String get intuitionHistoryBody => '직관에 대한 문화적 은유로 사용되기도 합니다.';

  @override
  String get intuitionPracticeBody => '느낌을 기록하고 사실과의 균형을 확인해보세요.';

  @override
  String get handInsightTapHint => '라인을 탭하거나 칩을 눌러 상세를 확인하세요.';

  @override
  String get insightHeroTitle => '나만의 운세 보기';

  @override
  String get insightHeroDescription => '프로필 정보와 손금 이미지로 AI가 맞춤 운세를 알려드려요.';

  @override
  String handInsightAnalysisError(Object error) {
    return '손금 분석 오류: $error';
  }

  @override
  String get overviewTitle => '종합 요약';

  @override
  String get scoreExcellent => '매우 좋음';

  @override
  String get scoreVeryGood => '좋음';

  @override
  String get scoreGood => '양호';

  @override
  String get scoreFair => '보통';

  @override
  String get scoreNeedsAttention => '주의 필요';

  @override
  String get viewOtherRecommendations => '다른 추천 보기';

  @override
  String get tabExplore => '운세';

  @override
  String get tabMyReports => '리포트';

  @override
  String get exploreTitle => '운세 메뉴';

  @override
  String get exploreAiAnalysis => 'AI 운세';

  @override
  String get exploreDailyInsights => '매일 운세';

  @override
  String get myReportsTitle => '내 기록';

  @override
  String get myReportsEmpty => '아직 저장된 결과가 없습니다';

  @override
  String get myReportsEmptyHint => '운세 분석을 하면 여기에 자동 저장됩니다';

  @override
  String get myReportsViewAll => '전체 보기';

  @override
  String get myReportsRecent => '최근 결과';

  @override
  String get myReportsDelete => '삭제';

  @override
  String get myReportsDeleteConfirm => '이 결과를 삭제하시겠습니까?';

  @override
  String get myReportsDeleteDone => '결과가 삭제되었습니다';

  @override
  String get myReportsClearAll => '전체 삭제';

  @override
  String get myReportsClearConfirm => '모든 결과를 삭제하시겠습니까?';

  @override
  String get myReportsSettings => '설정';

  @override
  String get reportTypePalm => '손금';

  @override
  String get reportTypeCouple => '궁합';

  @override
  String get reportTypeSaju => '사주';

  @override
  String get reportTypeToday => '오늘의 운세';

  @override
  String get reportTypeMonthly => '이달의 운세';

  @override
  String get reportTypeBiorhythm => '바이오리듬';

  @override
  String get featureNew => 'NEW';

  @override
  String get exploreStartAnalysis => '운세 보기';

  @override
  String get onboardingTitle1 => 'AI가 보는 당신의 운세';

  @override
  String get onboardingDesc1 => '사주, 손금, 바이오리듬까지\nAI가 당신의 운명을 읽어드립니다';

  @override
  String get onboardingTitle2 => '매일 맞춤 운세';

  @override
  String get onboardingDesc2 => '프로필을 설정하면\n매일 나만의 운세를 받아볼 수 있어요';

  @override
  String get onboardingTitle3 => '지금 시작하세요';

  @override
  String get onboardingDesc3 => '무료로 운세를 확인하고\n결과를 저장해보세요';

  @override
  String get onboardingSetupProfile => '프로필 설정하기';

  @override
  String get onboardingSkip => '나중에 할게요';

  @override
  String get onboardingNext => '다음';

  @override
  String get tarotReading => '타로 카드';

  @override
  String get tarotDescription => 'AI가 뽑아주는 나만의 타로 카드 리딩';

  @override
  String get tarotInstruction => '스프레드를 선택하고 질문을 입력하면\nAI가 카드를 뽑아 해석해 드려요';

  @override
  String get selectSpread => '스프레드 선택';

  @override
  String get threeCardSpread => '쓰리 카드 (과거·현재·미래)';

  @override
  String get fiveCardSpread => '파이브 카드 (상황·장애·조언·결과·잠재력)';

  @override
  String get celticCrossSpread => '켈틱 크로스 (10장 종합 리딩)';

  @override
  String get tarotQuestion => '질문 (선택사항)';

  @override
  String get tarotQuestionHint => '고민이나 궁금한 점을 적어주세요';

  @override
  String get startTarotReading => '카드 뽑기';

  @override
  String get generatingTarot => '타로 카드를 뽑고 있어요...';

  @override
  String get tarotAdRequired => '타로 리딩을 위해\n짧은 영상을 시청해 주세요';

  @override
  String get tarotDisclaimer => 'AI 타로는 재미와 자기 성찰을 위한 것이며,\n전문 상담을 대체하지 않습니다';

  @override
  String shareTarotTitle(String name, String date) {
    return '$name님의 타로 리딩 ($date)';
  }

  @override
  String get tabTarot => '타로';

  @override
  String get tabMy => 'MY';

  @override
  String get quickAccess => '바로가기';

  @override
  String get reportTypeFace => '관상';

  @override
  String get faceReadingTitle => '관상 분석';

  @override
  String get faceReadingDesc => 'AI가 얼굴 사진으로 관상을 분석해드려요';

  @override
  String get analyzingFaceReading => '관상을 분석하고 있습니다...';

  @override
  String get faceAdRequired => '광고를 시청하면 관상 분석을 이용할 수 있습니다.\n다시 시도해 주세요.';

  @override
  String shareFaceReadingTitle(String name, String date) {
    return '$name님의 관상 분석 ($date)';
  }

  @override
  String get analyzeFaceReading => '관상 분석하기';

  @override
  String get lockedContent => '이 내용은 잠겨 있습니다';

  @override
  String get unlockFullReport => '전체 리포트 보기';

  @override
  String get watchAdForSummary => '광고 보고 요약 보기';

  @override
  String get curiosityHook => '더 자세한 분석이 궁금하다면?';

  @override
  String get settingsTitle => '설정';

  @override
  String get clearAllData => '전체 데이터 삭제';

  @override
  String get clearAllDataConfirm => '모든 저장된 데이터를 삭제하시겠습니까? 되돌릴 수 없습니다.';

  @override
  String get dataCleared => '모든 데이터가 삭제되었습니다';

  @override
  String get creditBalance => '보유 크레딧';

  @override
  String creditCount(int count) {
    return '$count개';
  }

  @override
  String get creditNeeded => '크레딧이 필요합니다';

  @override
  String get creditNeededDesc => '분석 1회에 크레딧 1개가 소모됩니다';

  @override
  String get creditPack5 => '크레딧 5개';

  @override
  String get creditPack15 => '크레딧 15개';

  @override
  String get creditPack30 => '크레딧 30개';

  @override
  String get creditWatchAd => '광고 보고 무료 크레딧 받기';

  @override
  String creditUsed(int remaining) {
    return '크레딧 1개를 사용했습니다 (잔여: $remaining개)';
  }

  @override
  String get signInTitle => 'Fortella에 오신 것을 환영합니다';

  @override
  String get signInSubtitle => '로그인하면 기기 간 크레딧이 동기화됩니다';

  @override
  String get signInWithApple => 'Apple로 로그인';

  @override
  String get signInWithGoogle => 'Google로 로그인';

  @override
  String get continueWithoutAccount => '계정 없이 계속하기';

  @override
  String get accountSettings => '계정';

  @override
  String get signOut => '로그아웃';

  @override
  String get signOutConfirm => '로그아웃하시겠습니까? 익명 계정으로 전환됩니다.';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get deleteAccountConfirm =>
      '계정을 삭제하시겠습니까? 모든 클라우드 데이터가 즉시 삭제되며 되돌릴 수 없습니다.';

  @override
  String get privacyPolicy => '개인정보처리방침';

  @override
  String get privacyPolicyContent =>
      '개인정보처리방침\n\n1. 수집 항목\n소셜 로그인 식별자(ID)\n\n2. 수집 목적\n서비스 이용자 식별 및 크레딧 관리\n\n3. 보유 기간\n회원 탈퇴 시 즉시 파기\n\n4. 제3자 제공\n없음\n\n5. 문의처\ncontact@fortella.app';

  @override
  String get accountLinked => '계정이 연결되었습니다';

  @override
  String get linkAccount => '계정 연결';

  @override
  String get streakTitle => '출석 스트릭';

  @override
  String streakDays(int count) {
    return '$count일 연속 출석';
  }

  @override
  String get streakReward => '3일 연속 출석하면 크레딧 1개를 받아요';

  @override
  String get streakCongrats => '보상 획득!';

  @override
  String get streakRewardReceived => '출석 보상으로 크레딧 1개를 받았어요!';

  @override
  String get dailyCheckIn => '오늘도 출석 완료!';

  @override
  String get greetingMorning => '좋은 아침이에요';

  @override
  String get greetingAfternoon => '좋은 오후예요';

  @override
  String get greetingEvening => '좋은 저녁이에요';

  @override
  String get dailyMotivation1 => '오늘 하루도 좋은 기운이 함께하길';

  @override
  String get dailyMotivation2 => '새로운 가능성이 열리는 하루입니다';

  @override
  String get dailyMotivation3 => '당신의 직감을 믿어보세요';

  @override
  String get dailyMotivation4 => '작은 변화가 큰 행운을 부릅니다';

  @override
  String get dailyMotivation5 => '오늘은 특별한 인연이 찾아올지도';

  @override
  String get dailyMotivation6 => '마음의 소리에 귀 기울여 보세요';

  @override
  String get dailyMotivation7 => '긍정적인 에너지로 가득한 하루 되세요';

  @override
  String get emptyStateFirstFortune => '첫 운세 보러 가기';

  @override
  String get sharePromptTitle => '친구에게 결과를 공유해보세요';

  @override
  String get shareAsImage => '이미지로 공유';

  @override
  String get shareAsText => '텍스트로 공유';

  @override
  String get onboardingAhaTitle => '당신의 별자리 운세';

  @override
  String get onboardingAhaDesc => '생년월일을 선택하면 미니 운세를 바로 확인할 수 있어요';

  @override
  String get onboardingAhaMore => '프로필을 완성하면 더 자세한 분석을 받을 수 있어요 ✨';

  @override
  String get zodiacAries => '양자리';

  @override
  String get zodiacTaurus => '황소자리';

  @override
  String get zodiacGemini => '쌍둥이자리';

  @override
  String get zodiacCancer => '게자리';

  @override
  String get zodiacLeo => '사자자리';

  @override
  String get zodiacVirgo => '처녀자리';

  @override
  String get zodiacLibra => '천칭자리';

  @override
  String get zodiacScorpio => '전갈자리';

  @override
  String get zodiacSagittarius => '사수자리';

  @override
  String get zodiacCapricorn => '염소자리';

  @override
  String get zodiacAquarius => '물병자리';

  @override
  String get zodiacPisces => '물고기자리';

  @override
  String get zodiacFortuneAries =>
      '열정과 도전 정신이 넘치는 당신! 새로운 시작에 강한 에너지를 지니고 있어요.';

  @override
  String get zodiacFortuneTaurus => '안정과 풍요를 추구하는 당신! 꾸준한 노력이 큰 결실을 맺을 거예요.';

  @override
  String get zodiacFortuneGemini => '재치와 소통 능력이 빛나는 당신! 다양한 인연이 행운을 가져다줄 거예요.';

  @override
  String get zodiacFortuneCancer => '따뜻한 마음과 직감이 강한 당신! 가까운 사람들이 당신의 행운의 열쇠예요.';

  @override
  String get zodiacFortuneLeo => '카리스마와 자신감이 넘치는 당신! 리더십을 발휘할 기회가 찾아올 거예요.';

  @override
  String get zodiacFortuneVirgo => '섬세하고 분석적인 당신! 완벽을 향한 노력이 특별한 기회로 이어져요.';

  @override
  String get zodiacFortuneLibra => '조화와 아름다움을 사랑하는 당신! 균형 잡힌 선택이 행운을 부릅니다.';

  @override
  String get zodiacFortuneScorpio => '깊은 통찰력과 집중력의 소유자! 직감을 믿으면 큰 전환점이 올 거예요.';

  @override
  String get zodiacFortuneSagittarius =>
      '자유와 모험을 사랑하는 당신! 새로운 경험이 인생을 풍요롭게 해줄 거예요.';

  @override
  String get zodiacFortuneCapricorn => '책임감과 인내의 아이콘! 묵묵한 노력이 곧 큰 보상으로 돌아와요.';

  @override
  String get zodiacFortuneAquarius => '독창적이고 진보적인 당신! 남다른 시각이 특별한 기회를 만들어요.';

  @override
  String get zodiacFortunePisces => '감성과 상상력이 풍부한 당신! 예술적 감각이 행운의 문을 열어줘요.';

  @override
  String get czRat => '쥐띠';

  @override
  String get czOx => '소띠';

  @override
  String get czTiger => '호랑이띠';

  @override
  String get czRabbit => '토끼띠';

  @override
  String get czDragon => '용띠';

  @override
  String get czSnake => '뱀띠';

  @override
  String get czHorse => '말띠';

  @override
  String get czGoat => '양띠';

  @override
  String get czMonkey => '원숭이띠';

  @override
  String get czRooster => '닭띠';

  @override
  String get czDog => '개띠';

  @override
  String get czPig => '돼지띠';

  @override
  String get diaryTitle => '나의 운세 일기';

  @override
  String get diaryHint => '이 운세를 보고 느낀 점이나 메모를 남겨보세요...';

  @override
  String get diarySave => '저장';

  @override
  String get diarySaved => '일기가 저장되었습니다';

  @override
  String get diaryEmpty => '탭하여 오늘의 생각을 기록해보세요';

  @override
  String get palmEduTitle => '손금 가이드';

  @override
  String get palmEduBannerTitle => '손금 라인 배우기';

  @override
  String get palmEduBannerDesc => '각 손금선의 의미와 해석법을 알아보세요';

  @override
  String get palmEduIntroTitle => '손금학 기초';

  @override
  String get palmEduIntroDesc =>
      '손금은 수천 년의 역사를 가진 자기이해 도구입니다. 손바닥의 선과 형태를 통해 성격, 재능, 삶의 흐름을 읽을 수 있습니다.';

  @override
  String get palmEduMajorLines => '주요 4대선';

  @override
  String get palmEduLifeLine => '생명선';

  @override
  String get palmEduLifeLineDesc =>
      '엄지와 검지 사이에서 시작하여 손목 방향으로 내려가는 선입니다. 생명력, 건강, 활력을 나타냅니다.';

  @override
  String get palmEduLifeLineTips =>
      '생명선의 길이는 수명과 직접 관계가 없습니다. 선의 깊이와 선명도가 더 중요하며, 깊고 선명할수록 강한 생명력을 의미합니다.';

  @override
  String get palmEduHeadLine => '두뇌선';

  @override
  String get palmEduHeadLineDesc =>
      '엄지와 검지 사이에서 시작하여 손바닥을 가로지르는 선입니다. 사고방식, 지적 능력, 학습 스타일을 보여줍니다.';

  @override
  String get palmEduHeadLineTips =>
      '직선형은 논리적·분석적 사고를, 곡선형은 창의적·직관적 사고를 의미합니다. 길이가 길수록 깊은 사색을 즐기는 타입입니다.';

  @override
  String get palmEduHeartLine => '감정선';

  @override
  String get palmEduHeartLineDesc =>
      '새끼손가락 아래에서 시작하여 검지 방향으로 뻗는 선입니다. 감정 표현, 사랑, 대인관계 스타일을 나타냅니다.';

  @override
  String get palmEduHeartLineTips =>
      '검지까지 길게 뻗으면 이상적인 사랑을 추구하고, 중지에서 끝나면 실용적인 연애관을 가집니다. 곡선이 깊을수록 감정이 풍부합니다.';

  @override
  String get palmEduFateLine => '운명선';

  @override
  String get palmEduFateLineDesc =>
      '손목에서 중지 방향으로 수직 올라가는 선입니다. 직업, 인생 방향, 사회적 성취를 보여줍니다.';

  @override
  String get palmEduFateLineTips =>
      '운명선이 없다고 걱정할 필요는 없습니다. 자유로운 삶을 사는 사람에게 흔합니다. 여러 갈래로 나뉘면 다재다능함을 뜻합니다.';

  @override
  String get palmEduMinorLines => '보조선';

  @override
  String get palmEduSunLine => '태양선 (성공선)';

  @override
  String get palmEduSunLineDesc => '약지 아래로 향하는 수직선으로, 명예, 성공, 예술적 재능과 관련됩니다.';

  @override
  String get palmEduSunLineTips =>
      '태양선이 선명하면 대중적 인정을 받을 가능성이 높습니다. 늦게 나타나는 경우도 있으니 꾸준한 노력이 중요합니다.';

  @override
  String get palmEduHealthLine => '건강선';

  @override
  String get palmEduHealthLineDesc =>
      '새끼손가락 아래에서 손목 방향으로 내려가는 선으로, 전반적 건강 상태를 나타냅니다.';

  @override
  String get palmEduHealthLineTips =>
      '건강선이 없는 것이 오히려 좋은 징조입니다. 선이 뚜렷하면 건강에 더 신경 쓸 필요가 있다는 의미일 수 있습니다.';

  @override
  String get palmEduMarriageLine => '결혼선';

  @override
  String get palmEduMarriageLineDesc =>
      '새끼손가락 아래, 감정선 위에 있는 짧은 수평선으로, 중요한 인연과 결혼 시기를 나타냅니다.';

  @override
  String get palmEduMarriageLineTips =>
      '결혼선의 수는 결혼 횟수가 아니라 깊은 인연의 수를 뜻합니다. 길고 선명한 선이 가장 중요한 인연입니다.';

  @override
  String get palmEduHandShape => '손 형태 분석';

  @override
  String get palmEduHandShapeTitle => '손바닥과 손가락 형태';

  @override
  String get palmEduHandShapeDesc =>
      '손바닥의 크기, 손가락 길이 비율, 마디 형태 등도 성격과 재능을 파악하는 데 중요한 요소입니다.';

  @override
  String get palmEduHandShapeTips =>
      '넓은 손바닥에 짧은 손가락은 실용적 성격, 좁은 손바닥에 긴 손가락은 분석적·학문적 성향을 나타냅니다. 손가락 마디가 굵으면 체계적 사고를 선호합니다.';

  @override
  String get palmEduTipTitle => '더 정확한 분석을 위해';

  @override
  String get palmEduTipDesc =>
      '양손을 함께 분석하면 더 정확합니다. 왼손은 타고난 성향을, 오른손은 현재 노력의 결과를 보여줍니다. 밝은 조명에서 손바닥을 가볍게 펴고 촬영하세요.';

  @override
  String get seasonNewYear => '새해 운세';

  @override
  String get seasonNewYearDesc => '새해를 맞아 올해의 사주를 확인해보세요';

  @override
  String get seasonSpring => '봄의 새 출발';

  @override
  String get seasonSpringDesc => '새로운 시작에 맞는 오늘의 운세를 확인해보세요';

  @override
  String get seasonSummer => '여름 손금 분석';

  @override
  String get seasonSummerDesc => '활기찬 여름, 손금으로 당신의 에너지를 읽어보세요';

  @override
  String get seasonAutumn => '가을 관상 분석';

  @override
  String get seasonAutumnDesc => '결실의 계절, 얼굴에 담긴 당신의 이야기를 읽어보세요';

  @override
  String get seasonYearEnd => '내년 운세 미리보기';

  @override
  String get seasonYearEndDesc => '한 해를 마무리하며 내년의 사주를 미리 확인해보세요';

  @override
  String get seasonTagSpring => '봄 추천';

  @override
  String get seasonTagSummer => '여름 추천';

  @override
  String get seasonTagAutumn => '가을 추천';

  @override
  String get seasonTagWinter => '겨울 추천';

  @override
  String get seasonTagEvent => '시즌 이벤트';

  @override
  String get referralTitle => '친구 초대';

  @override
  String get referralDesc => '친구를 초대하면 나와 친구 모두 크레딧 2개를 받아요!';

  @override
  String get referralMyCode => '내 코드';

  @override
  String get referralEnterCode => '친구의 추천 코드가 있나요?';

  @override
  String get referralApply => '적용';

  @override
  String referralShareText(String code) {
    return 'Fortella에서 AI 운세를 무료로 받아보세요! 추천 코드: $code\nhttps://fortella.app';
  }

  @override
  String referralCount(int count) {
    return '$count명의 친구가 초대를 수락했어요';
  }

  @override
  String referralSuccess(int credits) {
    return '추천 코드가 적용되었습니다! 크레딧 $credits개를 받았어요';
  }

  @override
  String get referralInvalidCode => '존재하지 않는 추천 코드입니다';

  @override
  String get referralOwnCode => '본인의 추천 코드는 사용할 수 없습니다';

  @override
  String get referralAlreadyUsed => '이미 추천 코드를 사용했습니다';

  @override
  String get referralAlreadyApplied => '추천 코드 적용 완료';

  @override
  String get referralError => '추천 코드 처리 중 오류가 발생했습니다';
}
