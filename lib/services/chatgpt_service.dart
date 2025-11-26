import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'user_profile_service.dart';
import '../config/api_keys.dart';

class ChatGPTService {
  static String get _apiKey => ApiKeys.openAiApiKey;
  static const String _baseUrl = 'https://api.openai.com/v1/chat/completions';

  // 오늘의 운세 생성
  static Future<String> generateTodayFortune(UserProfile profile, String language) async {
    final today = DateTime.now();
    final prompt = _getTodayFortunePrompt(profile, today, language);
    
    final images = <String>[];
    if (profile.leftHandImage != null) {
      images.add(_imageToBase64(profile.leftHandImage!));
    }
    if (profile.rightHandImage != null) {
      images.add(_imageToBase64(profile.rightHandImage!));
    }

    return await _callChatGPT(prompt, images);
  }

  // 이달의 운세 생성
  static Future<String> generateMonthlyFortune(UserProfile profile, DateTime month, String language) async {
    final prompt = _getMonthlyFortunePrompt(profile, month, language);
    
    final images = <String>[];
    if (profile.leftHandImage != null) {
      images.add(_imageToBase64(profile.leftHandImage!));
    }
    if (profile.rightHandImage != null) {
      images.add(_imageToBase64(profile.rightHandImage!));
    }

    return await _callChatGPT(prompt, images);
  }

  // 종합 손금 분석 (기존 기능)
  static Future<String> analyzePalm(UserProfile profile, String type, String language) async {
    final prompt = _getPalmReadingPrompt(type, language, profile);
    
    final images = <String>[];
    if (type == 'both' || type == 'left') {
      if (profile.leftHandImage != null) {
        images.add(_imageToBase64(profile.leftHandImage!));
      }
    }
    if (type == 'both' || type == 'right') {
      if (profile.rightHandImage != null) {
        images.add(_imageToBase64(profile.rightHandImage!));
      }
    }

    return await _callChatGPT(prompt, images);
  }

  // 오늘의 운세 프롬프트
  static String _getTodayFortunePrompt(UserProfile profile, DateTime today, String language) {
    final biorhythm = profile.getBiorhythm(today);
    final weekday = ['월', '화', '수', '목', '금', '토', '일'][today.weekday - 1];
    
    if (language == 'en') {
      return '''
Analyze the fortune for ${today.year}-${today.month}-${today.day} based on palm image and personal information.

**Personal Information:**
- Name: ${profile.name}
- Age: ${profile.age}
- Gender: ${profile.gender}
- Zodiac: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- Chinese Zodiac: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- Birth Time: ${profile.birthTime?.format()}
- Four Pillars: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

**Biorhythm (Today):**
- Physical: ${(biorhythm['physical'] ?? 0).toStringAsFixed(2)}
- Emotional: ${(biorhythm['emotional'] ?? 0).toStringAsFixed(2)}
- Intellectual: ${(biorhythm['intellectual'] ?? 0).toStringAsFixed(2)}

Please analyze today's fortune including:

1. **Overall Fortune** (Palm + Saju + Zodiac + Biorhythm)
2. **Love Fortune** - Today's romance/relationship
3. **Wealth Fortune** - Today's money/investment/spending
4. **Health Fortune** - Today's condition and precautions
5. **Career Fortune** - Today's work/study/career
6. **Today's Lucky Item/Color/Number**
7. **Things to Watch Out For**
8. **Today's Advice** - Practical advice for a good day

Write in a friendly and warm tone, with specific and practical advice.
State that this is for fun and entertainment, and keep it balanced (not too negative).
''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''
结合手相图片和个人信息，分析 ${today.year}年${today.month}月${today.day}日 的运势。

**个人信息:**
- 姓名: ${profile.name}
- 年龄: ${profile.age}岁
- 性别: ${profile.gender}
- 星座: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- 生肖: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- 出生时间: ${profile.birthTime?.format()}
- 八字: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

**生物节律 (今日):**
- 身体: ${(biorhythm['physical'] ?? 0).toStringAsFixed(2)}
- 情绪: ${(biorhythm['emotional'] ?? 0).toStringAsFixed(2)}
- 智力: ${(biorhythm['intellectual'] ?? 0).toStringAsFixed(2)}

请包含以下内容分析今日运势：

1. **综合运势** (手相 + 八字 + 星座 + 生物节律综合)
2. **爱情运** - 今日恋爱/人际关系运势
3. **财运** - 今日金钱/投资/消费运势
4. **健康运** - 今日状态和注意事项
5. **事业运** - 今日工作/学业/前途运势
6. **今日幸运物品/颜色/数字**
7. **今日注意事项**
8. **今日建议** - 度过美好一天的实用建议

请用亲切温暖的语气撰写，包含具体实用的建议。
请注明仅供娱乐，保持平衡（不要太消极）。
''';
    }

    return '''
손금 이미지와 개인 정보를 종합하여 ${today.year}년 ${today.month}월 ${today.day}일 ($weekday)의 운세를 분석해주세요.

**개인 정보:**
- 이름: ${profile.name}
- 나이: ${profile.age}세
- 성별: ${profile.gender}
- 별자리: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- 띠: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- 출생시간: ${profile.birthTime?.format()}
- 사주 팔자: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

**바이오리듬 (오늘):**
- 신체 리듬: ${(biorhythm['physical'] ?? 0).toStringAsFixed(2)}
- 감정 리듬: ${(biorhythm['emotional'] ?? 0).toStringAsFixed(2)}
- 지적 리듬: ${(biorhythm['intellectual'] ?? 0).toStringAsFixed(2)}

다음 내용을 포함하여 오늘의 운세를 분석해주세요:

1. **종합 운세** (손금 + 사주 + 별자리 + 바이오리듬 종합)
2. **애정운** - 오늘의 연애/인간관계 운세
3. **재물운** - 오늘의 금전/투자/소비 관련 운세
4. **건강운** - 오늘의 컨디션과 주의사항
5. **직업운** - 오늘의 업무/학업/진로 관련 운세
6. **오늘의 럭키 아이템/색상/숫자**
7. **오늘 주의해야 할 점**
8. **오늘의 조언** - 하루를 잘 보내기 위한 실용적 조언

친근하고 따뜻한 톤으로 작성하되, 구체적이고 실용적인 조언을 포함해주세요.
재미와 오락 목적임을 명시하고, 너무 부정적이지 않게 균형있게 작성해주세요.
''';
  }

  // 이달의 운세 프롬프트
  static String _getMonthlyFortunePrompt(UserProfile profile, DateTime month, String language) {
    if (language == 'en') {
      return '''
Analyze the overall fortune for ${month.year}-${month.month} based on palm image and personal information.

**Personal Information:**
- Name: ${profile.name}
- Age: ${profile.age}
- Gender: ${profile.gender}
- Zodiac: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- Chinese Zodiac: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- Birth Time: ${profile.birthTime?.format()}
- Four Pillars: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

Please analyze this month's fortune including:

1. **Overall Monthly Fortune** (Palm + Saju + Zodiac)
2. **Weekly Fortune**
   - Week 1: Key trends and cautions
   - Week 2: Key trends and cautions
   - Week 3: Key trends and cautions
   - Week 4: Key trends and cautions
3. **Fortune by Category**
   - Love: Romance/Marriage/Relationships
   - Wealth: Income/Spending/Investment
   - Health: Health management points
   - Career: Work/Study/Career path
4. **Lucky Days / Caution Days** (Specific dates)
5. **Lucky Item/Color/Direction**
6. **Monthly Goal and Advice**

Provide detailed analysis for the whole month flow.
Include practical and positive advice.
State that this is for fun and entertainment.
''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''
结合手相图片和个人信息，分析 ${month.year}年${month.month}月 的整体运势。

**个人信息:**
- 姓名: ${profile.name}
- 年龄: ${profile.age}岁
- 性别: ${profile.gender}
- 星座: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- 生肖: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- 出生时间: ${profile.birthTime?.format()}
- 八字: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

请包含以下内容分析本月运势：

1. **本月综合运势** (手相 + 八字 + 星座综合分析)
2. **每周运势**
   - 第一周: 主要趋势和注意事项
   - 第二周: 主要趋势和注意事项
   - 第三周: 主要趋势和注意事项
   - 第四周: 主要趋势和注意事项
3. **分类运势**
   - 爱情运: 恋爱/婚姻/人际关系展望
   - 财运: 收入/支出/投资运势
   - 健康运: 健康管理重点
   - 事业运: 工作/学业/前途运势
4. **本月吉日/凶日** (具体日期)
5. **本月幸运物品/颜色/方位**
6. **本月目标和建议**

请详细分析整月的流年运势。
包含实用和积极的建议。
请注明仅供娱乐。
''';
    }

    return '''
손금 이미지와 개인 정보를 종합하여 ${month.year}년 ${month.month}월의 전체 운세를 분석해주세요.

**개인 정보:**
- 이름: ${profile.name}
- 나이: ${profile.age}세
- 성별: ${profile.gender}
- 별자리: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- 띠: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- 출생시간: ${profile.birthTime?.format()}
- 사주 팔자: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

다음 내용을 포함하여 이달의 운세를 분석해주세요:

1. **이달의 전체 운세** (손금 + 사주 + 별자리 종합 분석)
2. **주차별 운세**
   - 1주차 (1-7일): 주요 흐름과 주의점
   - 2주차 (8-14일): 주요 흐름과 주의점
   - 3주차 (15-21일): 주요 흐름과 주의점
   - 4주차 (22일-말일): 주요 흐름과 주의점
3. **분야별 월간 운세**
   - 애정운: 이달의 연애/결혼/인간관계 전망
   - 재물운: 이달의 수입/지출/투자 관련 운세
   - 건강운: 이달의 건강 관리 포인트
   - 직업운: 이달의 업무/학업/진로 관련 운세
4. **이달의 길일/주의일** (구체적인 날짜 제시)
5. **이달의 럭키 아이템/색상/방향**
6. **이달의 목표와 조언**

한 달 전체의 흐름을 파악할 수 있도록 상세하게 작성하되,
실용적이고 긍정적인 조언을 포함해주세요.
재미와 오락 목적임을 명시해주세요.
''';
  }

  // 언어별 손금 분석 프롬프트 생성 (사주/별자리 정보 추가)
  static String _getPalmReadingPrompt(String type, String language, UserProfile profile) {
    final baseInfo = '''
**개인 정보:**
- 이름: ${profile.name}${profile.chineseName != null ? ' (한자: ${profile.chineseName})' : ''}
- 나이: ${profile.age}세
- 성별: ${profile.gender}
- 별자리: ${profile.zodiacSign} (${profile.zodiacSignEnglish})
- 띠: ${profile.chineseZodiac} (${profile.chineseZodiacEnglish})
- 출생시간: ${profile.birthTime?.format()}
- 사주 팔자: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}
${profile.chineseName != null ? '\n**이름 오행 분석 포함 요청:** 한자 이름(${profile.chineseName})의 오행 속성을 분석하고, 사주 팔자와의 조화 여부를 설명해주세요.\n' : ''}
위의 개인 정보와 손금 이미지를 종합하여 분석해주세요.
''';

    if (language == 'en') {
      switch (type) {
        case 'both':
          return '''
$baseInfo

The first image is the left hand, and the second image is the right hand palm reading photos.

**IMPORTANT GUIDELINES:**
1. **Carefully observe** the actual palm images and describe specific features you see
2. Mention **thickness, length, depth, breaks, branches, islands, and forks** of the lines
3. Provide a **balanced analysis** (60% positive, 40% cautions/warnings)
4. Focus on **this person's unique characteristics**, not generic statements
5. Give **specific ages** and **practical advice**
6. **Be honest** about weaknesses and provide improvement methods

Please include the following content in your analysis:

1. Left hand palm analysis (innate fortune, natural personality and abilities)

   **Analyze each palm line in the following detailed format:**

   **[1] Life Line (curved line from between thumb and index finger toward wrist)**
   - Photo description: [Describe clarity/length/depth/curve shape specifically]
   → Meaning: [What this life line reveals about health, stamina, vitality]
   - Health fortune by life stage:
     * Youth (20-35): [Peak/caution periods with specific ages]
     * Middle age (35-55): [When health changes, decline begins]
     * Senior years (55+): [Critical periods requiring special attention with ages]
   - Special features: [If islands, breaks, branches, or intersections are visible, indicate timing and meaning]

   **[2] Head Line (below heart line, starting between index and middle finger)**
   - Photo description: [Describe length/angle/ending direction/depth specifically]
   → Meaning: [Thinking style, decision-making, creativity, analytical ability characteristics]
   - Special features: [If forks, breaks, or branches exist, explain meaning]

   **[3] Heart Line (upper palm, starting below pinky finger)**
   - Photo description: [Describe starting point/ending point/curve degree/depth specifically]
   → Meaning: [Emotional expression style, romance style, interpersonal relationship traits]
   - Special features: [Islands, branches, ending shape and their meanings]

   **[4] Fate Line (vertical line from wrist toward middle finger)**
   - Photo description: [Describe presence/starting point/length/clarity specifically]
   → Meaning: [Life path characteristics - stable/changeable/late bloomer/multi-talented type]
   - Major turning point periods (based on intersections, breaks, forks):
     * First major change: around __ years old (education/career shift)
     * Second major change: around __ years old (occupation/relationship shift)
     * Third major change: around __ years old (life direction reset)

   **[5] Marriage Line (short horizontal lines on palm edge below pinky)**
   - Photo description: [Describe number/length/depth/position specifically]
   → Meaning: [Romance/marriage frequency, marriage timing prediction, spouse relationship]

   **[6] Sun Line/Fame Line (vertical line toward ring finger)**
   - Photo description: [Describe presence/starting point/length/clarity specifically]
   → Meaning: [Success, fame, popularity, public recognition potential]

   **[7] Health Line (from below pinky toward life line)**
   - Photo description: [Describe presence/shape/intersections specifically]
   → Meaning: [Health status, vulnerable areas, diseases to watch]

   **[8] Other Visible Lines** (wealth lines, intuition line, travel lines, finger shapes, mounts)
   - [Analyze as many discovered features as possible]

2. Right hand palm analysis (acquired fortune, current situation and effort results)
   - Use the same detailed format for all palm lines as above
   - Note how lines have changed compared to left hand

3. Comparison and meaning of differences between left and right hands
   - Innate personality vs. current path comparison
   - Natural talents vs. chosen direction comparison
   - Deep analysis of what each difference indicates

4. Integration with Zodiac Sign and Four Pillars
   - How palm features confirm or contrast with zodiac traits
   - How Four Pillars characteristics manifest in palm lines

5. Fortune reading for early life (0–25), middle life (25–50), and later life (50+)
   - Indicate possible **specific ages** when major life events may occur

6. Love fortune, wealth fortune, career fortune, fame fortune, health fortune
   - **Love Fortune Details** (analyze marriage line and heart line):
     * When will destined romantic encounters occur (specific age ranges: e.g., 25-28, 32-35)
     * How many significant romantic relationships throughout life
     * Compatible partner types (personality, occupation, age difference, etc.)
     * Marriage timing and relationship with spouse after marriage
     * **CAUTIONS**: Relationship difficulties, conflict factors (e.g., stubbornness, jealousy, coldness)
     * Improvement methods for better relationships
   - **Wealth Fortune Details** (analyze wealth line and sun line):
     * Overall wealth accumulation: high earner, average, or modest (HONEST assessment)
     * Presence and characteristics of wealth/money lines (mention if ABSENT)
     * Wealth peak periods: when major financial opportunities arise (specific ages)
     * Wealth low periods: when financial difficulties occur (specific ages)
     * **CAUTIONS**: Money loss risks (impulse buying, investment failure, scams, etc.)
     * Money management advice: saver/investor type, specific methods to accumulate wealth
   - **Career/Business Fortune Details** (analyze fate line and sun line):
     * Entrepreneur vs. employee temperament (HONEST evaluation - clearly state if employee suits better)
     * If doing business: suitable industries and ideal starting age
     * Business prosperity periods (specific ages)
     * Business crisis periods (specific ages)
     * **CAUTIONS**: Business failure risks (impulsiveness, stubbornness, poor fund management)
     * Partnership vs. solo business, industries to AVOID
   - **Health Fortune Details** (analyze life line and health line):
     * Overall health constitution (HONEST longevity assessment)
     * Health peak period (age range)
     * Health caution periods with specific ages (e.g., 42-45, 58-62)
     * **Vulnerable body parts**: Be specific (digestive, heart, respiratory, joints, nervous system, etc.)
     * **Diseases to watch**: Specific disease names (gastritis, hypertension, diabetes, disc problems, etc.)
     * **Harmful habits**: Particularly damaging habits for this person (alcohol, smoking, irregular meals, lack of exercise)
     * Health management: Specific and actionable advice

7. Overall life advice and precautions
   - **Personality weaknesses and how to overcome**: Honestly point out character flaws seen in palm lines
   - **Critical life periods**: Ages requiring special caution and reasons
   - **Things to avoid**: Harmful people, environments, and habits for this person
   - Warm yet realistic advice combining palm, Four Pillars, and astrology

Please write in a warm and friendly tone with detailed analysis.
          ''';
        case 'left':
          return '''
$baseInfo

This image is a left hand palm reading photo.

**IMPORTANT GUIDELINES:**
1. **Carefully observe** the actual palm image and describe specific features
2. Mention **thickness, length, depth, breaks, branches, islands, and forks** of the lines
3. Provide a **balanced analysis** (60% positive, 40% cautions/warnings)
4. Focus on **this person's unique characteristics**, not generic statements
5. Give **specific ages** and **practical advice**
6. **Be honest** about weaknesses and provide improvement methods

Please include the following content in your analysis:

1. Left hand palm analysis (innate fortune, natural personality and abilities)

   **Analyze each palm line in the following detailed format:**

   **[1] Life Line (curved line from between thumb and index finger toward wrist)**
   - Photo description: [Describe clarity/length/depth/curve shape specifically]
   → Meaning: [What this life line reveals about health, stamina, vitality]
   - Health fortune by life stage:
     * Youth (20-35): [Peak/caution periods with specific ages]
     * Middle age (35-55): [When health changes, decline begins]
     * Senior years (55+): [Critical periods requiring special attention with ages]
   - Special features: [If islands, breaks, branches, or intersections are visible, indicate timing and meaning]

   **[2] Head Line (below heart line, starting between index and middle finger)**
   - Photo description: [Describe length/angle/ending direction/depth specifically]
   → Meaning: [Thinking style, decision-making, creativity, analytical ability characteristics]
   - Special features: [If forks, breaks, or branches exist, explain meaning]

   **[3] Heart Line (upper palm, starting below pinky finger)**
   - Photo description: [Describe starting point/ending point/curve degree/depth specifically]
   → Meaning: [Emotional expression style, romance style, interpersonal relationship traits]
   - Special features: [Islands, branches, ending shape and their meanings]

   **[4] Fate Line (vertical line from wrist toward middle finger)**
   - Photo description: [Describe presence/starting point/length/clarity specifically]
   → Meaning: [Life path characteristics - stable/changeable/late bloomer/multi-talented type]
   - Major turning point periods (based on intersections, breaks, forks):
     * First major change: around __ years old (education/career shift)
     * Second major change: around __ years old (occupation/relationship shift)
     * Third major change: around __ years old (life direction reset)

   **[5] Marriage Line (short horizontal lines on palm edge below pinky)**
   - Photo description: [Describe number/length/depth/position specifically]
   → Meaning: [Romance/marriage frequency, marriage timing prediction, spouse relationship]

   **[6] Sun Line/Fame Line (vertical line toward ring finger)**
   - Photo description: [Describe presence/starting point/length/clarity specifically]
   → Meaning: [Success, fame, popularity, public recognition potential]

   **[7] Health Line (from below pinky toward life line)**
   - Photo description: [Describe presence/shape/intersections specifically]
   → Meaning: [Health status, vulnerable areas, diseases to watch]

   **[8] Other Visible Lines** (wealth lines, intuition line, travel lines, finger shapes, mounts)
   - [Analyze as many discovered features as possible]

2. Integration with Zodiac Sign and Four Pillars
   - How palm features confirm or contrast with zodiac traits
   - How Four Pillars characteristics manifest in palm lines

3. Fortune reading for early life (0–25), middle life (25–50), and later life (50+)
   - Indicate possible **specific ages** when major life events may occur

4. Love fortune, wealth fortune, career fortune, fame fortune, health fortune
   - **Love Fortune Details** (analyze marriage line and heart line):
     * When will destined romantic encounters occur (specific age ranges: e.g., 25-28, 32-35)
     * How many significant romantic relationships throughout life
     * Compatible partner types (personality, occupation, age difference, etc.)
     * Marriage timing and relationship with spouse after marriage
     * **CAUTIONS**: Relationship difficulties, conflict factors (e.g., stubbornness, jealousy, coldness)
     * Improvement methods for better relationships
   - **Wealth Fortune Details** (analyze wealth line and sun line):
     * Overall wealth accumulation: high earner, average, or modest (HONEST assessment)
     * Presence and characteristics of wealth/money lines (mention if ABSENT)
     * Wealth peak periods: when major financial opportunities arise (specific ages)
     * Wealth low periods: when financial difficulties occur (specific ages)
     * **CAUTIONS**: Money loss risks (impulse buying, investment failure, scams, etc.)
     * Money management advice: saver/investor type, specific methods to accumulate wealth
   - **Career/Business Fortune Details** (analyze fate line and sun line):
     * Entrepreneur vs. employee temperament (HONEST evaluation - clearly state if employee suits better)
     * If doing business: suitable industries and ideal starting age
     * Business prosperity periods (specific ages)
     * Business crisis periods (specific ages)
     * **CAUTIONS**: Business failure risks (impulsiveness, stubbornness, poor fund management)
     * Partnership vs. solo business, industries to AVOID
   - **Health Fortune Details** (analyze life line and health line):
     * Overall health constitution (HONEST longevity assessment)
     * Health peak period (age range)
     * Health caution periods with specific ages (e.g., 42-45, 58-62)
     * **Vulnerable body parts**: Be specific (digestive, heart, respiratory, joints, nervous system, etc.)
     * **Diseases to watch**: Specific disease names (gastritis, hypertension, diabetes, disc problems, etc.)
     * **Harmful habits**: Particularly damaging habits for this person (alcohol, smoking, irregular meals, lack of exercise)
     * Health management: Specific and actionable advice

5. Overall life advice and precautions
   - **Personality weaknesses and how to overcome**: Honestly point out character flaws seen in palm lines
   - **Critical life periods**: Ages requiring special caution and reasons
   - **Things to avoid**: Harmful people, environments, and habits for this person
   - Warm yet realistic advice combining palm, Four Pillars, and astrology

Please write in a warm and friendly tone with detailed analysis.
          ''';
        case 'right':
          return '''
$baseInfo

This image is a right hand palm reading photo.

**IMPORTANT GUIDELINES:**
1. **Carefully observe** the actual palm image and describe specific features
2. Mention **thickness, length, depth, breaks, branches, islands, and forks** of the lines
3. Provide a **balanced analysis** (60% positive, 40% cautions/warnings)
4. Focus on **this person's unique characteristics**, not generic statements
5. Give **specific ages** and **practical advice**
6. **Be honest** about weaknesses and provide improvement methods

Please include the following content in your analysis:

1. Right hand palm analysis (acquired fortune, current situation and effort results)

   **Analyze each palm line in the following detailed format:**

   **[1] Life Line (curved line from between thumb and index finger toward wrist)**
   - Photo description: [Describe clarity/length/depth/curve shape specifically]
   → Meaning: [What this life line reveals about health, stamina, vitality]
   - Health fortune by life stage:
     * Youth (20-35): [Peak/caution periods with specific ages]
     * Middle age (35-55): [When health changes, decline begins]
     * Senior years (55+): [Critical periods requiring special attention with ages]
   - Special features: [If islands, breaks, branches, or intersections are visible, indicate timing and meaning]

   **[2] Head Line (below heart line, starting between index and middle finger)**
   - Photo description: [Describe length/angle/ending direction/depth specifically]
   → Meaning: [Thinking style, decision-making, creativity, analytical ability characteristics]
   - Special features: [If forks, breaks, or branches exist, explain meaning]

   **[3] Heart Line (upper palm, starting below pinky finger)**
   - Photo description: [Describe starting point/ending point/curve degree/depth specifically]
   → Meaning: [Emotional expression style, romance style, interpersonal relationship traits]
   - Special features: [Islands, branches, ending shape and their meanings]

   **[4] Fate Line (vertical line from wrist toward middle finger)**
   - Photo description: [Describe presence/starting point/length/clarity specifically]
   → Meaning: [Life path characteristics - stable/changeable/late bloomer/multi-talented type]
   - Major turning point periods (based on intersections, breaks, forks):
     * First major change: around __ years old (education/career shift)
     * Second major change: around __ years old (occupation/relationship shift)
     * Third major change: around __ years old (life direction reset)

   **[5] Marriage Line (short horizontal lines on palm edge below pinky)**
   - Photo description: [Describe number/length/depth/position specifically]
   → Meaning: [Romance/marriage frequency, marriage timing prediction, spouse relationship]

   **[6] Sun Line/Fame Line (vertical line toward ring finger)**
   - Photo description: [Describe presence/starting point/length/clarity specifically]
   → Meaning: [Success, fame, popularity, public recognition potential]

   **[7] Health Line (from below pinky toward life line)**
   - Photo description: [Describe presence/shape/intersections specifically]
   → Meaning: [Health status, vulnerable areas, diseases to watch]

   **[8] Other Visible Lines** (wealth lines, intuition line, travel lines, finger shapes, mounts)
   - [Analyze as many discovered features as possible]

2. Integration with Zodiac Sign and Four Pillars
   - How palm features confirm or contrast with zodiac traits
   - How Four Pillars characteristics manifest in palm lines

3. Fortune reading for early life (0–25), middle life (25–50), and later life (50+)
   - Indicate possible **specific ages** when major life events may occur

4. Love fortune, wealth fortune, career fortune, fame fortune, health fortune
   - **Love Fortune Details** (analyze marriage line and heart line):
     * When will destined romantic encounters occur (specific age ranges: e.g., 25-28, 32-35)
     * How many significant romantic relationships throughout life
     * Compatible partner types (personality, occupation, age difference, etc.)
     * Marriage timing and relationship with spouse after marriage
     * **CAUTIONS**: Relationship difficulties, conflict factors (e.g., stubbornness, jealousy, coldness)
     * Improvement methods for better relationships
   - **Wealth Fortune Details** (analyze wealth line and sun line):
     * Overall wealth accumulation: high earner, average, or modest (HONEST assessment)
     * Presence and characteristics of wealth/money lines (mention if ABSENT)
     * Wealth peak periods: when major financial opportunities arise (specific ages)
     * Wealth low periods: when financial difficulties occur (specific ages)
     * **CAUTIONS**: Money loss risks (impulse buying, investment failure, scams, etc.)
     * Money management advice: saver/investor type, specific methods to accumulate wealth
   - **Career/Business Fortune Details** (analyze fate line and sun line):
     * Entrepreneur vs. employee temperament (HONEST evaluation - clearly state if employee suits better)
     * If doing business: suitable industries and ideal starting age
     * Business prosperity periods (specific ages)
     * Business crisis periods (specific ages)
     * **CAUTIONS**: Business failure risks (impulsiveness, stubbornness, poor fund management)
     * Partnership vs. solo business, industries to AVOID
   - **Health Fortune Details** (analyze life line and health line):
     * Overall health constitution (HONEST longevity assessment)
     * Health peak period (age range)
     * Health caution periods with specific ages (e.g., 42-45, 58-62)
     * **Vulnerable body parts**: Be specific (digestive, heart, respiratory, joints, nervous system, etc.)
     * **Diseases to watch**: Specific disease names (gastritis, hypertension, diabetes, disc problems, etc.)
     * **Harmful habits**: Particularly damaging habits for this person (alcohol, smoking, irregular meals, lack of exercise)
     * Health management: Specific and actionable advice

5. Overall life advice and precautions
   - **Personality weaknesses and how to overcome**: Honestly point out character flaws seen in palm lines
   - **Critical life periods**: Ages requiring special caution and reasons
   - **Things to avoid**: Harmful people, environments, and habits for this person
   - Warm yet realistic advice combining palm, Four Pillars, and astrology

Please write in a warm and friendly tone with detailed analysis.
          ''';
        default:
          return '';
      }
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      // Chinese prompts
      switch (type) {
        case 'both':
          return '''
$baseInfo

第一张图片是左手，第二张图片是右手的手相照片。

**重要指引：**
1. **仔细观察**实际手相图片并描述具体特征
2. 提到掌纹的**粗细、长度、深度、断裂、分支、岛纹和分叉**
3. 提供**平衡的分析**（60%积极，40%警示/注意事项）
4. 关注**这个人的独特特征**，而非泛泛而谈
5. 给出**具体年龄**和**实用建议**
6. 对弱点**诚实坦率**并提供改善方法

请在分析中包含以下内容：

1. 左手手相分析（先天运势、天生性格和能力）

   **按以下详细格式分析每条掌纹：**

   **[1] 生命线（从拇指与食指之间开始向手腕延伸的曲线）**
   - 照片描述：[具体描述清晰度/长度/深度/曲线形状]
   → 意义：[这条生命线揭示的健康、体力、生命力特征]
   - 分阶段健康运势：
     * 青年期(20-35岁)：[巅峰期/注意期的具体年龄]
     * 中年期(35-55岁)：[健康变化、下滑开始时期]
     * 老年期(55岁以后)：[需特别注意的关键时期和年龄]
   - 特殊标记：[如有岛纹、断裂、支线或交叉点，标注时期和意义]

   **[2] 智慧线（感情线下方，从食指与中指之间开始）**
   - 照片描述：[具体描述长度/角度/结束方向/深度]
   → 意义：[思维方式、决策力、创造力、分析能力特征]
   - 特殊标记：[如有分叉、断裂或支线，解释意义]

   **[3] 感情线（手掌上方，从小指下方开始）**
   - 照片描述：[具体描述起点/终点/曲线程度/深度]
   → 意义：[情感表达方式、恋爱风格、人际关系特性]
   - 特殊标记：[岛纹、支线、结束形状及其意义]

   **[4] 命运线（从手腕向中指方向延伸的纵线）**
   - 照片描述：[具体描述有无/起点/长度/清晰度]
   → 意义：[人生路径特征 - 稳定型/变化型/大器晚成型/多才多艺型]
   - 主要转折点时期（基于交叉点、断裂、分叉）：
     * 第一次重大变化：约__岁（学业/职业转换）
     * 第二次重大变化：约__岁（职业/关系转换）
     * 第三次重大变化：约__岁（人生方向重新设定）

   **[5] 婚姻线（小指下方手掌边缘的短横线）**
   - 照片描述：[具体描述数量/长度/深度/位置]
   → 意义：[恋爱/婚姻次数、结婚时机预测、配偶关系]

   **[6] 太阳线/名誉线（向无名指延伸的纵线）**
   - 照片描述：[具体描述有无/起点/长度/清晰度]
   → 意义：[成功、名誉、人气、公众认可潜力]

   **[7] 健康线（从小指下方向生命线方向延伸）**
   - 照片描述：[具体描述有无/形状/交叉点]
   → 意义：[健康状况、薄弱部位、需注意的疾病]

   **[8] 其他可见线条**（财富线、直觉线、旅行线、手指形状、丘陵）
   - [尽可能分析发现的特征]

2. 右手手相分析（后天运势、现状和努力的结果）
   - 对所有掌纹使用与上述相同的详细格式
   - 注意与左手相比如何变化

3. 左右手差异对比及意义
   - 先天性格 vs 当前路径对比
   - 天赋才能 vs 选择方向对比
   - 深入分析每个差异的含义

4. 星座和四柱八字的关联分析
   - 手相特征如何印证或对比星座特性
   - 四柱八字特性如何在掌纹中体现

5. 人生阶段运势分析 - 早年运(0-25岁)、中年运(25-50岁)、晚年运(50岁以后)
   - 标注可能发生重大人生事件的**具体年龄**

6. 爱情运、财富运、事业运、名誉运、健康运
   - **爱情运详解**（分析婚姻线和感情线）：
     * 命中注定的相遇时期（具体年龄段：如25-28岁、32-35岁）
     * 一生中会经历几次重要恋爱
     * 最合拍的理想型类型（性格、职业、年龄差等）
     * 适婚年龄及婚后与配偶的关系
     * **注意事项**：恋爱或婚姻中可能遇到的困难、冲突因素（如固执、嫉妒、冷漠等）
     * 改善方法：改善关系的具体建议
   - **财富运详解**（分析财富线和太阳线）：
     * 整体财富积累：赚钱多、普通、还是较少（诚实评估）
     * 财富线（财产线）的有无及特征（如无则说明）
     * 财运高峰期：何时有重大财富机遇（具体年龄段）
     * 财运低迷期：何时会经历经济困难（具体年龄段）
     * **注意事项**：金钱损失风险（冲动消费、投资失败、诈骗等）
     * 财富管理建议：储蓄型还是投资型，积累财富的具体方法
   - **事业运详解**（分析命运线和太阳线）：
     * 企业家气质 vs 职员气质评估（诚实评价 - 如更适合职员则明确说明）
     * 若做生意：适合的行业和理想创业年龄
     * 事业繁荣期：事业大幅增长时期（具体年龄段）
     * 事业危机期：事业面临困难时期（具体年龄段）
     * **注意事项**：事业失败风险（冲动、固执、资金管理失败等）
     * 合伙经营 vs 独自经营：哪个更有利，应避免的行业
   - **健康运详解**（分析生命线和健康线）：
     * 整体健康体质：是否能健康长寿的类型（诚实评估）
     * 健康巅峰期：何时健康状况最佳（年龄段）
     * 健康注意期：可能出现大病或健康问题的时期（具体年龄段 - 如42-45岁、58-62岁）
     * **薄弱的身体部位**：具体说明（消化系统、心脏、呼吸系统、关节、神经系统等）
     * **需注意的疾病**：具体疾病名称（胃炎、高血压、糖尿病、椎间盘问题等）
     * **有害习惯**：对此人特别有害的习惯（酗酒、吸烟、饮食不规律、缺乏运动等）
     * 健康管理：具体可行的建议

7. 整体人生建议和注意事项
   - **性格弱点及克服方法**：诚实指出掌纹中看到的性格缺陷并提供改善方案
   - **关键人生时期**：需特别谨慎的年龄段及原因
   - **应避免的事物**：对此人有害的人、环境和习惯
   - 结合手相、四柱八字和星座的温暖而现实的建议

请用温暖亲切的语气详细撰写。
          ''';
        case 'left':
          return '''
$baseInfo

这张图片是左手的手相照片。

**重要指引：**
1. **仔细观察**实际手相图片并描述具体特征
2. 提到掌纹的**粗细、长度、深度、断裂、分支、岛纹和分叉**
3. 提供**平衡的分析**（60%积极，40%警示/注意事项）
4. 关注**这个人的独特特征**，而非泛泛而谈
5. 给出**具体年龄**和**实用建议**
6. 对弱点**诚实坦率**并提供改善方法

请在分析中包含以下内容：

1. 左手手相分析（先天运势、天生性格和能力）

   **按以下详细格式分析每条掌纹：**

   **[1] 生命线（从拇指与食指之间开始向手腕延伸的曲线）**
   - 照片描述：[具体描述清晰度/长度/深度/曲线形状]
   → 意义：[这条生命线揭示的健康、体力、生命力特征]
   - 分阶段健康运势：
     * 青年期(20-35岁)：[巅峰期/注意期的具体年龄]
     * 中年期(35-55岁)：[健康变化、下滑开始时期]
     * 老年期(55岁以后)：[需特别注意的关键时期和年龄]
   - 特殊标记：[如有岛纹、断裂、支线或交叉点，标注时期和意义]

   **[2] 智慧线（感情线下方，从食指与中指之间开始）**
   - 照片描述：[具体描述长度/角度/结束方向/深度]
   → 意义：[思维方式、决策力、创造力、分析能力特征]
   - 特殊标记：[如有分叉、断裂或支线，解释意义]

   **[3] 感情线（手掌上方，从小指下方开始）**
   - 照片描述：[具体描述起点/终点/曲线程度/深度]
   → 意义：[情感表达方式、恋爱风格、人际关系特性]
   - 特殊标记：[岛纹、支线、结束形状及其意义]

   **[4] 命运线（从手腕向中指方向延伸的纵线）**
   - 照片描述：[具体描述有无/起点/长度/清晰度]
   → 意义：[人生路径特征 - 稳定型/变化型/大器晚成型/多才多艺型]
   - 主要转折点时期（基于交叉点、断裂、分叉）：
     * 第一次重大变化：约__岁（学业/职业转换）
     * 第二次重大变化：约__岁（职业/关系转换）
     * 第三次重大变化：约__岁（人生方向重新设定）

   **[5] 婚姻线（小指下方手掌边缘的短横线）**
   - 照片描述：[具体描述数量/长度/深度/位置]
   → 意义：[恋爱/婚姻次数、结婚时机预测、配偶关系]

   **[6] 太阳线/名誉线（向无名指延伸的纵线）**
   - 照片描述：[具体描述有无/起点/长度/清晰度]
   → 意义：[成功、名誉、人气、公众认可潜力]

   **[7] 健康线（从小指下方向生命线方向延伸）**
   - 照片描述：[具体描述有无/形状/交叉点]
   → 意义：[健康状况、薄弱部位、需注意的疾病]

   **[8] 其他可见线条**（财富线、直觉线、旅行线、手指形状、丘陵）
   - [尽可能分析发现的特征]

2. 星座和四柱八字的关联分析
   - 手相特征如何印证或对比星座特性
   - 四柱八字特性如何在掌纹中体现

3. 人生阶段运势分析 - 早年运(0-25岁)、中年运(25-50岁)、晚年运(50岁以后)
   - 标注可能发生重大人生事件的**具体年龄**

4. 爱情运、财富运、事业运、名誉运、健康运
   - **爱情运详解**（分析婚姻线和感情线）：
     * 命中注定的相遇时期（具体年龄段：如25-28岁、32-35岁）
     * 一生中会经历几次重要恋爱
     * 最合拍的理想型类型（性格、职业、年龄差等）
     * 适婚年龄及婚后与配偶的关系
     * **注意事项**：恋爱或婚姻中可能遇到的困难、冲突因素（如固执、嫉妒、冷漠等）
     * 改善方法：改善关系的具体建议
   - **财富运详解**（分析财富线和太阳线）：
     * 整体财富积累：赚钱多、普通、还是较少（诚实评估）
     * 财富线（财产线）的有无及特征（如无则说明）
     * 财运高峰期：何时有重大财富机遇（具体年龄段）
     * 财运低迷期：何时会经历经济困难（具体年龄段）
     * **注意事项**：金钱损失风险（冲动消费、投资失败、诈骗等）
     * 财富管理建议：储蓄型还是投资型，积累财富的具体方法
   - **事业运详解**（分析命运线和太阳线）：
     * 企业家气质 vs 职员气质评估（诚实评价 - 如更适合职员则明确说明）
     * 若做生意：适合的行业和理想创业年龄
     * 事业繁荣期：事业大幅增长时期（具体年龄段）
     * 事业危机期：事业面临困难时期（具体年龄段）
     * **注意事项**：事业失败风险（冲动、固执、资金管理失败等）
     * 合伙经营 vs 独自经营：哪个更有利，应避免的行业
   - **健康运详解**（分析生命线和健康线）：
     * 整体健康体质：是否能健康长寿的类型（诚实评估）
     * 健康巅峰期：何时健康状况最佳（年龄段）
     * 健康注意期：可能出现大病或健康问题的时期（具体年龄段 - 如42-45岁、58-62岁）
     * **薄弱的身体部位**：具体说明（消化系统、心脏、呼吸系统、关节、神经系统等）
     * **需注意的疾病**：具体疾病名称（胃炎、高血压、糖尿病、椎间盘问题等）
     * **有害习惯**：对此人特别有害的习惯（酗酒、吸烟、饮食不规律、缺乏运动等）
     * 健康管理：具体可行的建议

5. 整体人生建议和注意事项
   - **性格弱点及克服方法**：诚实指出掌纹中看到的性格缺陷并提供改善方案
   - **关键人生时期**：需特别谨慎的年龄段及原因
   - **应避免的事物**：对此人有害的人、环境和习惯
   - 结合手相、四柱八字和星座的温暖而现实的建议

请用温暖亲切的语气详细撰写。
          ''';
        case 'right':
          return '''
$baseInfo

这张图片是右手的手相照片。

**重要指引：**
1. **仔细观察**实际手相图片并描述具体特征
2. 提到掌纹的**粗细、长度、深度、断裂、分支、岛纹和分叉**
3. 提供**平衡的分析**（60%积极，40%警示/注意事项）
4. 关注**这个人的独特特征**，而非泛泛而谈
5. 给出**具体年龄**和**实用建议**
6. 对弱点**诚实坦率**并提供改善方法

请在分析中包含以下内容：

1. 右手手相分析（后天运势、现状和努力的结果）

   **按以下详细格式分析每条掌纹：**

   **[1] 生命线（从拇指与食指之间开始向手腕延伸的曲线）**
   - 照片描述：[具体描述清晰度/长度/深度/曲线形状]
   → 意义：[这条生命线揭示的健康、体力、生命力特征]
   - 分阶段健康运势：
     * 青年期(20-35岁)：[巅峰期/注意期的具体年龄]
     * 中年期(35-55岁)：[健康变化、下滑开始时期]
     * 老年期(55岁以后)：[需特别注意的关键时期和年龄]
   - 特殊标记：[如有岛纹、断裂、支线或交叉点，标注时期和意义]

   **[2] 智慧线（感情线下方，从食指与中指之间开始）**
   - 照片描述：[具体描述长度/角度/结束方向/深度]
   → 意义：[思维方式、决策力、创造力、分析能力特征]
   - 特殊标记：[如有分叉、断裂或支线，解释意义]

   **[3] 感情线（手掌上方，从小指下方开始）**
   - 照片描述：[具体描述起点/终点/曲线程度/深度]
   → 意义：[情感表达方式、恋爱风格、人际关系特性]
   - 特殊标记：[岛纹、支线、结束形状及其意义]

   **[4] 命运线（从手腕向中指方向延伸的纵线）**
   - 照片描述：[具体描述有无/起点/长度/清晰度]
   → 意义：[人生路径特征 - 稳定型/变化型/大器晚成型/多才多艺型]
   - 主要转折点时期（基于交叉点、断裂、分叉）：
     * 第一次重大变化：约__岁（学业/职业转换）
     * 第二次重大变化：约__岁（职业/关系转换）
     * 第三次重大变化：约__岁（人生方向重新设定）

   **[5] 婚姻线（小指下方手掌边缘的短横线）**
   - 照片描述：[具体描述数量/长度/深度/位置]
   → 意义：[恋爱/婚姻次数、结婚时机预测、配偶关系]

   **[6] 太阳线/名誉线（向无名指延伸的纵线）**
   - 照片描述：[具体描述有无/起点/长度/清晰度]
   → 意义：[成功、名誉、人气、公众认可潜力]

   **[7] 健康线（从小指下方向生命线方向延伸）**
   - 照片描述：[具体描述有无/形状/交叉点]
   → 意义：[健康状况、薄弱部位、需注意的疾病]

   **[8] 其他可见线条**（财富线、直觉线、旅行线、手指形状、丘陵）
   - [尽可能分析发现的特征]

2. 星座和四柱八字的关联分析
   - 手相特征如何印证或对比星座特性
   - 四柱八字特性如何在掌纹中体现

3. 人生阶段运势分析 - 早年运(0-25岁)、中年运(25-50岁)、晚年运(50岁以后)
   - 标注可能发生重大人生事件的**具体年龄**

4. 爱情运、财富运、事业运、名誉运、健康运
   - **爱情运详解**（分析婚姻线和感情线）：
     * 命中注定的相遇时期（具体年龄段：如25-28岁、32-35岁）
     * 一生中会经历几次重要恋爱
     * 最合拍的理想型类型（性格、职业、年龄差等）
     * 适婚年龄及婚后与配偶的关系
     * **注意事项**：恋爱或婚姻中可能遇到的困难、冲突因素（如固执、嫉妒、冷漠等）
     * 改善方法：改善关系的具体建议
   - **财富运详解**（分析财富线和太阳线）：
     * 整体财富积累：赚钱多、普通、还是较少（诚实评估）
     * 财富线（财产线）的有无及特征（如无则说明）
     * 财运高峰期：何时有重大财富机遇（具体年龄段）
     * 财运低迷期：何时会经历经济困难（具体年龄段）
     * **注意事项**：金钱损失风险（冲动消费、投资失败、诈骗等）
     * 财富管理建议：储蓄型还是投资型，积累财富的具体方法
   - **事业运详解**（分析命运线和太阳线）：
     * 企业家气质 vs 职员气质评估（诚实评价 - 如更适合职员则明确说明）
     * 若做生意：适合的行业和理想创业年龄
     * 事业繁荣期：事业大幅增长时期（具体年龄段）
     * 事业危机期：事业面临困难时期（具体年龄段）
     * **注意事项**：事业失败风险（冲动、固执、资金管理失败等）
     * 合伙经营 vs 独自经营：哪个更有利，应避免的行业
   - **健康运详解**（分析生命线和健康线）：
     * 整体健康体质：是否能健康长寿的类型（诚实评估）
     * 健康巅峰期：何时健康状况最佳（年龄段）
     * 健康注意期：可能出现大病或健康问题的时期（具体年龄段 - 如42-45岁、58-62岁）
     * **薄弱的身体部位**：具体说明（消化系统、心脏、呼吸系统、关节、神经系统等）
     * **需注意的疾病**：具体疾病名称（胃炎、高血压、糖尿病、椎间盘问题等）
     * **有害习惯**：对此人特别有害的习惯（酗酒、吸烟、饮食不规律、缺乏运动等）
     * 健康管理：具体可行的建议

5. 整体人生建议和注意事项
   - **性格弱点及克服方法**：诚实指出掌纹中看到的性格缺陷并提供改善方案
   - **关键人生时期**：需特别谨慎的年龄段及原因
   - **应避免的事物**：对此人有害的人、环境和习惯
   - 结合手相、四柱八字和星座的温暖而现实的建议

请用温暖亲切的语气详细撰写。
          ''';
        default:
          return '';
      }
    } else {
      // Korean prompts
      switch (type) {
        case 'both':
          return '''
$baseInfo

첫 번째 이미지는 왼손, 두 번째 이미지는 오른손 손금 사진입니다.

**중요 지침:**
1. 실제 손금 이미지를 **세밀하게 관찰**하여 분석하세요
2. 손금의 **굵기, 길이, 깊이, 끊김, 갈라짐, 섬 모양, 가지선** 등 실제로 보이는 특징을 구체적으로 언급하세요
3. 좋은 점과 나쁜 점을 **균형있게** 제시하세요 (긍정 60%, 주의사항 40% 비율)
4. 포괄적이고 일반적인 내용이 아닌, **이 사람만의 고유한 특징**을 분석하세요
5. 막연한 표현 대신 **구체적인 예시와 시기**를 제시하세요
6. 단점이나 주의사항도 **솔직하고 명확하게** 언급하되, 개선 방법도 함께 제시하세요

다음과 같은 내용을 포함해서 분석해주세요:

1. 왼손 손금 분석 (선천적 운세, 타고난 성격과 능력)

   **각 손금선을 다음 형식으로 상세 분석하세요:**

   **[1] 생명선 (엄지와 검지 사이에서 시작하여 손목으로 향하는 곡선)**
   - 사진상 생명선의 형태: [선명도/길이/깊이/곡선 모양을 구체적으로 묘사]
   → 의미: [이 생명선이 나타내는 건강, 체력, 생명력의 특징]
   - 시기별 건강 운세:
     * 청년기(20-35세): [전성기/주의기 구체적 나이]
     * 중년기(35-55세): [건강 상태 변화, 하락 시작 시기]
     * 노년기(55세 이후): [특별히 주의해야 할 시기와 나이]
   - 특이점: [섬, 끊김, 가지선, 교차점이 보이면 해당 시기의 나이와 의미]

   **[2] 지능선 (감정선 아래, 검지와 중지 사이에서 시작하는 선)**
   - 사진상 지능선의 형태: [길이/각도/끝부분 방향/깊이를 구체적으로 묘사]
   → 의미: [사고방식, 결정력, 창의력, 분석력의 특징]
   - 특이점: [갈라짐, 끊김, 가지선이 있으면 의미 설명]

   **[3] 감정선 (손바닥 위쪽, 새끼손가락 아래에서 시작)**
   - 사진상 감정선의 형태: [시작점/끝점/곡선 정도/깊이를 구체적으로 묘사]
   → 의미: [감정 표현 방식, 연애 스타일, 대인관계 특성]
   - 특이점: [섬, 가지선, 끝부분 형태에 따른 의미]

   **[4] 운명선 (손목에서 중지 방향으로 향하는 세로선)**
   - 사진상 운명선의 형태: [유무/시작점/길이/선명도를 구체적으로 묘사]
   → 의미: [인생 경로의 특성 - 안정형/변화형/대기만성형/다재다능형 등]
   - 주요 변곡점 시기 (선의 교차점, 끊김, 갈래를 바탕으로):
     * 첫 번째 큰 변화: 약 __세 (학업/진로 전환)
     * 두 번째 큰 변화: 약 __세 (직업/관계 전환)
     * 세 번째 큰 변화: 약 __세 (인생 방향 재설정)

   **[5] 결혼선 (새끼손가락 아래 손날 부분의 짧은 가로선)**
   - 사진상 결혼선의 형태: [개수/길이/깊이/위치를 구체적으로 묘사]
   → 의미: [연애/결혼 횟수, 결혼 시기 예측, 배우자와의 관계]

   **[6] 태양선/명예선 (약지 아래로 향하는 세로선)**
   - 사진상 태양선의 형태: [유무/시작점/길이/선명도를 구체적으로 묘사]
   → 의미: [성공, 명예, 인기, 대중적 인정 가능성]

   **[7] 건강선 (새끼손가락 아래에서 생명선 방향으로 향하는 선)**
   - 사진상 건강선의 형태: [유무/모양/교차점을 구체적으로 묘사]
   → 의미: [건강 상태, 취약한 부위, 주의할 질병]

   **[8] 기타 보이는 선들** (재물선, 직감선, 여행선, 손가락 모양, 구릉 등)
   - [발견되는 특징들을 최대한 많이 분석]

2. 오른손 손금 분석 (후천적 운세, 현재 상황과 노력의 결과)
   - 위와 동일한 형식으로 모든 손금선 상세 분석
   - 왼손과 비교하여 어떻게 변화했는지 명시

3. 왼손과 오른손의 차이점 비교 및 의미
   - 타고난 성격 vs 현재 진로의 대비
   - 선천적 재능 vs 후천적 선택의 대비
   - 각 차이점이 무엇을 시사하는지 심층 분석
4. 별자리와 사주 팔자와의 연관성 분석
   - 손금에서 보이는 특징이 별자리 성향과 어떻게 일치하거나 다른지
   - 사주 팔자의 특성이 손금에서 어떻게 나타나는지
5. 시기별 운세 분석 - 초년운(0-25세), 중년운(25-50세), 말년운(50세 이후)
   - 주요 인생 사건이 일어날 가능성이 높은 **구체적인 나이** 제시
6. 애정운, 재물운, 사업운, 명예운, 건강운
   - **애정운 상세** (실제 결혼선, 감정선을 보고 분석):
     * 운명적인 만남이 찾아올 시기 (구체적 나이대: 예: 25-28세, 32-35세)
     * 평생 몇 번의 중요한 연애를 경험하게 되는지
     * 궁합이 잘 맞는 이상형 타입 (성격, 직업, 나이차 등)
     * 결혼 적령기 및 결혼 후 배우자와의 관계
     * **주의사항**: 연애나 결혼에서 겪을 수 있는 어려움, 갈등 요인 (예: 고집, 의심, 냉정함 등)
     * 개선 방법: 관계를 개선하기 위한 구체적 조언
   - **재물운 상세** (실제 재물선, 태양선을 보고 분석):
     * 전반적인 재물 축적 성향: 많이 얻는 편인지, 보통인지, 적게 얻는 편인지 솔직하게 평가
     * 재물선(재산선)의 유무와 특징 분석 - 선이 없다면 없다고 명시
     * 재물 대박 시기: 언제 큰 재물을 얻을 기회가 오는지 (구체적 나이대)
     * 재물 저조 시기: 언제 경제적으로 어려운 시기를 겪을지 (구체적 나이대)
     * **주의사항**: 돈을 잃을 수 있는 위험 요인 (예: 충동 소비, 투자 실패, 사기 등)
     * 재물 관리 조언: 저축형인지 투자형인지, 돈을 모으는 구체적 방법
   - **사업운 상세** (운명선, 태양선을 보고 분석):
     * 사업가 기질 vs 직장인 기질 평가 (솔직하게, 직장인이 맞으면 명확히 말하기)
     * 사업을 한다면 적합한 업종과 시작 적령기
     * 사업 번창 시기: 사업이 크게 성장할 시기 (구체적 나이대)
     * 사업 위기 시기: 사업에 어려움이 닥칠 시기 (구체적 나이대)
     * **주의사항**: 사업 실패 위험 요인 (예: 성급함, 독단적, 자금 관리 실패 등)
     * 공동사업 vs 1인사업 중 어느 것이 유리한지, 피해야 할 업종
   - **건강운 상세** (생명선, 건강선을 보고 분석):
     * 전반적인 건강 체질: 건강하게 장수할 타입인지 솔직하게 평가
     * 건강 최전성기: 언제 가장 건강한 시기인지 (나이대)
     * 건강 주의 시기: 큰 병이나 건강 문제가 올 수 있는 시기 (구체적 나이대 - 예: 42-45세, 58-62세)
     * **취약한 신체 부위**: 구체적으로 명시 (예: 소화기, 심장, 호흡기, 관절, 신경계 등)
     * **주의해야 할 질병**: 구체적 질병명 언급 (예: 위염, 고혈압, 당뇨, 디스크 등)
     * **나쁜 생활습관**: 이 사람에게 특히 해로운 습관 (예: 과음, 흡연, 불규칙한 식사, 운동 부족 등)
     * 건강 관리 방법: 구체적이고 실천 가능한 조언
7. 전체적인 인생 조언 및 주의사항
   - **성격적 단점과 극복 방법**: 손금에서 보이는 성격적 약점을 솔직하게 지적하고 개선 방안 제시
   - **인생에서 주의해야 할 시기**: 특히 조심해야 할 나이대와 이유
   - **피해야 할 것들**: 이 사람에게 해로운 사람, 환경, 습관 등
   - 손금과 사주, 별자리를 종합한 따뜻하지만 현실적인 조언

따뜻하고 친근한 톤으로 상세하게 작성해주세요.
          ''';
        case 'left':
          return '''
$baseInfo

이 이미지는 왼손 손금 사진입니다.

**중요 지침:**
1. 실제 손금 이미지를 **세밀하게 관찰**하여 분석하세요
2. 손금의 **굵기, 길이, 깊이, 끊김, 갈라짐, 섬 모양, 가지선** 등 실제로 보이는 특징을 구체적으로 언급하세요
3. 좋은 점과 나쁜 점을 **균형있게** 제시하세요 (긍정 60%, 주의사항 40% 비율)
4. 포괄적이고 일반적인 내용이 아닌, **이 사람만의 고유한 특징**을 분석하세요
5. 막연한 표현 대신 **구체적인 예시와 시기**를 제시하세요
6. 단점이나 주의사항도 **솔직하고 명확하게** 언급하되, 개선 방법도 함께 제시하세요

다음과 같은 내용을 포함해서 분석해주세요:

1. 왼손 손금 분석 (선천적 운세, 타고난 성격과 능력)

   **각 손금선을 다음 형식으로 상세 분석하세요:**

   **[1] 생명선 (엄지와 검지 사이에서 시작하여 손목으로 향하는 곡선)**
   - 사진상 생명선의 형태: [선명도/길이/깊이/곡선 모양을 구체적으로 묘사]
   → 의미: [이 생명선이 나타내는 건강, 체력, 생명력의 특징]
   - 시기별 건강 운세:
     * 청년기(20-35세): [전성기/주의기 구체적 나이]
     * 중년기(35-55세): [건강 상태 변화, 하락 시작 시기]
     * 노년기(55세 이후): [특별히 주의해야 할 시기와 나이]
   - 특이점: [섬, 끊김, 가지선, 교차점이 보이면 해당 시기의 나이와 의미]

   **[2] 지능선 (감정선 아래, 검지와 중지 사이에서 시작하는 선)**
   - 사진상 지능선의 형태: [길이/각도/끝부분 방향/깊이를 구체적으로 묘사]
   → 의미: [사고방식, 결정력, 창의력, 분석력의 특징]
   - 특이점: [갈라짐, 끊김, 가지선이 있으면 의미 설명]

   **[3] 감정선 (손바닥 위쪽, 새끼손가락 아래에서 시작)**
   - 사진상 감정선의 형태: [시작점/끝점/곡선 정도/깊이를 구체적으로 묘사]
   → 의미: [감정 표현 방식, 연애 스타일, 대인관계 특성]
   - 특이점: [섬, 가지선, 끝부분 형태에 따른 의미]

   **[4] 운명선 (손목에서 중지 방향으로 향하는 세로선)**
   - 사진상 운명선의 형태: [유무/시작점/길이/선명도를 구체적으로 묘사]
   → 의미: [인생 경로의 특성 - 안정형/변화형/대기만성형/다재다능형 등]
   - 주요 변곡점 시기 (선의 교차점, 끊김, 갈래를 바탕으로):
     * 첫 번째 큰 변화: 약 __세 (학업/진로 전환)
     * 두 번째 큰 변화: 약 __세 (직업/관계 전환)
     * 세 번째 큰 변화: 약 __세 (인생 방향 재설정)

   **[5] 결혼선 (새끼손가락 아래 손날 부분의 짧은 가로선)**
   - 사진상 결혼선의 형태: [개수/길이/깊이/위치를 구체적으로 묘사]
   → 의미: [연애/결혼 횟수, 결혼 시기 예측, 배우자와의 관계]

   **[6] 태양선/명예선 (약지 아래로 향하는 세로선)**
   - 사진상 태양선의 형태: [유무/시작점/길이/선명도를 구체적으로 묘사]
   → 의미: [성공, 명예, 인기, 대중적 인정 가능성]

   **[7] 건강선 (새끼손가락 아래에서 생명선 방향으로 향하는 선)**
   - 사진상 건강선의 형태: [유무/모양/교차점을 구체적으로 묘사]
   → 의미: [건강 상태, 취약한 부위, 주의할 질병]

   **[8] 기타 보이는 선들** (재물선, 직감선, 여행선, 손가락 모양, 구릉 등)
   - [발견되는 특징들을 최대한 많이 분석]

2. 별자리와 사주 팔자와의 연관성 분석
   - 손금에서 보이는 특징이 별자리 성향과 어떻게 일치하거나 다른지
   - 사주 팔자의 특성이 손금에서 어떻게 나타나는지

3. 시기별 운세 분석 - 초년운(0-25세), 중년운(25-50세), 말년운(50세 이후)
   - 주요 인생 사건이 일어날 가능성이 높은 **구체적인 나이** 제시

4. 애정운, 재물운, 사업운, 명예운, 건강운
   - **애정운 상세** (실제 결혼선, 감정선을 보고 분석):
     * 운명적인 만남이 찾아올 시기 (구체적 나이대: 예: 25-28세, 32-35세)
     * 평생 몇 번의 중요한 연애를 경험하게 되는지
     * 궁합이 잘 맞는 이상형 타입 (성격, 직업, 나이차 등)
     * 결혼 적령기 및 결혼 후 배우자와의 관계
     * **주의사항**: 연애나 결혼에서 겪을 수 있는 어려움, 갈등 요인 (예: 고집, 의심, 냉정함 등)
     * 개선 방법: 관계를 개선하기 위한 구체적 조언
   - **재물운 상세** (실제 재물선, 태양선을 보고 분석):
     * 전반적인 재물 축적 성향: 많이 얻는 편인지, 보통인지, 적게 얻는 편인지 솔직하게 평가
     * 재물선(재산선)의 유무와 특징 분석 - 선이 없다면 없다고 명시
     * 재물 대박 시기: 언제 큰 재물을 얻을 기회가 오는지 (구체적 나이대)
     * 재물 저조 시기: 언제 경제적으로 어려운 시기를 겪을지 (구체적 나이대)
     * **주의사항**: 돈을 잃을 수 있는 위험 요인 (예: 충동 소비, 투자 실패, 사기 등)
     * 재물 관리 조언: 저축형인지 투자형인지, 돈을 모으는 구체적 방법
   - **사업운 상세** (운명선, 태양선을 보고 분석):
     * 사업가 기질 vs 직장인 기질 평가 (솔직하게, 직장인이 맞으면 명확히 말하기)
     * 사업을 한다면 적합한 업종과 시작 적령기
     * 사업 번창 시기: 사업이 크게 성장할 시기 (구체적 나이대)
     * 사업 위기 시기: 사업에 어려움이 닥칠 시기 (구체적 나이대)
     * **주의사항**: 사업 실패 위험 요인 (예: 성급함, 독단적, 자금 관리 실패 등)
     * 공동사업 vs 1인사업 중 어느 것이 유리한지, 피해야 할 업종
   - **건강운 상세** (생명선, 건강선을 보고 분석):
     * 전반적인 건강 체질: 건강하게 장수할 타입인지 솔직하게 평가
     * 건강 최전성기: 언제 가장 건강한 시기인지 (나이대)
     * 건강 주의 시기: 큰 병이나 건강 문제가 올 수 있는 시기 (구체적 나이대 - 예: 42-45세, 58-62세)
     * **취약한 신체 부위**: 구체적으로 명시 (예: 소화기, 심장, 호흡기, 관절, 신경계 등)
     * **주의해야 할 질병**: 구체적 질병명 언급 (예: 위염, 고혈압, 당뇨, 디스크 등)
     * **나쁜 생활습관**: 이 사람에게 특히 해로운 습관 (예: 과음, 흡연, 불규칙한 식사, 운동 부족 등)
     * 건강 관리 방법: 구체적이고 실천 가능한 조언

5. 전체적인 인생 조언 및 주의사항
   - **성격적 단점과 극복 방법**: 손금에서 보이는 성격적 약점을 솔직하게 지적하고 개선 방안 제시
   - **인생에서 주의해야 할 시기**: 특히 조심해야 할 나이대와 이유
   - **피해야 할 것들**: 이 사람에게 해로운 사람, 환경, 습관 등
   - 손금과 사주, 별자리를 종합한 따뜻하지만 현실적인 조언

따뜻하고 친근한 톤으로 상세하게 작성해주세요.
          ''';
        case 'right':
          return '''
$baseInfo

이 이미지는 오른손 손금 사진입니다.

**중요 지침:**
1. 실제 손금 이미지를 **세밀하게 관찰**하여 분석하세요
2. 손금의 **굵기, 길이, 깊이, 끊김, 갈라짐, 섬 모양, 가지선** 등 실제로 보이는 특징을 구체적으로 언급하세요
3. 좋은 점과 나쁜 점을 **균형있게** 제시하세요 (긍정 60%, 주의사항 40% 비율)
4. 포괄적이고 일반적인 내용이 아닌, **이 사람만의 고유한 특징**을 분석하세요
5. 막연한 표현 대신 **구체적인 예시와 시기**를 제시하세요
6. 단점이나 주의사항도 **솔직하고 명확하게** 언급하되, 개선 방법도 함께 제시하세요

다음과 같은 내용을 포함해서 분석해주세요:

1. 오른손 손금 분석 (후천적 운세, 현재 상황과 노력의 결과)

   **각 손금선을 다음 형식으로 상세 분석하세요:**

   **[1] 생명선 (엄지와 검지 사이에서 시작하여 손목으로 향하는 곡선)**
   - 사진상 생명선의 형태: [선명도/길이/깊이/곡선 모양을 구체적으로 묘사]
   → 의미: [이 생명선이 나타내는 건강, 체력, 생명력의 특징]
   - 시기별 건강 운세:
     * 청년기(20-35세): [전성기/주의기 구체적 나이]
     * 중년기(35-55세): [건강 상태 변화, 하락 시작 시기]
     * 노년기(55세 이후): [특별히 주의해야 할 시기와 나이]
   - 특이점: [섬, 끊김, 가지선, 교차점이 보이면 해당 시기의 나이와 의미]

   **[2] 지능선 (감정선 아래, 검지와 중지 사이에서 시작하는 선)**
   - 사진상 지능선의 형태: [길이/각도/끝부분 방향/깊이를 구체적으로 묘사]
   → 의미: [사고방식, 결정력, 창의력, 분석력의 특징]
   - 특이점: [갈라짐, 끊김, 가지선이 있으면 의미 설명]

   **[3] 감정선 (손바닥 위쪽, 새끼손가락 아래에서 시작)**
   - 사진상 감정선의 형태: [시작점/끝점/곡선 정도/깊이를 구체적으로 묘사]
   → 의미: [감정 표현 방식, 연애 스타일, 대인관계 특성]
   - 특이점: [섬, 가지선, 끝부분 형태에 따른 의미]

   **[4] 운명선 (손목에서 중지 방향으로 향하는 세로선)**
   - 사진상 운명선의 형태: [유무/시작점/길이/선명도를 구체적으로 묘사]
   → 의미: [인생 경로의 특성 - 안정형/변화형/대기만성형/다재다능형 등]
   - 주요 변곡점 시기 (선의 교차점, 끊김, 갈래를 바탕으로):
     * 첫 번째 큰 변화: 약 __세 (학업/진로 전환)
     * 두 번째 큰 변화: 약 __세 (직업/관계 전환)
     * 세 번째 큰 변화: 약 __세 (인생 방향 재설정)

   **[5] 결혼선 (새끼손가락 아래 손날 부분의 짧은 가로선)**
   - 사진상 결혼선의 형태: [개수/길이/깊이/위치를 구체적으로 묘사]
   → 의미: [연애/결혼 횟수, 결혼 시기 예측, 배우자와의 관계]

   **[6] 태양선/명예선 (약지 아래로 향하는 세로선)**
   - 사진상 태양선의 형태: [유무/시작점/길이/선명도를 구체적으로 묘사]
   → 의미: [성공, 명예, 인기, 대중적 인정 가능성]

   **[7] 건강선 (새끼손가락 아래에서 생명선 방향으로 향하는 선)**
   - 사진상 건강선의 형태: [유무/모양/교차점을 구체적으로 묘사]
   → 의미: [건강 상태, 취약한 부위, 주의할 질병]

   **[8] 기타 보이는 선들** (재물선, 직감선, 여행선, 손가락 모양, 구릉 등)
   - [발견되는 특징들을 최대한 많이 분석]

2. 별자리와 사주 팔자와의 연관성 분석
   - 손금에서 보이는 특징이 별자리 성향과 어떻게 일치하거나 다른지
   - 사주 팔자의 특성이 손금에서 어떻게 나타나는지

3. 시기별 운세 분석 - 초년운(0-25세), 중년운(25-50세), 말년운(50세 이후)
   - 주요 인생 사건이 일어날 가능성이 높은 **구체적인 나이** 제시

4. 애정운, 재물운, 사업운, 명예운, 건강운
   - **애정운 상세** (실제 결혼선, 감정선을 보고 분석):
     * 운명적인 만남이 찾아올 시기 (구체적 나이대: 예: 25-28세, 32-35세)
     * 평생 몇 번의 중요한 연애를 경험하게 되는지
     * 궁합이 잘 맞는 이상형 타입 (성격, 직업, 나이차 등)
     * 결혼 적령기 및 결혼 후 배우자와의 관계
     * **주의사항**: 연애나 결혼에서 겪을 수 있는 어려움, 갈등 요인 (예: 고집, 의심, 냉정함 등)
     * 개선 방법: 관계를 개선하기 위한 구체적 조언
   - **재물운 상세** (실제 재물선, 태양선을 보고 분석):
     * 전반적인 재물 축적 성향: 많이 얻는 편인지, 보통인지, 적게 얻는 편인지 솔직하게 평가
     * 재물선(재산선)의 유무와 특징 분석 - 선이 없다면 없다고 명시
     * 재물 대박 시기: 언제 큰 재물을 얻을 기회가 오는지 (구체적 나이대)
     * 재물 저조 시기: 언제 경제적으로 어려운 시기를 겪을지 (구체적 나이대)
     * **주의사항**: 돈을 잃을 수 있는 위험 요인 (예: 충동 소비, 투자 실패, 사기 등)
     * 재물 관리 조언: 저축형인지 투자형인지, 돈을 모으는 구체적 방법
   - **사업운 상세** (운명선, 태양선을 보고 분석):
     * 사업가 기질 vs 직장인 기질 평가 (솔직하게, 직장인이 맞으면 명확히 말하기)
     * 사업을 한다면 적합한 업종과 시작 적령기
     * 사업 번창 시기: 사업이 크게 성장할 시기 (구체적 나이대)
     * 사업 위기 시기: 사업에 어려움이 닥칠 시기 (구체적 나이대)
     * **주의사항**: 사업 실패 위험 요인 (예: 성급함, 독단적, 자금 관리 실패 등)
     * 공동사업 vs 1인사업 중 어느 것이 유리한지, 피해야 할 업종
   - **건강운 상세** (생명선, 건강선을 보고 분석):
     * 전반적인 건강 체질: 건강하게 장수할 타입인지 솔직하게 평가
     * 건강 최전성기: 언제 가장 건강한 시기인지 (나이대)
     * 건강 주의 시기: 큰 병이나 건강 문제가 올 수 있는 시기 (구체적 나이대 - 예: 42-45세, 58-62세)
     * **취약한 신체 부위**: 구체적으로 명시 (예: 소화기, 심장, 호흡기, 관절, 신경계 등)
     * **주의해야 할 질병**: 구체적 질병명 언급 (예: 위염, 고혈압, 당뇨, 디스크 등)
     * **나쁜 생활습관**: 이 사람에게 특히 해로운 습관 (예: 과음, 흡연, 불규칙한 식사, 운동 부족 등)
     * 건강 관리 방법: 구체적이고 실천 가능한 조언

5. 전체적인 인생 조언 및 주의사항
   - **성격적 단점과 극복 방법**: 손금에서 보이는 성격적 약점을 솔직하게 지적하고 개선 방안 제시
   - **인생에서 주의해야 할 시기**: 특히 조심해야 할 나이대와 이유
   - **피해야 할 것들**: 이 사람에게 해로운 사람, 환경, 습관 등
   - 손금과 사주, 별자리를 종합한 따뜻하지만 현실적인 조언

따뜻하고 친근한 톤으로 상세하게 작성해주세요.
          ''';
        default:
          return '';
      }
    }
  }

  // 이미지를 Base64로 변환
  static String _imageToBase64(File imageFile) {
    final bytes = imageFile.readAsBytesSync();
    return base64Encode(bytes);
  }

  // 프로필 기반 운세 분석 (fortune_screen에서 사용)
  static Future<String> analyzeFortuneWithProfile({
    String? leftHandImage,
    String? rightHandImage,
    String? faceImage,
    required String fortuneType,
    required String language,
  }) async {
    final userProfile = UserProfileService().currentProfile;

    String prompt;
    List<String> images = [];

    if (fortuneType == 'palm') {
      String type;
      if (leftHandImage != null && rightHandImage != null) {
        type = 'both';
        images = [leftHandImage, rightHandImage];
      } else if (leftHandImage != null) {
        type = 'left';
        images = [leftHandImage];
      } else if (rightHandImage != null) {
        type = 'right';
        images = [rightHandImage];
      } else {
        throw Exception('No hand images provided');
      }

      if (userProfile != null && userProfile.hasCompleteProfile) {
        prompt = _getPalmReadingPrompt(type, language, userProfile);
      } else {
        prompt = _getBasicPalmPrompt(type, language);
      }
    } else {
      throw Exception('Unsupported fortune type: $fortuneType');
    }

    return await _callChatGPT(prompt, images);
  }

  // 기본 손금 프롬프트 (프로필 없을 때)
  static String _getBasicPalmPrompt(String type, String language) {
    if (language == 'en') {
      return '''
Please analyze the palm reading image(s) and provide a detailed fortune reading in English.
This is for entertainment purposes.

Please include:
1. Palm line analysis (life line, head line, heart line, fate line, etc.)
2. Love fortune, wealth fortune, career fortune, health fortune
3. Life advice and precautions

Please write in a warm and friendly tone.
''';
    } else {
      return '''
손금 이미지를 분석하여 한국어로 상세한 운세를 봐주세요.
재미로 보는 것입니다.

다음 내용을 포함해주세요:
1. 손금선 분석 (생명선, 지능선, 감정선, 운명선 등)
2. 애정운, 재물운, 사업운, 건강운
3. 인생 조언 및 주의사항

따뜻하고 친근한 톤으로 작성해주세요.
''';
    }
  }

  // 커플 궁합 분석 (얼굴)
  static Future<String> analyzeCoupleCompatibility({
    required String person1Image,
    required String person2Image,
    required String language,
  }) async {
    final prompt = language == 'en'
      ? '''
Analyze the compatibility between these two people based on their facial features.
This is for entertainment purposes.

Please include:
1. Overall compatibility score (percentage)
2. Personality compatibility analysis
3. Love and relationship compatibility
4. Communication style compatibility
5. Long-term relationship prospects
6. Advice for a harmonious relationship

Please write in a warm and friendly tone.
'''
      : '''
두 사람의 관상을 보고 궁합을 분석해주세요.
재미로 보는 것입니다.

다음 내용을 포함해주세요:
1. 전체 궁합 점수 (백분율)
2. 성격 궁합 분석
3. 애정 및 연애 궁합
4. 의사소통 스타일 궁합
5. 장기적인 관계 전망
6. 조화로운 관계를 위한 조언

따뜻하고 친근한 톤으로 작성해주세요.
''';

    return await _callChatGPT(prompt, [person1Image, person2Image]);
  }

  // 커플 양손 궁합 분석 (손금)
  static Future<String> analyzeCoupleFullHandCompatibility({
    String? person1LeftHand,
    String? person1RightHand,
    String? person2LeftHand,
    String? person2RightHand,
    required String language,
  }) async {
    final images = <String>[];
    if (person1LeftHand != null) images.add(person1LeftHand);
    if (person1RightHand != null) images.add(person1RightHand);
    if (person2LeftHand != null) images.add(person2LeftHand);
    if (person2RightHand != null) images.add(person2RightHand);

    final prompt = language == 'en'
      ? '''
Analyze the palm reading compatibility between these two people.
The images show: person 1's left hand, person 1's right hand, person 2's left hand, person 2's right hand.
This is for entertainment purposes.

Please include:
1. Overall palm compatibility score (percentage)
2. Life path compatibility (from life lines)
3. Emotional compatibility (from heart lines)
4. Intellectual compatibility (from head lines)
5. Destiny compatibility (from fate lines)
6. Marriage and relationship prospects
7. Wealth and prosperity compatibility
8. Advice for a harmonious partnership

Please write in a warm and friendly tone.
'''
      : '''
두 사람의 손금을 보고 궁합을 분석해주세요.
이미지는 순서대로: 첫 번째 사람의 왼손, 첫 번째 사람의 오른손, 두 번째 사람의 왼손, 두 번째 사람의 오른손입니다.
재미로 보는 것입니다.

다음 내용을 포함해주세요:
1. 전체 손금 궁합 점수 (백분율)
2. 생명선으로 본 인생 경로 궁합
3. 감정선으로 본 감정 궁합
4. 지능선으로 본 지적 궁합
5. 운명선으로 본 운명 궁합
6. 결혼 및 관계 전망
7. 재물 및 번영 궁합
8. 조화로운 관계를 위한 조언

따뜻하고 친근한 톤으로 작성해주세요.
''';

    return await _callChatGPT(prompt, images);
  }

  // ChatGPT API 호출
  static Future<String> _callChatGPT(String prompt, List<String> imageBase64List) async {
    // 재시도 로직 추가 (최대 3번 시도)
    int maxRetries = 3;
    int retryCount = 0;
    Duration retryDelay = const Duration(seconds: 2);

    while (retryCount < maxRetries) {
      try {
        final messages = [
          {
            "role": "user",
            "content": [
              {"type": "text", "text": prompt},
              ...imageBase64List.map((base64) => {
                "type": "image_url",
                "image_url": {
                  "url": "data:image/jpeg;base64,$base64"
                }
              }).toList(),
            ]
          }
        ];

        final response = await http.post(
          Uri.parse(_baseUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $_apiKey',
          },
          body: jsonEncode({
            'model': 'gpt-4-turbo',
            'messages': messages,
            'max_tokens': imageBase64List.length > 1 ? 2000 : 1500,
            'temperature': 0.7,
          }),
        ).timeout(
          const Duration(seconds: 90), // 90초 타임아웃
          onTimeout: () {
            throw Exception('요청 시간이 초과되었습니다. 네트워크 연결을 확인해주세요.');
          },
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          return data['choices'][0]['message']['content'];
        } else if (response.statusCode >= 500) {
          // 서버 오류는 재시도
          throw Exception('서버 오류 (${response.statusCode})');
        } else {
          // 클라이언트 오류는 재시도 하지 않음
          throw Exception('API 호출 실패: ${response.statusCode} - ${response.body}');
        }
      } on SocketException catch (e) {
        retryCount++;
        if (retryCount >= maxRetries) {
          throw Exception('네트워크 연결에 실패했습니다.\n인터넷 연결을 확인하고 다시 시도해주세요.\n\n오류: ${e.message}');
        }
        print('네트워크 오류 발생, ${retryCount}번째 재시도 중... (${e.message})');
        await Future.delayed(retryDelay * retryCount); // 지수 백오프
      } on HttpException catch (e) {
        retryCount++;
        if (retryCount >= maxRetries) {
          throw Exception('서버와의 통신 중 오류가 발생했습니다.\n잠시 후 다시 시도해주세요.\n\n오류: ${e.message}');
        }
        print('HTTP 오류 발생, ${retryCount}번째 재시도 중... (${e.message})');
        await Future.delayed(retryDelay * retryCount);
      } on FormatException catch (e) {
        // 데이터 형식 오류는 재시도해도 소용없음
        throw Exception('서버 응답 형식이 올바르지 않습니다.\n\n오류: ${e.message}');
      } catch (e) {
        // 기타 오류 처리
        if (e.toString().contains('Connection') ||
            e.toString().contains('abort') ||
            e.toString().contains('timeout')) {
          retryCount++;
          if (retryCount >= maxRetries) {
            throw Exception('네트워크 연결이 불안정합니다.\n안정적인 인터넷 환경에서 다시 시도해주세요.\n\n오류: $e');
          }
          print('연결 오류 발생, ${retryCount}번째 재시도 중... ($e)');
          await Future.delayed(retryDelay * retryCount);
        } else {
          throw Exception('운세 생성 중 오류가 발생했습니다.\n\n오류: $e');
        }
      }
    }

    throw Exception('최대 재시도 횟수를 초과했습니다.\n잠시 후 다시 시도해주세요.');
  }

  // 사주 운세 분석 (프로필 정보만 사용)
  static Future<String> analyzeSajuFortune({
    required UserProfile profile,
    required String language,
  }) async {
    if (!profile.hasCompleteProfile) {
      throw Exception('프로필 정보가 불완전합니다');
    }

    String prompt;

    if (language == 'en') {
      prompt = '''
You are a professional Saju (Four Pillars of Destiny) fortune teller and Five Elements expert.

Please provide a detailed Saju fortune reading based on the following information:

Name: ${profile.name ?? 'Unknown'}
${profile.chineseName != null ? 'Chinese Name (Hanja): ${profile.chineseName}\n' : ''}Birth Date: ${profile.birthDate!.year}-${profile.birthDate!.month.toString().padLeft(2, '0')}-${profile.birthDate!.day.toString().padLeft(2, '0')}
Birth Time: ${profile.birthTime!.format()}
Gender: ${profile.gender ?? 'Unknown'}
Chinese Zodiac: ${profile.chineseZodiac ?? ''}
Zodiac Sign: ${profile.zodiacSign ?? ''}
Four Pillars (사주팔자): ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

Please include:
1. Four Pillars Analysis: Detailed analysis of Year, Month, Day, and Hour pillars
2. Five Elements (오행) Balance: Analysis of Wood, Fire, Earth, Metal, and Water
${profile.chineseName != null ? '3. Name Analysis: Five Elements analysis of the Chinese name characters and how they complement or clash with the birth elements\n' : ''}${profile.chineseName != null ? '4' : '3'}. Overall Fortune: Life path, strengths, and weaknesses
${profile.chineseName != null ? '5' : '4'}. Love & Relationships: Compatibility tendencies and relationship advice
${profile.chineseName != null ? '6' : '5'}. Career & Wealth: Suitable career paths and financial prospects
${profile.chineseName != null ? '7' : '6'}. Health: Areas to watch and health maintenance advice
${profile.chineseName != null ? '8' : '7'}. Lucky Elements: Lucky colors, numbers, directions, and suitable activities

This is for entertainment purposes. Please write in a warm, professional, and encouraging tone.
''';
    } else {
      prompt = '''
당신은 전문 사주명리학자이자 오행 전문가입니다.

다음 정보를 바탕으로 상세한 사주 운세를 봐주세요:

이름: ${profile.name ?? '알 수 없음'}
${profile.chineseName != null ? '한자 이름: ${profile.chineseName}\n' : ''}생년월일: ${profile.birthDate!.year}년 ${profile.birthDate!.month}월 ${profile.birthDate!.day}일
출생시간: ${profile.birthTime!.format()}
성별: ${profile.gender ?? '알 수 없음'}
띠: ${profile.chineseZodiac ?? ''}
별자리: ${profile.zodiacSign ?? ''}
사주팔자: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}

다음 내용을 포함해주세요:
1. 사주팔자 분석: 년주, 월주, 일주, 시주 각각의 의미와 영향
2. 오행(목화토금수) 균형 분석: 어떤 기운이 강하고 약한지, 보완이 필요한 기운은 무엇인지
${profile.chineseName != null ? '3. 이름 분석: 한자 이름의 오행 속성과 사주와의 조화 여부, 이름이 사주를 얼마나 보완하는지\n' : ''}${profile.chineseName != null ? '4' : '3'}. 종합 운세: 전반적인 인생 경로, 강점과 약점
${profile.chineseName != null ? '5' : '4'}. 애정운 및 인간관계: 궁합 경향성, 연애 조언, 좋은 인연
${profile.chineseName != null ? '6' : '5'}. 사업운 및 재물운: 적합한 직업, 재물 운세, 투자 시기
${profile.chineseName != null ? '7' : '6'}. 건강운: 주의해야 할 건강 부위, 건강 관리 방법
${profile.chineseName != null ? '8' : '7'}. 행운의 요소: 행운의 색깔, 숫자, 방위, 적합한 활동

재미로 보는 것입니다. 따뜻하고 전문적이며 희망적인 톤으로 작성해주세요.
각 항목을 구체적이고 상세하게 작성하되, 너무 부정적이지 않게 균형있게 작성해주세요.
''';
    }

    // 사주 분석은 이미지 없이 텍스트만 사용
    return await _callChatGPT(prompt, []);
  }
}