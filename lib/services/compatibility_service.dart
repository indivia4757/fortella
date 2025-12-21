import 'user_profile_service.dart';
import '../l10n/app_localizations.dart';

/// 두 사용자 간의 궁합을 계산하는 서비스
class CompatibilityService {
  /// 전체 궁합 점수 계산 (0-100)
  static CompatibilityResult calculateOverallScore(
    UserProfile profileA,
    UserProfile profileB, {
    AppLocalizations? l10n,
    String locale = 'ko',
  }) {
    final zodiacResult = calculateZodiacCompatibilityWithDetail(profileA, profileB, l10n: l10n, locale: locale);
    final chineseZodiacResult = calculateChineseZodiacCompatibilityWithDetail(profileA, profileB, l10n: l10n, locale: locale);
    final sajuResult = calculateSajuCompatibilityWithDetail(profileA, profileB, l10n: l10n, locale: locale);
    final ageResult = calculateAgeCompatibilityWithDetail(profileA, profileB, l10n: l10n, locale: locale);

    final totalScore = zodiacResult.score + chineseZodiacResult.score +
                       sajuResult.score + ageResult.score;

    return CompatibilityResult(
      totalScore: totalScore,
      zodiacScore: zodiacResult.score,
      chineseZodiacScore: chineseZodiacResult.score,
      sajuScore: sajuResult.score,
      ageScore: ageResult.score,
      zodiacDetail: zodiacResult.detail,
      chineseZodiacDetail: chineseZodiacResult.detail,
      sajuDetail: sajuResult.sajuDetail,
      ageDetail: ageResult.detail,
    );
  }

  /// 별자리 궁합 (25점 만점)
  static int calculateZodiacCompatibility(
    UserProfile profileA,
    UserProfile profileB,
  ) {
    final zodiacA = profileA.zodiacSign;
    final zodiacB = profileB.zodiacSign;

    if (zodiacA == null || zodiacB == null) return 15; // 정보 없으면 중간 점수

    final elementA = _getZodiacElement(zodiacA);
    final elementB = _getZodiacElement(zodiacB);

    // 같은 원소 - 최고 궁합
    if (elementA == elementB) return 25;

    // 상생 관계
    if (_isCompatibleElement(elementA, elementB)) return 20;

    // 상극 관계
    if (_isConflictingElement(elementA, elementB)) return 5;

    // 중립
    return 15;
  }

  /// 띠 궁합 (25점 만점)
  static int calculateChineseZodiacCompatibility(
    UserProfile profileA,
    UserProfile profileB,
  ) {
    final zodiacA = profileA.chineseZodiac;
    final zodiacB = profileB.chineseZodiac;

    if (zodiacA == null || zodiacB == null) return 15; // 정보 없으면 중간 점수

    // 삼합(三合) - 최고 궁합 (25점)
    if (_isSamhap(zodiacA, zodiacB)) return 25;

    // 육합(六合) - 좋은 궁합 (22점)
    if (_isYukhap(zodiacA, zodiacB)) return 22;

    // 상충(相沖) - 나쁜 궁합 (5점)
    if (_isSangchung(zodiacA, zodiacB)) return 5;

    // 중립 (15점)
    return 15;
  }

  /// 사주 궁합 (30점 만점)
  static int calculateSajuCompatibility(
    UserProfile profileA,
    UserProfile profileB,
  ) {
    final pillarsA = profileA.fourPillars;
    final pillarsB = profileB.fourPillars;

    if (pillarsA.isEmpty || pillarsB.isEmpty) return 15; // 정보 없으면 중간 점수

    int score = 0;

    // 일주(日柱) 궁합 - 가장 중요 (최대 12점)
    final dayPillarA = pillarsA['day'] ?? '';
    final dayPillarB = pillarsB['day'] ?? '';
    score += _calculatePillarCompatibility(dayPillarA, dayPillarB, weight: 12);

    // 년주(年柱) 궁합 (최대 6점)
    final yearPillarA = pillarsA['year'] ?? '';
    final yearPillarB = pillarsB['year'] ?? '';
    score += _calculatePillarCompatibility(yearPillarA, yearPillarB, weight: 6);

    // 월주(月柱) 궁합 (최대 6점)
    final monthPillarA = pillarsA['month'] ?? '';
    final monthPillarB = pillarsB['month'] ?? '';
    score += _calculatePillarCompatibility(monthPillarA, monthPillarB, weight: 6);

    // 시주(時柱) 궁합 (최대 6점)
    final hourPillarA = pillarsA['hour'] ?? '';
    final hourPillarB = pillarsB['hour'] ?? '';
    score += _calculatePillarCompatibility(hourPillarA, hourPillarB, weight: 6);

    return score;
  }

  /// 나이 궁합 (20점 만점)
  static int calculateAgeCompatibility(
    UserProfile profileA,
    UserProfile profileB,
  ) {
    final ageA = profileA.age;
    final ageB = profileB.age;

    if (ageA == null || ageB == null) return 10; // 정보 없으면 중간 점수

    final ageDiff = (ageA - ageB).abs();

    if (ageDiff <= 3) return 20;
    if (ageDiff <= 6) return 15;
    if (ageDiff <= 10) return 10;
    return 5;
  }

  // ===== 상세 정보 포함 계산 메서드 =====

  /// 별자리 궁합 (상세 정보 포함)
  static _ScoreWithDetail calculateZodiacCompatibilityWithDetail(
    UserProfile profileA,
    UserProfile profileB, {
    AppLocalizations? l10n,
    String locale = 'ko',
  }) {
    final zodiacA = profileA.zodiacSign;
    final zodiacB = profileB.zodiacSign;
    final zodiacADisplay = locale == 'ko' ? zodiacA : profileA.zodiacSignEnglish;
    final zodiacBDisplay = locale == 'ko' ? zodiacB : profileB.zodiacSignEnglish;

    if (zodiacA == null || zodiacB == null) {
      return _ScoreWithDetail(
        score: 15,
        detail: CompatibilityDetail(
          title: l10n?.zodiacCompatibilityTitle ?? '별자리 궁합',
          description: l10n?.zodiacDescNoInfo ?? '별자리 정보가 부족하여 정확한 분석이 어렵습니다.',
          myValue: zodiacADisplay ?? (l10n?.noInfo ?? '정보 없음'),
          partnerValue: zodiacBDisplay ?? (l10n?.noInfo ?? '정보 없음'),
          relationship: l10n?.relationCannotAnalyze ?? '분석 불가',
          isPositive: true,
        ),
      );
    }

    final elementA = _getZodiacElement(zodiacA);
    final elementB = _getZodiacElement(zodiacB);
    final elementNameA = _getLocalizedElementName(elementA, l10n);
    final elementNameB = _getLocalizedElementName(elementB, l10n);

    int score;
    String relationship;
    String description;
    bool isPositive;

    if (elementA == elementB) {
      score = 25;
      relationship = l10n?.relationSameElement ?? '같은 원소 (최고 궁합)';
      description = l10n?.zodiacDescSameElement(elementNameA) ??
          '두 분 모두 $elementNameA 원소로, 서로의 성격과 가치관이 잘 맞습니다. 깊은 유대감을 형성하고 서로를 본능적으로 이해할 수 있습니다.';
      isPositive = true;
    } else if (_isCompatibleElement(elementA, elementB)) {
      score = 20;
      relationship = l10n?.relationCompatible ?? '상생 관계';
      description = l10n?.zodiacDescCompatible(elementNameA, elementNameB) ??
          '$elementNameA와(과) $elementNameB는 서로를 보완하는 관계입니다. 서로의 장점을 살려주고 부족한 부분을 채워줄 수 있습니다.';
      isPositive = true;
    } else if (_isConflictingElement(elementA, elementB)) {
      score = 5;
      relationship = l10n?.relationConflicting ?? '상극 관계';
      description = l10n?.zodiacDescConflicting(elementNameA, elementNameB) ??
          '$elementNameA와(과) $elementNameB는 충돌할 수 있는 관계입니다. 서로 다른 성향으로 갈등이 생길 수 있지만, 노력하면 균형을 찾을 수 있습니다.';
      isPositive = false;
    } else {
      score = 15;
      relationship = l10n?.relationNeutral ?? '중립 관계';
      description = l10n?.zodiacDescNeutral(elementNameA, elementNameB) ??
          '$elementNameA와(과) $elementNameB는 무난한 관계입니다. 특별히 좋거나 나쁘지 않으며, 서로의 노력에 따라 관계가 발전할 수 있습니다.';
      isPositive = true;
    }

    return _ScoreWithDetail(
      score: score,
      detail: CompatibilityDetail(
        title: l10n?.zodiacCompatibilityTitle ?? '별자리 궁합',
        description: description,
        myValue: '$zodiacADisplay ($elementNameA)',
        partnerValue: '$zodiacBDisplay ($elementNameB)',
        relationship: relationship,
        isPositive: isPositive,
      ),
    );
  }

  /// 띠 궁합 (상세 정보 포함)
  static _ScoreWithDetail calculateChineseZodiacCompatibilityWithDetail(
    UserProfile profileA,
    UserProfile profileB, {
    AppLocalizations? l10n,
    String locale = 'ko',
  }) {
    final zodiacA = profileA.chineseZodiac;
    final zodiacB = profileB.chineseZodiac;
    final zodiacADisplay = locale == 'ko' ? zodiacA : profileA.chineseZodiacEnglish;
    final zodiacBDisplay = locale == 'ko' ? zodiacB : profileB.chineseZodiacEnglish;
    final suffix = l10n?.chineseZodiacSuffix ?? '띠';

    if (zodiacA == null || zodiacB == null) {
      return _ScoreWithDetail(
        score: 15,
        detail: CompatibilityDetail(
          title: l10n?.chineseZodiacCompatibilityTitle ?? '띠 궁합',
          description: l10n?.chineseZodiacDescNoInfo ?? '띠 정보가 부족하여 정확한 분석이 어렵습니다.',
          myValue: zodiacADisplay != null ? '$zodiacADisplay$suffix' : (l10n?.noInfo ?? '정보 없음'),
          partnerValue: zodiacBDisplay != null ? '$zodiacBDisplay$suffix' : (l10n?.noInfo ?? '정보 없음'),
          relationship: l10n?.relationCannotAnalyze ?? '분석 불가',
          isPositive: true,
        ),
      );
    }

    int score;
    String relationship;
    String description;
    bool isPositive;

    if (_isSamhap(zodiacA, zodiacB)) {
      score = 25;
      relationship = l10n?.chineseZodiacRelationSamhap ?? '삼합 (三合) - 최고 궁합';
      description = l10n?.chineseZodiacDescSamhap(zodiacADisplay ?? zodiacA, zodiacBDisplay ?? zodiacB) ??
          '${zodiacA}띠와 ${zodiacB}띠는 삼합 관계로 최고의 궁합입니다! 서로의 기운이 조화롭게 어우러져 큰 시너지를 발휘합니다. 함께하면 어떤 일이든 성공할 수 있는 황금 조합입니다.';
      isPositive = true;
    } else if (_isYukhap(zodiacA, zodiacB)) {
      score = 22;
      relationship = l10n?.chineseZodiacRelationYukhap ?? '육합 (六合) - 좋은 궁합';
      description = l10n?.chineseZodiacDescYukhap(zodiacADisplay ?? zodiacA, zodiacBDisplay ?? zodiacB) ??
          '${zodiacA}띠와 ${zodiacB}띠는 육합 관계로 매우 좋은 궁합입니다. 서로 끌리는 인연이며, 만나면 자연스럽게 가까워지는 관계입니다.';
      isPositive = true;
    } else if (_isSangchung(zodiacA, zodiacB)) {
      score = 5;
      relationship = l10n?.chineseZodiacRelationSangchung ?? '상충 (相沖) - 주의 필요';
      description = l10n?.chineseZodiacDescSangchung(zodiacADisplay ?? zodiacA, zodiacBDisplay ?? zodiacB) ??
          '${zodiacA}띠와 ${zodiacB}띠는 상충 관계로 충돌이 있을 수 있습니다. 서로 다른 기질로 갈등이 생길 수 있지만, 서로를 이해하고 배려하면 극복 가능합니다.';
      isPositive = false;
    } else {
      score = 15;
      relationship = l10n?.chineseZodiacRelationNormal ?? '일반 관계';
      description = l10n?.chineseZodiacDescNormal(zodiacADisplay ?? zodiacA, zodiacBDisplay ?? zodiacB) ??
          '${zodiacA}띠와 ${zodiacB}띠는 특별히 좋거나 나쁜 관계는 아닙니다. 서로의 노력에 따라 좋은 관계를 만들어갈 수 있습니다.';
      isPositive = true;
    }

    return _ScoreWithDetail(
      score: score,
      detail: CompatibilityDetail(
        title: l10n?.chineseZodiacCompatibilityTitle ?? '띠 궁합',
        description: description,
        myValue: '$zodiacADisplay$suffix',
        partnerValue: '$zodiacBDisplay$suffix',
        relationship: relationship,
        isPositive: isPositive,
      ),
    );
  }

  /// 사주 궁합 (상세 정보 포함)
  static _SajuScoreWithDetail calculateSajuCompatibilityWithDetail(
    UserProfile profileA,
    UserProfile profileB, {
    AppLocalizations? l10n,
    String locale = 'ko',
  }) {
    final pillarsA = profileA.fourPillars;
    final pillarsB = profileB.fourPillars;

    if (pillarsA.isEmpty || pillarsB.isEmpty) {
      return _SajuScoreWithDetail(
        score: 15,
        sajuDetail: SajuCompatibilityDetail(
          overallDescription: l10n?.sajuDescNoInfo ?? '사주 정보가 부족하여 정확한 분석이 어렵습니다.',
        ),
      );
    }

    // 기둥 이름 지역화
    final dayPillarName = l10n?.dayPillar ?? '일주';
    final yearPillarName = l10n?.yearPillar ?? '년주';
    final monthPillarName = l10n?.monthPillar ?? '월주';
    final hourPillarName = l10n?.hourPillar ?? '시주';

    // 중요도 설명 지역화
    final dayImportance = l10n?.pillarDayImportance ?? '일주는 자신의 본질과 배우자 운을 나타내는 가장 중요한 기둥입니다.';
    final yearImportance = l10n?.pillarYearImportance ?? '년주는 조상운과 어린 시절의 환경을 나타냅니다.';
    final monthImportance = l10n?.pillarMonthImportance ?? '월주는 부모운과 청년기의 운세를 나타냅니다.';
    final hourImportance = l10n?.pillarHourImportance ?? '시주는 자녀운과 말년의 운세를 나타냅니다.';

    // 일주(日柱) 궁합 - 가장 중요 (최대 12점)
    final dayPillarA = pillarsA['day'] ?? '';
    final dayPillarB = pillarsB['day'] ?? '';
    final dayResult = _calculatePillarCompatibilityWithDetail(
      dayPillarA, dayPillarB, dayPillarName, 12,
      importance: dayImportance,
      l10n: l10n,
    );

    // 년주(年柱) 궁합 (최대 6점)
    final yearPillarA = pillarsA['year'] ?? '';
    final yearPillarB = pillarsB['year'] ?? '';
    final yearResult = _calculatePillarCompatibilityWithDetail(
      yearPillarA, yearPillarB, yearPillarName, 6,
      importance: yearImportance,
      l10n: l10n,
    );

    // 월주(月柱) 궁합 (최대 6점)
    final monthPillarA = pillarsA['month'] ?? '';
    final monthPillarB = pillarsB['month'] ?? '';
    final monthResult = _calculatePillarCompatibilityWithDetail(
      monthPillarA, monthPillarB, monthPillarName, 6,
      importance: monthImportance,
      l10n: l10n,
    );

    // 시주(時柱) 궁합 (최대 6점)
    final hourPillarA = pillarsA['hour'] ?? '';
    final hourPillarB = pillarsB['hour'] ?? '';
    final hourResult = _calculatePillarCompatibilityWithDetail(
      hourPillarA, hourPillarB, hourPillarName, 6,
      importance: hourImportance,
      l10n: l10n,
    );

    final totalScore = dayResult.score + yearResult.score +
                       monthResult.score + hourResult.score;

    // 전체 분석 설명 생성
    String overallDescription;
    if (totalScore >= 25) {
      overallDescription = l10n?.sajuDescExcellent ??
          '사주 궁합이 매우 좋습니다! 특히 일주가 잘 맞아 배우자로서 천생연분입니다. 서로의 기운이 조화롭게 어우러져 행복한 가정을 이룰 수 있습니다.';
    } else if (totalScore >= 18) {
      overallDescription = l10n?.sajuDescGood ??
          '사주 궁합이 좋은 편입니다. 대체로 잘 맞는 부분이 많아 서로 노력하면 좋은 관계를 유지할 수 있습니다.';
    } else if (totalScore >= 12) {
      overallDescription = l10n?.sajuDescAverage ??
          '사주 궁합이 보통입니다. 잘 맞는 부분과 그렇지 않은 부분이 있어 서로의 차이를 인정하고 배려하는 것이 중요합니다.';
    } else {
      overallDescription = l10n?.sajuDescChallenging ??
          '사주적으로 도전적인 조합입니다. 하지만 사주는 참고일 뿐, 서로에 대한 사랑과 노력으로 충분히 극복할 수 있습니다.';
    }

    return _SajuScoreWithDetail(
      score: totalScore,
      sajuDetail: SajuCompatibilityDetail(
        yearPillar: yearResult.detail,
        monthPillar: monthResult.detail,
        dayPillar: dayResult.detail,
        hourPillar: hourResult.detail,
        overallDescription: overallDescription,
      ),
    );
  }

  /// 나이 궁합 (상세 정보 포함)
  static _ScoreWithDetail calculateAgeCompatibilityWithDetail(
    UserProfile profileA,
    UserProfile profileB, {
    AppLocalizations? l10n,
    String locale = 'ko',
  }) {
    final ageA = profileA.age;
    final ageB = profileB.age;

    if (ageA == null || ageB == null) {
      return _ScoreWithDetail(
        score: 10,
        detail: CompatibilityDetail(
          title: l10n?.ageCompatibilityTitle ?? '나이 궁합',
          description: l10n?.ageDescNoInfo ?? '나이 정보가 부족하여 정확한 분석이 어렵습니다.',
          myValue: ageA != null ? (l10n?.ageYearsOld(ageA) ?? '${ageA}세') : (l10n?.noInfo ?? '정보 없음'),
          partnerValue: ageB != null ? (l10n?.ageYearsOld(ageB) ?? '${ageB}세') : (l10n?.noInfo ?? '정보 없음'),
          relationship: l10n?.relationCannotAnalyze ?? '분석 불가',
          isPositive: true,
        ),
      );
    }

    final ageDiff = (ageA - ageB).abs();
    int score;
    String relationship;
    String description;
    bool isPositive;

    if (ageDiff <= 3) {
      score = 20;
      relationship = l10n?.ageRelationPeers ?? '또래 (최적)';
      description = l10n?.ageDescPeers(ageDiff) ??
          '$ageDiff살 차이로 비슷한 또래입니다. 같은 세대로서 문화와 가치관을 공유하기 쉽고, 대등한 관계를 형성할 수 있습니다.';
      isPositive = true;
    } else if (ageDiff <= 6) {
      score = 15;
      relationship = l10n?.ageRelationModerate ?? '적당한 차이';
      description = l10n?.ageDescModerate(ageDiff) ??
          '$ageDiff살 차이는 적당한 나이 차이입니다. 서로 다른 경험을 나눌 수 있으면서도 세대 차이가 크지 않습니다.';
      isPositive = true;
    } else if (ageDiff <= 10) {
      score = 10;
      relationship = l10n?.ageRelationSomeDiff ?? '다소 차이 있음';
      description = l10n?.ageDescSomeDiff(ageDiff) ??
          '$ageDiff살 차이가 있습니다. 세대 차이가 느껴질 수 있지만, 서로의 다른 시각이 관계에 새로움을 줄 수 있습니다.';
      isPositive = true;
    } else {
      score = 5;
      relationship = l10n?.ageRelationLargeDiff ?? '많은 차이';
      description = l10n?.ageDescLargeDiff(ageDiff) ??
          '$ageDiff살의 큰 나이 차이가 있습니다. 세대 간 가치관 차이가 있을 수 있지만, 서로 존중하고 이해하면 극복할 수 있습니다.';
      isPositive = false;
    }

    return _ScoreWithDetail(
      score: score,
      detail: CompatibilityDetail(
        title: l10n?.ageCompatibilityTitle ?? '나이 궁합',
        description: description,
        myValue: l10n?.ageYearsOld(ageA) ?? '${ageA}세',
        partnerValue: l10n?.ageYearsOld(ageB) ?? '${ageB}세',
        relationship: relationship,
        isPositive: isPositive,
      ),
    );
  }

  /// 사주 기둥별 궁합 계산 (상세 정보 포함)
  static _PillarScoreWithDetail _calculatePillarCompatibilityWithDetail(
    String pillarA,
    String pillarB,
    String pillarName,
    int maxWeight, {
    required String importance,
    AppLocalizations? l10n,
  }) {
    if (pillarA.length < 2 || pillarB.length < 2) {
      return _PillarScoreWithDetail(
        score: maxWeight ~/ 2,
        detail: PillarDetail(
          pillarName: pillarName,
          myPillar: pillarA.isEmpty ? (l10n?.noInfo ?? '정보 없음') : pillarA,
          partnerPillar: pillarB.isEmpty ? (l10n?.noInfo ?? '정보 없음') : pillarB,
          stemRelation: l10n?.relationCannotAnalyze ?? '분석 불가',
          branchRelation: l10n?.relationCannotAnalyze ?? '분석 불가',
          description: l10n?.pillarDescNoInfo(pillarName, importance) ?? '$pillarName 정보가 부족합니다. $importance',
          isPositive: true,
          score: maxWeight ~/ 2,
          maxScore: maxWeight,
        ),
      );
    }

    final stemA = pillarA[0];      // 천간
    final branchA = pillarA[1];    // 지지
    final stemB = pillarB[0];
    final branchB = pillarB[1];

    int stemScore = 0;
    int branchScore = 0;
    String stemRelation;
    String branchRelation;

    // 천간 관계 분석 (최대 50%)
    if (_isCheonganHap(stemA, stemB)) {
      stemScore = (maxWeight * 0.5).round();
      stemRelation = l10n?.stemRelationHap ?? '천간합 (天干合) - 서로 끌리는 관계';
    } else if (_isCheonganChung(stemA, stemB)) {
      stemScore = (maxWeight * 0.1).round();
      stemRelation = l10n?.stemRelationChung ?? '천간충 (天干沖) - 충돌 관계';
    } else {
      stemScore = (maxWeight * 0.25).round();
      stemRelation = l10n?.stemRelationNormal ?? '일반 관계';
    }

    // 지지 관계 분석 (최대 50%)
    if (_isJijiHap(branchA, branchB)) {
      branchScore = (maxWeight * 0.5).round();
      branchRelation = l10n?.branchRelationHap ?? '지지합 (地支合) - 조화로운 관계';
    } else if (_isJijiChung(branchA, branchB)) {
      branchScore = (maxWeight * 0.1).round();
      branchRelation = l10n?.branchRelationChung ?? '지지충 (地支沖) - 충돌 관계';
    } else {
      branchScore = (maxWeight * 0.25).round();
      branchRelation = l10n?.branchRelationNormal ?? '일반 관계';
    }

    final totalScore = stemScore + branchScore;
    final isPositive = totalScore >= (maxWeight * 0.5);

    String description;
    if (totalScore >= maxWeight * 0.8) {
      description = l10n?.pillarDescExcellent(pillarName, importance) ??
          '$pillarName가 매우 잘 맞습니다! 천간과 지지 모두 조화롭습니다. $importance';
    } else if (totalScore >= maxWeight * 0.5) {
      description = l10n?.pillarDescGood(pillarName, importance) ??
          '$pillarName가 괜찮은 편입니다. $importance';
    } else if (totalScore >= maxWeight * 0.3) {
      description = l10n?.pillarDescSomeConflict(pillarName, importance) ??
          '$pillarName에서 일부 충돌이 있습니다. $importance';
    } else {
      description = l10n?.pillarDescConflict(pillarName, importance) ??
          '$pillarName에서 충돌이 있어 주의가 필요합니다. 하지만 노력으로 극복 가능합니다. $importance';
    }

    return _PillarScoreWithDetail(
      score: totalScore,
      detail: PillarDetail(
        pillarName: pillarName,
        myPillar: pillarA,
        partnerPillar: pillarB,
        stemRelation: stemRelation,
        branchRelation: branchRelation,
        description: description,
        isPositive: isPositive,
        score: totalScore,
        maxScore: maxWeight,
      ),
    );
  }

  /// 원소 이름 반환 (다국어 지원)
  static String _getLocalizedElementName(String element, AppLocalizations? l10n) {
    switch (element) {
      case 'fire': return l10n?.elementFire ?? '불';
      case 'earth': return l10n?.elementEarth ?? '흙';
      case 'air': return l10n?.elementAir ?? '바람';
      case 'water': return l10n?.elementWater ?? '물';
      default: return l10n?.elementUnknown ?? '알 수 없음';
    }
  }

  // ===== Private Helper Methods =====

  /// 별자리의 원소 반환
  static String _getZodiacElement(String zodiac) {
    const fire = ['양자리', '사자자리', '사수자리'];
    const earth = ['황소자리', '처녀자리', '염소자리'];
    const air = ['쌍둥이자리', '천칭자리', '물병자리'];
    const water = ['게자리', '전갈자리', '물고기자리'];

    if (fire.contains(zodiac)) return 'fire';
    if (earth.contains(zodiac)) return 'earth';
    if (air.contains(zodiac)) return 'air';
    if (water.contains(zodiac)) return 'water';
    return 'unknown';
  }

  /// 상생 원소 관계 체크
  static bool _isCompatibleElement(String elementA, String elementB) {
    const compatiblePairs = {
      'fire': ['air'],      // 불 + 바람 = 상생
      'air': ['fire'],
      'earth': ['water'],   // 흙 + 물 = 상생
      'water': ['earth'],
    };
    return compatiblePairs[elementA]?.contains(elementB) ?? false;
  }

  /// 상극 원소 관계 체크
  static bool _isConflictingElement(String elementA, String elementB) {
    const conflictingPairs = {
      'fire': ['water'],    // 불 vs 물 = 상극
      'water': ['fire'],
      'earth': ['air'],     // 흙 vs 바람 = 상극
      'air': ['earth'],
    };
    return conflictingPairs[elementA]?.contains(elementB) ?? false;
  }

  /// 삼합(三合) 체크 - 최고 궁합
  static bool _isSamhap(String zodiacA, String zodiacB) {
    const samhapGroups = [
      ['쥐', '용', '원숭이'],
      ['소', '뱀', '닭'],
      ['호랑이', '말', '개'],
      ['토끼', '양', '돼지'],
    ];

    for (final group in samhapGroups) {
      if (group.contains(zodiacA) && group.contains(zodiacB)) {
        return true;
      }
    }
    return false;
  }

  /// 육합(六合) 체크 - 좋은 궁합
  static bool _isYukhap(String zodiacA, String zodiacB) {
    const yukhapPairs = [
      ['쥐', '소'],
      ['호랑이', '돼지'],
      ['토끼', '개'],
      ['용', '닭'],
      ['뱀', '원숭이'],
      ['말', '양'],
    ];

    for (final pair in yukhapPairs) {
      if ((pair[0] == zodiacA && pair[1] == zodiacB) ||
          (pair[1] == zodiacA && pair[0] == zodiacB)) {
        return true;
      }
    }
    return false;
  }

  /// 상충(相沖) 체크 - 나쁜 궁합
  static bool _isSangchung(String zodiacA, String zodiacB) {
    const sangchungPairs = [
      ['쥐', '말'],
      ['소', '양'],
      ['호랑이', '원숭이'],
      ['토끼', '닭'],
      ['용', '개'],
      ['뱀', '돼지'],
    ];

    for (final pair in sangchungPairs) {
      if ((pair[0] == zodiacA && pair[1] == zodiacB) ||
          (pair[1] == zodiacA && pair[0] == zodiacB)) {
        return true;
      }
    }
    return false;
  }

  /// 사주 기둥 궁합 계산
  static int _calculatePillarCompatibility(
    String pillarA,
    String pillarB, {
    required int weight,
  }) {
    if (pillarA.length < 2 || pillarB.length < 2) return weight ~/ 2;

    final stemA = pillarA[0];      // 천간
    final branchA = pillarA[1];    // 지지
    final stemB = pillarB[0];
    final branchB = pillarB[1];

    int score = 0;

    // 천간합 체크 (가중치의 50%)
    if (_isCheonganHap(stemA, stemB)) {
      score += (weight * 0.5).round();
    } else if (_isCheonganChung(stemA, stemB)) {
      score += (weight * 0.1).round();
    } else {
      score += (weight * 0.25).round();
    }

    // 지지합 체크 (가중치의 50%)
    if (_isJijiHap(branchA, branchB)) {
      score += (weight * 0.5).round();
    } else if (_isJijiChung(branchA, branchB)) {
      score += (weight * 0.1).round();
    } else {
      score += (weight * 0.25).round();
    }

    return score;
  }

  /// 천간합(天干合) 체크
  static bool _isCheonganHap(String stemA, String stemB) {
    const hapPairs = [
      ['갑', '기'],
      ['을', '경'],
      ['병', '신'],
      ['정', '임'],
      ['무', '계'],
    ];

    for (final pair in hapPairs) {
      if ((pair[0] == stemA && pair[1] == stemB) ||
          (pair[1] == stemA && pair[0] == stemB)) {
        return true;
      }
    }
    return false;
  }

  /// 천간충(天干沖) 체크
  static bool _isCheonganChung(String stemA, String stemB) {
    const chungPairs = [
      ['갑', '경'],
      ['을', '신'],
      ['병', '임'],
      ['정', '계'],
    ];

    for (final pair in chungPairs) {
      if ((pair[0] == stemA && pair[1] == stemB) ||
          (pair[1] == stemA && pair[0] == stemB)) {
        return true;
      }
    }
    return false;
  }

  /// 지지합(地支合) - 육합 체크
  static bool _isJijiHap(String branchA, String branchB) {
    const hapPairs = [
      ['자', '축'],
      ['인', '해'],
      ['묘', '술'],
      ['진', '유'],
      ['사', '신'],
      ['오', '미'],
    ];

    for (final pair in hapPairs) {
      if ((pair[0] == branchA && pair[1] == branchB) ||
          (pair[1] == branchA && pair[0] == branchB)) {
        return true;
      }
    }
    return false;
  }

  /// 지지충(地支沖) 체크
  static bool _isJijiChung(String branchA, String branchB) {
    const chungPairs = [
      ['자', '오'],
      ['축', '미'],
      ['인', '신'],
      ['묘', '유'],
      ['진', '술'],
      ['사', '해'],
    ];

    for (final pair in chungPairs) {
      if ((pair[0] == branchA && pair[1] == branchB) ||
          (pair[1] == branchA && pair[0] == branchB)) {
        return true;
      }
    }
    return false;
  }
}

/// 궁합 결과를 담는 클래스
class CompatibilityResult {
  final int totalScore;        // 총점 (0-100)
  final int zodiacScore;       // 별자리 점수 (0-25)
  final int chineseZodiacScore; // 띠 점수 (0-25)
  final int sajuScore;         // 사주 점수 (0-30)
  final int ageScore;          // 나이 점수 (0-20)

  // 상세 분석 정보
  final CompatibilityDetail? zodiacDetail;
  final CompatibilityDetail? chineseZodiacDetail;
  final SajuCompatibilityDetail? sajuDetail;
  final CompatibilityDetail? ageDetail;

  CompatibilityResult({
    required this.totalScore,
    required this.zodiacScore,
    required this.chineseZodiacScore,
    required this.sajuScore,
    required this.ageScore,
    this.zodiacDetail,
    this.chineseZodiacDetail,
    this.sajuDetail,
    this.ageDetail,
  });

  /// 궁합 등급 반환
  String get grade {
    if (totalScore >= 85) return '천생연분';
    if (totalScore >= 70) return '좋은 궁합';
    if (totalScore >= 50) return '보통';
    if (totalScore >= 30) return '노력 필요';
    return '상극';
  }

  /// 궁합 등급 (영어)
  String get gradeEnglish {
    if (totalScore >= 85) return 'Perfect Match';
    if (totalScore >= 70) return 'Great Match';
    if (totalScore >= 50) return 'Average';
    if (totalScore >= 30) return 'Needs Effort';
    return 'Not Compatible';
  }

  /// 궁합 등급 (중국어)
  String get gradeChinese {
    if (totalScore >= 85) return '天作之合';
    if (totalScore >= 70) return '良好姻缘';
    if (totalScore >= 50) return '普通';
    if (totalScore >= 30) return '需要努力';
    return '相克';
  }

  /// 로케일에 따른 등급 반환
  String getGradeByLocale(String locale) {
    switch (locale) {
      case 'en':
        return gradeEnglish;
      case 'zh':
        return gradeChinese;
      case 'ko':
      default:
        return grade;
    }
  }

  /// 별 개수 (5점 만점 스케일로 변환)
  double getStars(int score, int maxScore) {
    return (score / maxScore) * 5;
  }

  Map<String, dynamic> toJson() => {
    'totalScore': totalScore,
    'zodiacScore': zodiacScore,
    'chineseZodiacScore': chineseZodiacScore,
    'sajuScore': sajuScore,
    'ageScore': ageScore,
    'grade': grade,
    'zodiacDetail': zodiacDetail?.toJson(),
    'chineseZodiacDetail': chineseZodiacDetail?.toJson(),
    'sajuDetail': sajuDetail?.toJson(),
    'ageDetail': ageDetail?.toJson(),
  };
}

/// 궁합 상세 정보
class CompatibilityDetail {
  final String title;
  final String description;
  final String myValue;
  final String partnerValue;
  final String relationship; // 상생, 상극, 중립 등
  final bool isPositive;

  CompatibilityDetail({
    required this.title,
    required this.description,
    required this.myValue,
    required this.partnerValue,
    required this.relationship,
    required this.isPositive,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'myValue': myValue,
    'partnerValue': partnerValue,
    'relationship': relationship,
    'isPositive': isPositive,
  };
}

/// 사주 궁합 상세 정보
class SajuCompatibilityDetail {
  final PillarDetail? yearPillar;  // 년주
  final PillarDetail? monthPillar; // 월주
  final PillarDetail? dayPillar;   // 일주
  final PillarDetail? hourPillar;  // 시주
  final String overallDescription;

  SajuCompatibilityDetail({
    this.yearPillar,
    this.monthPillar,
    this.dayPillar,
    this.hourPillar,
    required this.overallDescription,
  });

  Map<String, dynamic> toJson() => {
    'yearPillar': yearPillar?.toJson(),
    'monthPillar': monthPillar?.toJson(),
    'dayPillar': dayPillar?.toJson(),
    'hourPillar': hourPillar?.toJson(),
    'overallDescription': overallDescription,
  };
}

/// 사주 기둥 상세 정보
class PillarDetail {
  final String pillarName;      // 년주, 월주, 일주, 시주
  final String myPillar;        // 내 기둥 (예: 갑자)
  final String partnerPillar;   // 상대 기둥
  final String stemRelation;    // 천간 관계
  final String branchRelation;  // 지지 관계
  final String description;     // 설명
  final bool isPositive;
  final int score;
  final int maxScore;

  PillarDetail({
    required this.pillarName,
    required this.myPillar,
    required this.partnerPillar,
    required this.stemRelation,
    required this.branchRelation,
    required this.description,
    required this.isPositive,
    required this.score,
    required this.maxScore,
  });

  Map<String, dynamic> toJson() => {
    'pillarName': pillarName,
    'myPillar': myPillar,
    'partnerPillar': partnerPillar,
    'stemRelation': stemRelation,
    'branchRelation': branchRelation,
    'description': description,
    'isPositive': isPositive,
    'score': score,
    'maxScore': maxScore,
  };
}

// ===== 내부 헬퍼 클래스 =====

class _ScoreWithDetail {
  final int score;
  final CompatibilityDetail detail;

  _ScoreWithDetail({required this.score, required this.detail});
}

class _SajuScoreWithDetail {
  final int score;
  final SajuCompatibilityDetail sajuDetail;

  _SajuScoreWithDetail({required this.score, required this.sajuDetail});
}

class _PillarScoreWithDetail {
  final int score;
  final PillarDetail detail;

  _PillarScoreWithDetail({required this.score, required this.detail});
}