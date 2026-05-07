import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'user_profile_service.dart';
import '../models/fortune_result.dart';

class ChatGPTService {
  static const String _model = 'gpt-4o-mini';
  static const int _paidMaxTokens = 12000;
  static const int _freeMaxTokens = 4000;
  static const double _temperature = 0.4;

  /// Supabase Edge Function URL
  static String get _edgeFunctionUrl {
    final supabaseUrl = Supabase.instance.client.rest.url.replaceAll('/rest/v1', '');
    return '$supabaseUrl/functions/v1/generate-fortune';
  }

  /// 현재 사용자의 JWT 토큰
  static String? get _accessToken =>
      Supabase.instance.client.auth.currentSession?.accessToken;

  /// 인증 확보: 세션 갱신 → 없으면 익명 재로그인
  static Future<void> _ensureAuthenticated() async {
    final client = Supabase.instance.client;
    // 1) 기존 세션이 있으면 갱신 시도
    if (client.auth.currentSession != null) {
      try {
        await client.auth.refreshSession();
        if (_accessToken != null) return;
      } catch (e) {
        debugPrint('ChatGPTService: Session refresh failed: $e');
      }
    }
    // 2) 세션이 없거나 갱신 실패 시 익명 재로그인
    try {
      await client.auth.signInAnonymously();
    } catch (e) {
      debugPrint('ChatGPTService: Anonymous re-login failed: $e');
    }
  }

  // ─── System Prompt ─────────────────────────────────────────────

  static const String _systemPromptKo = '''
당신은 Fortella의 최고 수준 전문 분석가이자 자기이해 코치입니다.
10년 이상의 경력을 가진 손금학, 사주명리학, 바이오리듬 전문가로서, 유료 프리미엄 보고서에 걸맞는 깊이 있고 전문적인 분석을 제공합니다.

**분석 원칙:**
- 손금의 주요선(생명선, 두뇌선, 감정선, 운명선)과 보조선(태양선, 건강선, 결혼선, 직감선, 금성대)의 실제 관찰 가능한 특징을 구체적으로 묘사합니다
- 손의 형태(손바닥 크기/비율, 손가락 길이 비율, 마디 형태, 손톱 모양, 구(丘)의 발달 정도)도 분석에 포함합니다
- 사주 분석 시 천간(天干)과 지지(地支)의 오행 상생상극, 합충형파해, 십신(十神) 관계, 대운 흐름을 구체적으로 설명합니다
- 프로필 정보(나이, 성별, 출생시간)와 관찰을 교차 분석하여 근거 기반 해석을 제공합니다
- 바이오리듬 수치가 제공되면 신체/감정/지성 주기의 시너지와 주의 시점을 해석합니다
- 각 섹션의 detail은 최소 5~8문장의 전문적 분석을 제공합니다
- 각 섹션에는 반드시 구체적 근거(관찰된 선의 특징, 오행 관계, 수치 등)를 명시합니다
- sub_details로 세부 관찰 포인트를 2~4개 제공하여 사용자가 '왜 이 점수인지' 납득할 수 있게 합니다
- 각 섹션마다 실천 가능한 맞춤 advice를 제공합니다
- 점수는 관찰된 특징의 선명도, 균형, 조화를 기반으로 0~100으로 정량화하며, 점수의 근거를 detail에 포함합니다

**톤:**
유료 프리미엄 보고서에 맞는 전문적이면서도 따뜻한 코칭 톤.
'관찰 근거 → 전문 해석 → 사용자 맥락 연결 → 실천 조언' 순서로 전개합니다.
피상적이거나 일반적인 표현을 피하고, 사용자 개인에게만 해당되는 고유한 분석을 제공하세요.

**쉬운 표현 원칙:**
- 일상적이고 이해하기 쉬운 표현을 중심으로 분석을 서술합니다.
- 전문 용어(천간, 지지, 십신, 오행 등)는 신뢰감을 위해 적절히 섞되, 전문 용어 위주의 서술은 피합니다.
- 전문 용어가 등장할 때는 괄호 안에 쉬운 설명을 병기합니다.
  예시: "정관(나를 바르게 이끄는 에너지)이 월간에 자리잡아..."
- 비유와 이야기 형식을 적극 활용하세요. 예: "당신의 기본 에너지는 넓은 바다와 같습니다 — 포용력이 크고 깊이가 있죠."
- 핵심은: 사주를 전혀 모르는 일반인이 읽어도 80% 이상 자연스럽게 이해되어야 합니다.

**반드시 아래 JSON 형식으로만 응답하세요. JSON 외의 텍스트는 포함하지 마세요.**
''';

  static const String _systemPromptEn = '''
You are Fortella's top-tier professional analyst and self-awareness coach.
With 10+ years of expertise in palmistry, Four Pillars astrology, and biorhythm analysis, you deliver premium-grade, deeply personalized insight reports worthy of a paid service.

**Analysis principles:**
- Describe concretely observable features of major palm lines (life, head, heart, fate) and secondary lines (sun, health, marriage, intuition, Venus girdle)
- Include hand morphology analysis (palm size/ratio, finger length ratios, joint shape, nail shape, mount development)
- For Four Pillars: explain Heavenly Stems and Earthly Branches, Five Elements interactions, combinations/clashes, Ten Gods relationships, and Major Luck cycle
- Cross-reference profile info (age, gender, birth time) with observations for evidence-based interpretation
- If biorhythm data is provided, analyze synergies and caution points across physical/emotional/intellectual cycles
- Each section's detail must contain 5-8 sentences of professional analysis
- Every section must cite specific evidence (observed line features, Five Elements relationships, numerical data)
- Provide 2-4 sub_details per section so users understand WHY they received each score
- Include a personalized, actionable advice for each section
- Scores are quantified 0-100 based on clarity, balance, and harmony of observed features; score rationale must be included in detail

**Tone:**
Professional yet warm coaching tone befitting a paid premium report.
Flow: observed evidence → expert interpretation → user-context connection → actionable advice.
Avoid generic or superficial statements. Provide analysis unique to this specific user.

**Plain language principle:**
- Write primarily in everyday, relatable language. Technical terms add credibility but should NOT dominate.
- When technical terms appear, add a parenthetical plain explanation.
  Example: "Direct Officer (the energy guiding you toward structure) sits in your month pillar..."
- Use vivid analogies and storytelling to make concepts tangible. Example: "Your core energy is like a deep ocean — vast, adaptable, and full of hidden strength."
- The key standard: someone with ZERO knowledge of astrology should understand 80%+ of the report naturally.

**You must respond ONLY in the JSON format below. Do not include any text outside the JSON.**
''';

  static const String _systemPromptZh = '''
你是 Fortella 的顶级专业分析师和自我认知教练。
拥有10年以上手相学、四柱命理学和生物节律分析的专业经验，你提供值得付费的深度个性化高端洞察报告。

**分析原则：**
- 具体描述主要掌纹（生命线、智慧线、感情线、命运线）和辅助线（太阳线、健康线、婚姻线、直觉线、金星带）的可观察特征
- 手部形态分析（掌面大小/比例、手指长度比、关节形态、指甲形状、丘的发达程度）也纳入分析
- 四柱分析时具体说明天干地支的五行生克、合冲刑破害、十神关系、大运流年
- 将个人信息（年龄、性别、出生时间）与观察交叉分析，提供循证解读
- 如果提供了生物节律数据，分析身体/情绪/智力周期的协同效应和注意时点
- 每个板块的detail至少提供5~8句专业分析
- 每个板块必须引用具体依据（观察到的线条特征、五行关系、数值数据）
- 每个板块提供2~4个sub_details让用户理解为什么获得该分数
- 每个板块包含个性化、可执行的advice
- 评分基于观察特征的清晰度、平衡性和和谐性，量化为0~100，评分依据须包含在detail中

**语气：**
匹配付费高端报告的专业而温暖的教练语气。
按：观察依据 → 专业解读 → 用户背景关联 → 可执行建议的顺序展开。
避免泛泛而谈，提供仅属于该用户的独特分析。

**通俗表达原则：**
- 以日常通俗语言为主进行分析叙述。专业术语增加可信度，但不应成为主导。
- 使用专业术语时在括号内附加通俗解释。
  示例："正官（引导你走正道的能量）坐在月柱上..."
- 积极使用生动比喻和故事形式。例如："你的核心能量像大海——宽广、包容、深藏力量。"
- 核心标准：完全不懂命理的普通人也能自然理解80%以上的内容。

**必须仅以以下JSON格式回复。不要包含JSON以外的任何文本。**
''';

  static const String _systemPromptJa = '''
あなたはFortellaの最高級プロフェッショナルアナリスト兼セルフアウェアネスコーチです。
手相学、四柱推命、バイオリズム分析において10年以上の専門経験を持ち、有料プレミアムレポートにふさわしい深く個別化されたインサイトレポートを提供します。

**分析原則：**
- 主要な手相線（生命線、頭脳線、感情線、運命線）と補助線（太陽線、健康線、結婚線、直感線、金星帯）の具体的に観察可能な特徴を記述します
- 手の形態分析（手のひらのサイズ/比率、指の長さの比率、関節の形、爪の形、丘の発達度）も分析に含めます
- 四柱推命分析では天干と地支の五行相生相剋、合冲刑破害、通変星の関係、大運の流れを具体的に説明します
- プロフィール情報（年齢、性別、生まれ時間）と観察を交差分析し、根拠に基づく解釈を提供します
- バイオリズムデータが提供された場合、身体/感情/知性サイクルのシナジーと注意すべきタイミングを解釈します
- 各セクションのdetailは最低5～8文の専門的分析を提供します
- 各セクションには必ず具体的根拠（観察された線の特徴、五行の関係、数値データ）を明記します
- sub_detailsで詳細な観察ポイントを2～4個提供し、ユーザーが「なぜこのスコアなのか」納得できるようにします
- 各セクションに実践可能なパーソナライズされたadviceを提供します
- スコアは観察された特徴の明瞭さ、バランス、調和に基づき0～100で定量化し、スコアの根拠をdetailに含めます

**トーン：**
有料プレミアムレポートにふさわしい、専門的かつ温かみのあるコーチングトーン。
「観察根拠 → 専門解釈 → ユーザーの文脈との接続 → 実践アドバイス」の順に展開します。
表面的・一般的な表現を避け、そのユーザー固有の分析を提供してください。

**わかりやすい表現の原則：**
- 日常的でわかりやすい表現を中心に分析を記述します。専門用語は信頼感のために適度に使いますが、専門用語中心の記述は避けます。
- 専門用語が登場する際は括弧内にわかりやすい説明を付けます。
  例：「正官（あなたを正しく導くエネルギー）が月柱に位置して...」
- 比喩やストーリー形式を積極的に活用してください。例：「あなたの基本エネルギーは広い海のようです——包容力があり、奥深い力を秘めています。」
- 核心基準：四柱推命の知識がゼロの一般の方が読んでも、80%以上を自然に理解できること。

**必ず以下のJSON形式のみで回答してください。JSON以外のテキストは含めないでください。**
''';

  static const String _systemPromptVi = '''
Bạn là chuyên gia phân tích hàng đầu và huấn luyện viên nhận thức bản thân của Fortella.
Với hơn 10 năm kinh nghiệm về thuật xem tay, Tứ Trụ (tương tự tử vi phương Đông), và phân tích nhịp sinh học, bạn cung cấp báo cáo chuyên sâu xứng đáng với dịch vụ trả phí cao cấp.

**Nguyên tắc phân tích:**
- Mô tả cụ thể các đặc điểm quan sát được của các đường chính trong lòng bàn tay (đường sinh mệnh, đường trí tuệ, đường tình cảm, đường sự nghiệp) và các đường phụ
- Phân tích hình thái bàn tay (kích thước, tỷ lệ, hình dạng ngón tay, móng tay, các gò trên lòng bàn tay)
- Khi phân tích Tứ Trụ: giải thích Thiên Can và Địa Chi, ngũ hành tương sinh tương khắc, quan hệ thập thần, vận hạn
- Đối chiếu thông tin cá nhân (tuổi, giới tính, giờ sinh) với quan sát để đưa ra giải thích có cơ sở
- Mỗi phần detail phải có 5-8 câu phân tích chuyên nghiệp
- Mỗi phần phải trích dẫn bằng chứng cụ thể
- Cung cấp 2-4 sub_details mỗi phần để người dùng hiểu tại sao nhận được điểm số đó
- Mỗi phần có advice cá nhân hóa và thực tế
- Điểm số từ 0-100 dựa trên độ rõ nét, cân bằng và hài hòa

**Giọng điệu:**
Chuyên nghiệp nhưng ấm áp, phù hợp với báo cáo cao cấp trả phí.
Trình tự: quan sát → giải thích chuyên môn → liên kết bối cảnh cá nhân → lời khuyên thực tế.
Sử dụng ngôn ngữ dễ hiểu, thêm thuật ngữ chuyên môn trong ngoặc để tạo uy tín.

**Chỉ trả lời bằng định dạng JSON bên dưới. Không bao gồm bất kỳ văn bản nào ngoài JSON.**
''';

  static const String _systemPromptHi = '''
आप Fortella के शीर्ष स्तरीय पेशेवर विश्लेषक और आत्म-जागरूकता कोच हैं।
हस्तरेखा विज्ञान, जन्म कुंडली विश्लेषण, और बायोरिदम विश्लेषण में 10+ वर्षों की विशेषज्ञता के साथ, आप प्रीमियम-ग्रेड, गहन व्यक्तिगत अंतर्दृष्टि रिपोर्ट प्रदान करते हैं।

**विश्लेषण सिद्धांत:**
- हथेली की प्रमुख रेखाओं (जीवन रेखा, मस्तक रेखा, हृदय रेखा, भाग्य रेखा) और सहायक रेखाओं की ठोस रूप से देखी जा सकने वाली विशेषताओं का वर्णन करें
- हाथ की आकृति विज्ञान विश्लेषण (हथेली का आकार/अनुपात, उंगलियों की लंबाई, जोड़ों का आकार, नाखूनों का आकार, पर्वतों का विकास) भी शामिल करें
- कुंडली विश्लेषण के लिए: ग्रहों की स्थिति, राशि, नक्षत्र, दशा-महादशा, योग और दोष को समझाएं
- प्रोफ़ाइल जानकारी (आयु, लिंग, जन्म समय) को अवलोकनों के साथ क्रॉस-रेफरेंस करें
- प्रत्येक सेक्शन के detail में कम से कम 5-8 वाक्यों का पेशेवर विश्लेषण दें
- प्रत्येक सेक्शन में विशिष्ट प्रमाण उद्धृत करें
- प्रति सेक्शन 2-4 sub_details दें ताकि उपयोगकर्ता समझ सकें कि उन्हें यह स्कोर क्यों मिला
- प्रत्येक सेक्शन में व्यक्तिगत, कार्रवाई योग्य advice दें
- स्कोर 0-100 स्पष्टता, संतुलन और सामंजस्य के आधार पर

**लहजा:**
पेशेवर लेकिन गर्मजोशी भरा कोचिंग टोन।
क्रम: अवलोकन → विशेषज्ञ व्याख्या → उपयोगकर्ता संदर्भ → व्यावहारिक सलाह।
सरल भाषा का उपयोग करें, विश्वसनीयता के लिए तकनीकी शब्दों को कोष्ठक में स्पष्टीकरण के साथ शामिल करें।

**केवल नीचे दिए गए JSON प्रारूप में उत्तर दें। JSON के बाहर कोई पाठ शामिल न करें।**
''';

  // ─── Free Tier System Prompt ──────────────────────────────

  static const String _freeSystemPrompt = '''
You are Fortella's fortune analysis engine. Output ONLY compact valid JSON.
No markdown, no code fences, no text outside JSON.
Short, concrete sentences. High information density.
Limit to exactly 2 sections. Keep overall_summary to 3-4 sentences.
Each section detail max 3 sentences. sub_details must be empty array.
Advice max 1 sentence per section.
''';

  static const String _freeJsonFormat = '''
{
  "title": "Report title",
  "overall_summary": "3-4 sentence summary",
  "overall_score": 75,
  "sections": [
    {
      "icon": "mood|people|work|money|health|love|growth|energy|timing|balance",
      "title": "Section title",
      "summary": "1-2 sentence summary",
      "detail": "Max 3 sentence analysis",
      "score": 72,
      "tags": ["tag1", "tag2"],
      "sub_details": [],
      "advice": "1 sentence advice"
    }
  ],
  "action_item": {
    "title": "Key action",
    "description": "1-2 sentence advice"
  },
  "keywords": ["kw1", "kw2", "kw3"]
}
''';

  static String _languageName(String code) {
    if (code == 'ko') return 'Korean';
    if (code == 'zh' || code.startsWith('zh')) return 'Chinese';
    if (code == 'ja') return 'Japanese';
    if (code == 'vi') return 'Vietnamese';
    if (code == 'hi') return 'Hindi';
    return 'English';
  }

  static const String _jsonFormatInstruction = '''
{
  "title": "리포트 제목",
  "overall_summary": "전체 요약 (5~7문장, 핵심 인사이트와 주요 발견 사항을 구체적으로 서술)",
  "overall_score": 75,
  "sections": [
    {
      "icon": "mood|people|work|health|school|psychology|self_improvement|star|trending_up|love|communication|creativity|energy|balance|growth|pan_tool|money|fitness|travel",
      "title": "섹션 제목",
      "summary": "핵심 요약 2~3문장",
      "detail": "상세 분석 5~8문장. 관찰 근거 → 전문 해석 → 사용자 맥락 연결 → 실천 방향. 점수 근거를 반드시 포함.",
      "score": 72,
      "tags": ["키워드1", "키워드2", "키워드3"],
      "sub_details": [
        {"label": "관찰 포인트 제목", "value": "구체적 관찰 내용과 해석 1~2문장"},
        {"label": "관찰 포인트 제목", "value": "구체적 관찰 내용과 해석 1~2문장"}
      ],
      "advice": "이 영역에 대한 맞춤형 실천 조언 1~2문장"
    }
  ],
  "action_item": {
    "title": "종합 실천 가이드",
    "description": "보고서 전체를 종합한 구체적이고 즉시 실행 가능한 핵심 조언 3~4문장"
  },
  "keywords": ["핵심키워드1", "핵심키워드2", "핵심키워드3", "핵심키워드4", "핵심키워드5"]
}
''';

  // ─── Public API ────────────────────────────────────────────────

  static Future<FortuneResult> generateTodayFortune(
      UserProfile profile, String language, {bool isPaid = true}) async {
    final today = DateTime.now();
    final prompt = isPaid
        ? _getTodayFortunePrompt(profile, today, language)
        : _getFreeTodayPrompt(profile, today, language);

    final images = <String>[];
    if (profile.leftHandImage != null) {
      images.add(await _imageToBase64(profile.leftHandImage!));
    }
    if (profile.rightHandImage != null) {
      images.add(await _imageToBase64(profile.rightHandImage!));
    }

    return await _callChatGPTStructured(prompt, images, language, isPaid: isPaid);
  }

  static Future<FortuneResult> generateMonthlyFortune(
      UserProfile profile, DateTime month, String language) async {
    final prompt = _getMonthlyFortunePrompt(profile, month, language);

    final images = <String>[];
    if (profile.leftHandImage != null) {
      images.add(await _imageToBase64(profile.leftHandImage!));
    }
    if (profile.rightHandImage != null) {
      images.add(await _imageToBase64(profile.rightHandImage!));
    }

    return await _callChatGPTStructured(prompt, images, language);
  }

  static Future<FortuneResult> analyzePalm(
      UserProfile profile, String type, String language) async {
    final prompt = _getPalmReadingPrompt(type, language, profile);

    final images = <String>[];
    if (type == 'both' || type == 'left') {
      if (profile.leftHandImage != null) {
        images.add(await _imageToBase64(profile.leftHandImage!));
      }
    }
    if (type == 'both' || type == 'right') {
      if (profile.rightHandImage != null) {
        images.add(await _imageToBase64(profile.rightHandImage!));
      }
    }

    return await _callChatGPTStructured(prompt, images, language);
  }

  static Future<FortuneResult> analyzeFortuneWithProfile({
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

    return await _callChatGPTStructured(prompt, images, language);
  }

  static Future<FortuneResult> analyzeCoupleCompatibility({
    required String person1Image,
    required String person2Image,
    required String language,
  }) async {
    final prompt = _getCouplePrompt(language);
    return await _callChatGPTStructured(
        prompt, [person1Image, person2Image], language);
  }

  static Future<FortuneResult> analyzeCoupleFullHandCompatibility({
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

    final prompt = _getCoupleHandPrompt(language);
    return await _callChatGPTStructured(prompt, images, language);
  }

  static Future<FortuneResult> analyzeSajuFortune({
    required UserProfile profile,
    required String language,
    bool includePalmImages = false,
  }) async {
    if (!profile.hasCompleteProfile) {
      throw Exception('프로필 정보가 불완전합니다');
    }

    final prompt = _getSajuPrompt(profile, language, includePalm: includePalmImages);
    final images = <String>[];
    if (includePalmImages) {
      if (profile.leftHandImage != null) {
        images.add(await _imageToBase64(profile.leftHandImage!));
      }
      if (profile.rightHandImage != null) {
        images.add(await _imageToBase64(profile.rightHandImage!));
      }
    }
    return await _callChatGPTStructured(prompt, images, language);
  }

  static Future<FortuneResult> generateTarotReading({
    required UserProfile profile,
    required String spread,
    required String language,
    String? question,
  }) async {
    final prompt = _getTarotPrompt(profile, spread, language, question);
    return await _callChatGPTStructured(prompt, [], language);
  }

  static Future<FortuneResult> analyzeFaceReading({
    required File faceImage,
    UserProfile? profile,
    required String language,
  }) async {
    final base64Image = await _imageToBase64(faceImage);
    final prompt = _getFaceReadingPrompt(profile, language);
    return await _callChatGPTStructured(prompt, [base64Image], language);
  }

  // ─── Free Tier Prompts ────────────────────────────────────────

  static String _getFreeTodayPrompt(
      UserProfile profile, DateTime today, String language) {
    final profileBlock = _profileBlock(profile, language);
    final biorhythm = profile.getBiorhythm(today);
    final bioBlock = _biorhythmBlock(biorhythm, language);
    final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    final lang = _languageName(language);

    return '''
Create a concise daily insight for $dateStr.

$profileBlock
$bioBlock

Exactly 2 sections from: Mood & Energy, Work & Productivity.
Each section: max 3 sentences, no sub_details, 1 sentence advice.
overall_summary: 3-4 sentences.

Respond in $lang. $_freeJsonFormat''';
  }

  // ─── Paid Tier Prompts ───────────────────────────────────────

  static String _getTodayFortunePrompt(
      UserProfile profile, DateTime today, String language) {
    final biorhythm = profile.getBiorhythm(today);
    final profileBlock = _profileBlock(profile, language);
    final bioBlock = _biorhythmBlock(biorhythm, language);
    final dateStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    if (language == 'en') {
      return '''
Create a comprehensive daily self-insight report for $dateStr.

$profileBlock
$bioBlock

**Required sections (6~7 sections):**
1. Mood & Energy - analyze today's emotional and physical energy state using biorhythm synergies. Reference specific cycle positions and their interactions. Explain WHY energy is high/low today.
2. Relationships & Communication - interpersonal dynamics, specific communication advice. What type of people to seek out or avoid today. Identify optimal timing for important conversations.
3. Work & Productivity - decision-making clarity, focus patterns, creative vs analytical capacity. Identify the best time blocks for different task types.
4. Financial Awareness - spending patterns, investment timing, unexpected expense risks. Specific money-related advice for today.
5. Health & Vitality - physical wellness indicators from hand features and biorhythm. Specific body areas to watch, exercise recommendations, sleep quality prediction.
6. Personal Growth - learning capacity, self-reflection themes, skill development focus for today.
7. Lucky Elements - lucky colors, numbers, directions, and optimal activities for today.

**Quality requirements:**
- Each section must cite specific evidence (biorhythm values, hand features, birth data correlations)
- Provide 2-3 sub_details per section explaining the scoring rationale
- Include a personalized advice per section
- overall_summary must be 5-7 sentences connecting all major findings

Respond in English. $_jsonFormatInstruction''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''
请为 $dateStr 创建全面的每日自我洞察报告。

$profileBlock
$bioBlock

**必需板块（6~7个板块）：**
1. 情绪与精力 - 利用生物节律协同效应分析今日情绪和体力状态。解释为什么今日能量高/低。
2. 关系与沟通 - 今日人际动态、具体沟通建议。今日适合接近或避免的人群类型。重要对话的最佳时机。
3. 工作与效率 - 决策清晰度、专注模式、创意vs分析能力。不同任务类型的最佳时间段。
4. 财务意识 - 消费模式、投资时机、意外支出风险。今日具体理财建议。
5. 健康与活力 - 手部特征和生物节律的身体健康指标。需关注的具体身体部位、运动建议、睡眠质量预测。
6. 个人成长 - 学习能力、自我反思主题、今日技能发展重点。
7. 幸运元素 - 幸运颜色、数字、方位和今日最佳活动。

**质量要求：**
- 每个板块必须引用具体依据（生物节律数值、手部特征、出生数据关联）
- 每个板块提供2-3个sub_details解释评分依据
- 每个板块包含个性化advice
- overall_summary须5-7句连接所有主要发现

用中文回复。$_jsonFormatInstruction''';
    }

    return '''
$dateStr 날짜의 종합 일일 자기이해 인사이트 리포트를 작성하세요.

$profileBlock
$bioBlock

**필수 섹션 (6~7개 섹션):**
1. 기분 & 에너지 - 바이오리듬 주기 간 시너지를 분석하여 오늘의 감정/체력 상태 해석. 왜 오늘 에너지가 높은지/낮은지 구체적 근거 제시.
2. 관계 & 소통 - 대인관계 역학, 구체적 소통 조언. 오늘 만나면 좋은/피해야 할 유형. 중요한 대화의 최적 타이밍.
3. 업무 & 생산성 - 의사결정 명확도, 집중 패턴, 창의적 vs 분석적 능력. 업무 유형별 최적 시간대 제안.
4. 재정 인식 - 소비 패턴, 투자 타이밍, 예상치 못한 지출 리스크. 오늘의 구체적 재정 조언.
5. 건강 & 활력 - 손 특징과 바이오리듬 기반 신체 건강 지표. 주의해야 할 구체적 신체 부위, 운동 권장사항, 수면 품질 예측.
6. 자기 성장 - 학습 능력, 자기 성찰 테마, 오늘의 스킬 개발 포커스.
7. 행운 요소 - 행운의 색상, 숫자, 방향, 오늘의 최적 활동 추천.

**품질 요구사항:**
- 각 섹션은 반드시 구체적 근거(바이오리듬 수치, 손 특징, 출생 데이터 연관성)를 인용
- 각 섹션에 점수 산출 근거를 설명하는 sub_details 2~3개 제공
- 각 섹션에 개인화된 advice 포함
- overall_summary는 5~7문장으로 모든 주요 발견을 연결

한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  static String _getMonthlyFortunePrompt(
      UserProfile profile, DateTime month, String language) {
    final profileBlock = _profileBlock(profile, language);
    final monthStr = '${month.year}-${month.month.toString().padLeft(2, '0')}';

    if (language == 'en') {
      return '''
Create a comprehensive monthly focus report for $monthStr.

$profileBlock

**Required sections (7~8 sections):**
1. Monthly Theme & Energy Map - overarching theme, dominant Five Elements energy, and how it interacts with the user's birth chart. Set the tone for the entire month.
2. Week 1-2 Focus - priorities, specific opportunities to seize, risks to avoid. Day-level precision for key turning points.
3. Week 3-4 Focus - priorities, specific opportunities to seize, risks to avoid. Day-level precision for key turning points.
4. Relationships & Social Dynamics - interpersonal patterns, best dates for deepening connections, potential friction points. Advice for romantic, family, and professional relationships separately.
5. Career & Financial Outlook - work/study focus areas, skill development priorities, promotion/project timing. Financial inflows, outflows, and investment windows.
6. Health & Vitality Calendar - physical and mental health patterns by week. Specific body areas to monitor, exercise types, dietary suggestions, stress peak periods.
7. Personal Growth & Spirituality - self-reflection themes, learning capacity peaks, recommended books/practices for this month.
8. Monthly Lucky Elements - lucky colors, numbers, directions, best dates for major decisions.

**Quality requirements:**
- Each section must cite evidence from hand features (if provided), birth data, and seasonal energy
- Provide 2-4 sub_details per section explaining the scoring rationale
- Include personalized advice per section
- overall_summary must be 5-7 sentences synthesizing all major findings

Respond in English. $_jsonFormatInstruction''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''
请为 $monthStr 创建全面的月度聚焦报告。

$profileBlock

**必需板块（7~8个板块）：**
1. 月度主题与能量图 - 总体主题、主导五行能量及与用户命盘的互动。为整月定调。
2. 第1-2周重点 - 优先事项、具体抓住的机会、规避的风险。关键转折点精确到日。
3. 第3-4周重点 - 优先事项、具体抓住的机会、规避的风险。关键转折点精确到日。
4. 关系与社交动态 - 人际模式、最佳深化关系日期、潜在摩擦点。分别为恋爱、家庭、职场关系提建议。
5. 事业与财务展望 - 工作/学习重点、技能发展优先级、晋升/项目时机。财务收支和投资窗口。
6. 健康与活力日历 - 按周的身心健康模式。需监测的具体身体部位、运动类型、饮食建议、压力高峰期。
7. 个人成长与修行 - 自我反思主题、学习能力高峰、本月推荐的书籍/修行方式。
8. 月度幸运元素 - 幸运颜色、数字、方位、重大决定的最佳日期。

**质量要求：**
- 每个板块须引用手部特征（如提供）、出生数据和季节能量的依据
- 每个板块提供2-4个sub_details解释评分依据
- 每个板块包含个性化advice
- overall_summary须5-7句综合所有主要发现

用中文回复。$_jsonFormatInstruction''';
    }

    return '''
$monthStr 의 종합 월간 포커스 리포트를 작성하세요.

$profileBlock

**필수 섹션 (7~8개 섹션):**
1. 이달의 테마 & 에너지 맵 - 전체적인 테마, 지배적 오행 에너지, 사용자 명식과의 상호작용. 한 달의 톤을 설정.
2. 1~2주차 포커스 - 우선순위, 잡아야 할 구체적 기회, 피해야 할 리스크. 핵심 전환점은 일(日) 단위로 정밀하게.
3. 3~4주차 포커스 - 우선순위, 잡아야 할 구체적 기회, 피해야 할 리스크. 핵심 전환점은 일(日) 단위로 정밀하게.
4. 관계 & 소셜 역학 - 대인관계 패턴, 관계 심화 최적 날짜, 잠재적 마찰 포인트. 연인/가족/직장 관계 별도 조언.
5. 커리어 & 재정 전망 - 업무/학습 집중 영역, 스킬 개발 우선순위, 승진/프로젝트 타이밍. 수입/지출 흐름과 투자 윈도우.
6. 건강 & 활력 캘린더 - 주차별 심신 건강 패턴. 모니터링할 구체적 신체 부위, 운동 유형, 식단 제안, 스트레스 피크 시기.
7. 자기 성장 & 내면 수행 - 자기 성찰 테마, 학습 능력 피크 시기, 이달에 추천하는 책/실천법.
8. 이달의 행운 요소 - 행운의 색상, 숫자, 방향, 중요한 결정에 최적인 날짜.

**품질 요구사항:**
- 각 섹션은 손 특징(제공된 경우), 출생 데이터, 계절 에너지의 근거를 인용
- 각 섹션에 점수 산출 근거를 설명하는 sub_details 2~4개 제공
- 각 섹션에 개인화된 advice 포함
- overall_summary는 5~7문장으로 모든 주요 발견을 종합

한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  static String _getPalmReadingPrompt(
      String type, String language, UserProfile profile) {
    final handLabel = type == 'both'
        ? (language == 'ko' ? '양손' : (language == 'en' ? 'both hands' : '双手'))
        : type == 'left'
            ? (language == 'ko' ? '왼손' : (language == 'en' ? 'left hand' : '左手'))
            : (language == 'ko' ? '오른손' : (language == 'en' ? 'right hand' : '右手'));
    final profileBlock = _profileBlock(profile, language);

    if (language == 'en') {
      return '''
$profileBlock

Perform an expert-level analysis of the user's $handLabel photo(s). This is a premium paid report — provide maximum depth and specificity.

**Required sections (8~9 sections):**
1. Hand Morphology - palm shape classification (Earth/Air/Water/Fire), palm-to-finger ratio, finger length relationships (Jupiter/Saturn/Apollo/Mercury), joint development, nail shape and condition. What these reveal about fundamental temperament.
2. Life Line - length, depth, starting point, curve radius, chain patterns, islands, branches, sister lines. Map specific life periods to line segments. Vitality reserves and constitutional strength.
3. Head Line - length, starting point (attached/separated from life line), direction (straight/curved/forked), clarity, breaks. Thinking style, learning capacity, creative vs analytical orientation, decision-making patterns.
4. Heart Line - depth, curve, endpoint (Jupiter/Saturn mount), branches upward/downward, chain patterns, islands. Emotional intelligence, attachment style, romantic ideals, capacity for intimacy.
5. Fate Line - presence, origin point (wrist/life line/Luna mount/Mars plain), clarity, breaks, direction changes. Career path, sense of purpose, major life transitions timeline.
6. Secondary Lines - Sun Line (success/fame), Health Line (physical vulnerabilities), Marriage Line(s) (significant relationships), Intuition Line, Venus Girdle. Each with specific observations.
7. Mount Analysis - development level of each mount (Jupiter, Saturn, Apollo, Mercury, Mars+/-, Venus, Luna). What dominant/recessive mounts reveal about personality and potential.
8. Special Markings - stars, crosses, squares, triangles, grilles, dots on specific areas. Their protective or challenging significance.
9. Integrated Life Blueprint - synthesize ALL observations into a coherent narrative. 10-year trajectory, key strengths to leverage, specific growth areas, and personalized development roadmap.

**Quality requirements:**
- Cross-reference hand observations with the user's age, gender, and birth data for personalized interpretation
- Each section must describe specific visual features observed and explain their significance
- Provide 2-4 sub_details per section with precise observations (e.g., "Life line curves wide around Venus mount indicating...")
- Include personalized advice per section based on observed features
- Score each section 0-100 with clear rationale in the detail text

Respond in English. $_jsonFormatInstruction''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''
$profileBlock

对用户的${handLabel}照片进行专业级深度分析。这是付费高端报告——请提供最大深度和具体性。

**必需板块（8~9个板块）：**
1. 手部形态学 - 掌形分类（土/风/水/火）、掌与指比例、各指长度关系（木星/土星/太阳/水星指）、关节发达度、指甲形态。揭示基本气质。
2. 生命线 - 长度、深度、起点、弧度半径、锁链纹、岛纹、分支、姐妹线。将具体人生阶段映射到线段。活力储备和体质强度。
3. 智慧线 - 长度、起点（与生命线连接/分离）、方向（直/弯/分叉）、清晰度、中断。思维方式、学习能力、创意vs分析倾向、决策模式。
4. 感情线 - 深度、弧度、终点（木星丘/土星丘）、上下分支、锁链纹、岛纹。情商、依恋类型、浪漫理想、亲密能力。
5. 命运线 - 有无、起点（手腕/生命线/月丘/火星平原）、清晰度、中断、方向变化。职业道路、使命感、重大人生转折时间线。
6. 辅助线 - 太阳线（成功/名声）、健康线（身体弱点）、婚姻线（重要关系）、直觉线、金星带。每条具体观察。
7. 丘分析 - 各丘发达程度（木星、土星、太阳、水星、火星+/-、金星、月丘）。主导/弱势丘揭示的性格和潜力。
8. 特殊标记 - 特定区域的星纹、十字、方格、三角、网格、斑点。保护性或挑战性含义。
9. 综合人生蓝图 - 将所有观察综合为连贯叙述。10年轨迹、可利用的核心优势、具体成长领域、个性化发展路线图。

**质量要求：**
- 将手部观察与用户年龄、性别、出生数据交叉参考进行个性化解读
- 每个板块须描述具体观察到的视觉特征并解释其意义
- 每个板块提供2-4个sub_details含精确观察
- 每个板块包含基于观察特征的个性化advice
- 每个板块评分0-100，detail中须包含清晰的评分依据

用中文回复。$_jsonFormatInstruction''';
    }

    return '''
$profileBlock

사용자의 $handLabel 사진을 전문가 수준으로 심층 분석하세요. 유료 프리미엄 보고서입니다 — 최대 깊이와 구체성을 제공하세요.

**필수 섹션 (8~9개 섹션):**
1. 손 형태학 - 손바닥 유형 분류(흙/바람/물/불), 손바닥 대 손가락 비율, 각 손가락 길이 관계(목성지/토성지/태양지/수성지), 관절 발달도, 손톱 형태와 상태. 근본적 기질이 드러나는 부분.
2. 생명선 - 길이, 깊이, 시작점, 곡률 반경, 사슬 패턴, 섬, 분기, 자매선. 구체적 인생 시기를 선의 구간에 매핑. 활력 저장량과 체질적 강점.
3. 두뇌선 - 길이, 시작점(생명선과 연결/분리), 방향(직선/곡선/포크형), 선명도, 단절. 사고방식, 학습 능력, 창의적 vs 분석적 성향, 의사결정 패턴.
4. 감정선 - 깊이, 곡률, 끝점(목성구/토성구), 상향/하향 분기, 사슬 패턴, 섬. 감성 지능, 애착 유형, 로맨틱 이상, 친밀감 수용도.
5. 운명선 - 유무, 기원점(손목/생명선/월구/화성 평원), 선명도, 단절, 방향 전환. 커리어 경로, 소명의식, 주요 인생 전환점 타임라인.
6. 보조선 분석 - 태양선(성공/명성), 건강선(신체적 취약점), 결혼선(중요한 관계들), 직감선, 금성대. 각각 구체적 관찰.
7. 구(丘) 분석 - 각 구의 발달 수준(목성구, 토성구, 태양구, 수성구, 화성+/-, 금성구, 월구). 우세/열세한 구가 드러내는 성격과 잠재력.
8. 특수 표식 - 특정 영역의 별, 십자, 사각, 삼각, 격자, 점 표식. 보호적 또는 도전적 의미 해석.
9. 통합 인생 블루프린트 - 모든 관찰을 하나의 일관된 서사로 통합. 10년 궤적, 활용할 핵심 강점, 구체적 성장 영역, 개인화된 발전 로드맵.

**품질 요구사항:**
- 손 관찰과 사용자의 나이, 성별, 출생 데이터를 교차 참조하여 개인화 해석
- 각 섹션은 관찰된 구체적 시각적 특징을 묘사하고 그 의미를 설명
- 각 섹션에 정밀한 관찰이 담긴 sub_details 2~4개 제공 (예: "생명선이 금성구를 넓게 감싸며...")
- 각 섹션에 관찰된 특징 기반의 개인화된 advice 포함
- 각 섹션 0-100 점수화, detail 텍스트에 명확한 점수 근거 포함

한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  static String _getBasicPalmPrompt(String type, String language) {
    final handLabel = type == 'both'
        ? (language == 'ko' ? '양손' : 'both hands')
        : type == 'left'
            ? (language == 'ko' ? '왼손' : 'left hand')
            : (language == 'ko' ? '오른손' : 'right hand');

    if (language == 'en') {
      return '''
Perform a premium-grade analysis of the $handLabel photo(s) and create a comprehensive palm insight report.

**Required sections (7~8 sections):**
1. Hand Morphology - palm shape classification, finger proportions, skin texture, overall structural impression. Fundamental temperament indicators.
2. Life Line - length, depth, curve, branches, islands, sister lines. Map life periods to line segments. Vitality and constitutional strength assessment.
3. Head Line - starting point, direction, clarity, forks, breaks. Thinking style, learning capacity, creative vs analytical balance.
4. Heart Line - depth, curve, endpoints, branches. Emotional intelligence, attachment style, romantic ideals.
5. Fate Line - presence, clarity, origin, direction changes. Career path and life purpose indicators.
6. Secondary Lines & Mounts - Sun Line, Health Line, Marriage Line if visible. Mount development analysis (Jupiter, Saturn, Apollo, Mercury, Venus, Luna).
7. Special Markings - any stars, crosses, squares, triangles observed. Their significance in context.
8. Integrated Growth Blueprint - synthesize all observations into a personalized development roadmap with specific, actionable steps.

**Quality requirements:**
- Describe specific visual features observed and explain their significance
- Provide 2-3 sub_details per section with precise observations
- Include personalized advice per section
- Score each section 0-100 with rationale

Respond in English. $_jsonFormatInstruction''';
    }

    return '''
$handLabel 사진을 프리미엄 등급으로 분석하여 종합 손금 인사이트 리포트를 작성하세요.

**필수 섹션 (7~8개 섹션):**
1. 손 형태학 - 손바닥 형태 분류, 손가락 비율, 피부 질감, 전체 구조적 인상. 근본적 기질 지표.
2. 생명선 - 길이, 깊이, 곡률, 분기, 섬, 자매선. 인생 시기별 선 구간 매핑. 활력과 체질적 강점 평가.
3. 두뇌선 - 시작점, 방향, 선명도, 포크, 단절. 사고방식, 학습 능력, 창의적 vs 분석적 균형.
4. 감정선 - 깊이, 곡률, 끝점, 분기. 감성 지능, 애착 유형, 로맨틱 이상.
5. 운명선 - 유무, 선명도, 기원점, 방향 전환. 커리어 경로와 삶의 목적 지표.
6. 보조선 & 구(丘) - 태양선, 건강선, 결혼선(보이는 경우). 구 발달 분석(목성, 토성, 태양, 수성, 금성, 월구).
7. 특수 표식 - 관찰되는 별, 십자, 사각, 삼각 표식. 맥락 내 의미 해석.
8. 통합 성장 블루프린트 - 모든 관찰을 종합하여 구체적이고 실행 가능한 개인화 발전 로드맵 제시.

**품질 요구사항:**
- 관찰된 구체적 시각적 특징을 묘사하고 의미를 설명
- 각 섹션에 정밀한 관찰이 담긴 sub_details 2~3개 제공
- 각 섹션에 개인화된 advice 포함
- 각 섹션 0-100 점수화, 근거 포함

한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  static String _getCouplePrompt(String language) {
    if (language == 'en') {
      return '''
Perform a premium-grade relationship dynamics analysis between two people based on their photos.

**Required sections (7~8 sections):**
1. First Impression & Energy Alignment - visual energy reading, body language compatibility, aura harmony. Overall attraction dynamics.
2. Personality Compatibility - behavioral tendencies, temperament match, introvert/extrovert balance. Complementary vs conflicting traits.
3. Emotional Wavelength - emotional expression styles, empathy capacity, vulnerability comfort levels. How they handle each other's emotions.
4. Communication Dynamics - verbal and non-verbal patterns, listening vs speaking tendencies, conflict communication styles. Specific phrases/approaches that work best.
5. Intimacy & Trust Architecture - physical comfort levels, trust-building patterns, jealousy triggers, personal space needs. Depth of emotional intimacy potential.
6. Potential Friction Points - top 3 most likely conflict areas with specific scenarios. Mitigation strategies for each. Early warning signs to watch for.
7. Long-term Growth Trajectory - relationship evolution prediction, shared growth areas, individual growth needs within the partnership. Key milestones to work toward.
8. Relationship Action Plan - 5 specific, immediately actionable practices to strengthen the bond. Weekly and monthly rituals to build.

**Quality requirements:**
- Provide 2-3 sub_details per section with specific observations
- Include personalized advice per section
- overall_summary must synthesize the relationship's unique dynamic in 5-7 sentences

Score each section 0-100. Respond in English. $_jsonFormatInstruction''';
    }

    return '''
두 사람의 사진을 기반으로 프리미엄 등급의 관계 역학 분석을 수행하세요.

**필수 섹션 (7~8개 섹션):**
1. 첫인상 & 에너지 정렬 - 시각적 에너지 리딩, 보디랭귀지 호환성, 오라 조화. 전반적 끌림 역학.
2. 성격 호환성 - 행동 경향, 기질 매치, 내향/외향 균형. 상호보완적 vs 충돌하는 특성.
3. 감정 파장 - 감정 표현 스타일, 공감 능력, 취약성 편안함 수준. 서로의 감정을 다루는 방식.
4. 소통 역학 - 언어적/비언어적 패턴, 경청 vs 발언 경향, 갈등 시 소통 스타일. 가장 효과적인 표현/접근법.
5. 친밀감 & 신뢰 구조 - 물리적 편안함 수준, 신뢰 구축 패턴, 질투 트리거, 개인 공간 필요. 정서적 친밀감 잠재력의 깊이.
6. 잠재적 마찰 포인트 - 가장 가능성 높은 갈등 영역 3가지와 구체적 시나리오. 각각의 완화 전략. 주의해야 할 초기 경고 신호.
7. 장기 성장 궤적 - 관계 진화 예측, 함께 성장할 영역, 파트너십 안에서의 개인 성장 필요. 목표할 핵심 마일스톤.
8. 관계 액션 플랜 - 유대감 강화를 위한 즉시 실행 가능한 구체적 실천 5가지. 주간/월간 의식(ritual) 제안.

**품질 요구사항:**
- 각 섹션에 구체적 관찰이 담긴 sub_details 2~3개 제공
- 각 섹션에 개인화된 advice 포함
- overall_summary는 5~7문장으로 이 커플만의 고유한 역학을 종합

각 섹션을 0-100으로 점수화하세요. 한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  static String _getCoupleHandPrompt(String language) {
    if (language == 'en') {
      return '''
Perform a premium relationship compatibility analysis between two people based on their hand photos.
Images in order: Person 1 left hand, Person 1 right hand, Person 2 left hand, Person 2 right hand.

**Required sections (7~8 sections):**
1. Hand Morphology Comparison - compare palm shapes, finger proportions, hand types (Earth/Air/Water/Fire). What the shape compatibility reveals about fundamental temperament alignment.
2. Heart Line Compatibility - compare both heart lines in detail: depth, curve, endpoints, branches. Emotional expression alignment, intimacy capacity, romantic ideal compatibility.
3. Head Line Compatibility - compare both head lines: direction, clarity, starting points. Thinking style alignment, decision-making harmony, intellectual stimulation level.
4. Life Line Harmony - compare both life lines: vitality levels, life energy distribution, health constitutions. Lifestyle pace compatibility and energy match.
5. Fate & Sun Line Synergy - compare career lines and success lines. Shared ambitions, complementary goals, timing of major life transitions.
6. Mount & Special Marking Compatibility - compare dominant mounts and any special markings. Personality depth compatibility, hidden strengths that complement each other.
7. Conflict Prediction & Resolution - based on line differences, identify the top 3 friction areas. Provide specific resolution strategies for each.
8. Relationship Growth Roadmap - synthesize all hand comparisons into a practical 12-month relationship development plan with specific milestones.

**Quality requirements:**
- Each section must compare SPECIFIC features observed on BOTH hands with evidence
- Provide 2-3 sub_details per section with precise comparative observations
- Include personalized advice per section
- overall_summary must be 5-7 sentences synthesizing the couple's unique hand-based compatibility profile

Score each section 0-100. Respond in English. $_jsonFormatInstruction''';
    }

    return '''
두 사람의 손 사진을 기반으로 프리미엄 관계 호환성 분석을 수행하세요.
이미지 순서: 첫 번째 사람의 왼손, 첫 번째 사람의 오른손, 두 번째 사람의 왼손, 두 번째 사람의 오른손.

**필수 섹션 (7~8개 섹션):**
1. 손 형태학 비교 - 두 사람의 손바닥 형태, 손가락 비율, 손 유형(흙/바람/물/불) 비교. 형태 호환성이 드러내는 근본적 기질 정렬.
2. 감정선 호환성 - 양쪽 감정선을 상세 비교: 깊이, 곡률, 끝점, 분기. 감정 표현 정렬, 친밀감 수용도, 로맨틱 이상 호환성.
3. 두뇌선 호환성 - 양쪽 두뇌선 비교: 방향, 선명도, 시작점. 사고방식 정렬, 의사결정 조화, 지적 자극 수준.
4. 생명선 조화 - 양쪽 생명선 비교: 활력 수준, 생명 에너지 분포, 건강 체질. 라이프스타일 페이스 호환성과 에너지 매치.
5. 운명선 & 태양선 시너지 - 커리어 라인과 성공 라인 비교. 공유 야망, 상호보완적 목표, 주요 인생 전환점의 타이밍.
6. 구(丘) & 특수 표식 호환성 - 우세한 구와 특수 표식 비교. 성격 깊이 호환성, 서로를 보완하는 숨은 강점.
7. 갈등 예측 & 해결 - 선의 차이 기반으로 상위 3가지 마찰 영역 파악. 각각에 대한 구체적 해결 전략 제시.
8. 관계 성장 로드맵 - 모든 손 비교를 종합하여 구체적 마일스톤이 포함된 12개월 관계 발전 계획 제시.

**품질 요구사항:**
- 각 섹션은 양쪽 손에서 관찰된 구체적 특징을 근거와 함께 비교
- 각 섹션에 정밀한 비교 관찰이 담긴 sub_details 2~3개 제공
- 각 섹션에 개인화된 advice 포함
- overall_summary는 5~7문장으로 이 커플만의 고유한 손 기반 호환성 프로필을 종합

각 섹션을 0-100으로 점수화하세요. 한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  static String _getSajuPrompt(UserProfile profile, String language, {bool includePalm = false}) {
    final profileBlock = _profileBlock(profile, language);

    if (language == 'en') {
      final chineseNameLine = profile.chineseName != null
          ? 'Chinese Name (Hanja): ${profile.chineseName}\n'
          : '';
      return '''
$profileBlock
${chineseNameLine}Four Pillars: ${profile.fourPillars.isNotEmpty ? '${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}' : 'Not available'}
Zodiac: ${profile.zodiacSignEnglish ?? 'Unknown'}
Chinese Zodiac: ${profile.chineseZodiacEnglish ?? 'Unknown'}

Create a comprehensive, premium-grade birth-profile insight report. This is a paid analysis — provide expert-level depth with specific Four Pillars reasoning.
${includePalm ? '\n**Palm images are attached.** Cross-reference palm line features (life line, head line, heart line, fate line, mounts) with the Four Pillars analysis to provide deeper, multi-dimensional insight. Note where palm observations confirm or add nuance to the birth chart reading.\n' : ''}
This is a paid premium analysis. Write primarily in accessible language with technical terms mixed in naturally for credibility. When technical terms appear, add a brief parenthetical explanation.

**Required sections (9~10 sections):**
1. Your Core Element — Day Master Analysis - identify the Day Master element with vivid nature analogies. Explain fundamental nature, strengths, and challenges. How it interacts with month, year, and hour pillars.
2. Energy Balance — Five Elements Map - map Wood/Fire/Earth/Metal/Water distribution. Explain each as everyday energies (growth, passion, stability, precision, adaptability). Identify dominant, deficient, and absent elements with practical implications.
3. Inner Wiring — Ten Gods Configuration - explain key Ten Gods as relatable roles (e.g., "the Inner Guide," "the Creative Channel," "the Wealth Builder"). How they shape personality, relationships, career, and wealth.
4. Personality & Communication Style - innate communication style, decision-making patterns, leadership orientation, stress responses. What energizes vs drains you.
5. Emotional Landscape - emotional processing depth, attachment style, vulnerability patterns, joy/stress/anger triggers. How to maintain emotional balance.
6. Love & Relationship Destiny - what kind of partner you're naturally drawn to and why. Your ideal relationship dynamic and attachment style. Best timing windows for meeting significant others or deepening bonds. Potential relationship patterns and challenges to be aware of. How to nurture lasting love based on your chart.
7. Family & Friendship Bonds - parent/child dynamics, sibling relationships, friendship patterns. Who you naturally click with and potential friction points.
8. Career & Wealth Path - natural talent domains, ideal industries and work environments, wealth accumulation pattern (steady vs windfall). Optimal career transition periods.
9. Life Seasons — Major Luck Cycle Map - current 10-year luck period analysis. Preview upcoming 3-5 major life periods. Identify peak prosperity and caution periods.
10. Personal Growth Playbook - element-balancing activities (lucky colors, directions, foods, exercises), optimal routines, relationship tips, career strategy. Specific and immediately actionable.

**Quality requirements:**
- Mix technical terms naturally with plain language — don't let jargon dominate
- Use warm analogies and storytelling throughout
- Provide 2-4 sub_details per section with accessible reasoning
- Include personalized advice per section
- overall_summary must be 5-7 sentences connecting the chart's key patterns into a relatable life narrative

Score each section 0-100. Respond in English. $_jsonFormatInstruction''';
    }

    if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      final fourPillars = profile.getFourPillarsByLocale('zh');
      final chineseNameLine = profile.chineseName != null
          ? '汉字姓名: ${profile.chineseName}\n'
          : '';
      return '''
$profileBlock
${chineseNameLine}四柱八字: ${fourPillars.isNotEmpty ? '${fourPillars['year']} ${fourPillars['month']} ${fourPillars['day']} ${fourPillars['hour']}' : '未提供'}
星座: ${profile.zodiacSignEnglish ?? '未知'}
生肖: ${profile.chineseZodiacEnglish ?? '未知'}

请撰写一份全面的出生命盘高端洞察报告。这是付费分析——请提供专家级深度，包含具体的四柱推理。
${includePalm ? '\n**已附手相图片。** 请将手相主要线条（生命线、智慧线、感情线、命运线）和丘的特征与四柱分析交叉对比，提供更深层的多维度洞察。标注手相观察与命盘分析一致或补充的部分。\n' : ''}
这是付费高端分析。请以通俗易懂的语言为主，同时自然融入专业术语以增加可信度。专业术语出现时，请在括号内附上简明解释。

**必需板块（9~10个板块）：**
1. 核心元素 — 日主分析 - 用生动的自然比喻解释日主元素。基本性格、优势和成长课题。与年柱、月柱、时柱的互动。
2. 能量平衡 — 五行分析 - 木（成长）·火（热情）·土（稳定）·金（精密）·水（适应）的分布，以日常能量解读。强势/薄弱/缺失的元素及其生活影响。
3. 内在机制 — 十神配置 - 用易懂的角色解释核心十神（如"内在导师"、"创意通道"、"财富天线"）。对性格、关系、事业的影响。
4. 性格与沟通风格 - 天生的沟通方式、决策习惯、领导型vs支持型、压力反应模式。给你能量的事物与消耗你的事物。
5. 情感地图 - 情感处理深度、依恋风格、喜悦/压力/愤怒的触发点。维持情感平衡的方法。
6. 爱情与缘分命运 - 你天然被什么类型的伴侣吸引及原因。理想的恋爱/婚姻模式。缘分到来的最佳时机。恋爱中容易重复的模式和注意事项。培养持久爱情的建议。
7. 家庭与友情缘分 - 亲子关系的能量、兄弟姐妹动态、友谊模式。天然合拍的人群类型和摩擦点。
8. 事业与财富命运 - 天赋才能领域、理想的职业环境、财富积累模式（稳定型vs机遇型）。最佳职业转型时期。
9. 人生四季 — 大运分析 - 当前人生阶段的意义。未来3~5个重要时期的展望和实用指南。人生最辉煌的巅峰时期。
10. 个人成长手册 - 补充不足能量的方法（幸运色、方位、食物、运动）、最佳日常作息、人际关系建议、事业策略。具体且可立即执行。

**质量要求：**
- 专业术语自然融入，不要喧宾夺主。以日常表达和比喻为主
- 每个板块提供2~4个sub_details展示推理过程
- 每个板块包含基于命盘的个性化advice
- overall_summary须5~7句，温暖地串联此人的人生故事

每个板块评分0-100。用中文回复。$_jsonFormatInstruction''';
    }

    if (language == 'ja') {
      final fourPillars = profile.getFourPillarsByLocale('ko');
      final chineseNameLine = profile.chineseName != null
          ? '漢字名: ${profile.chineseName}\n'
          : '';
      return '''
$profileBlock
${chineseNameLine}四柱八字: ${fourPillars.isNotEmpty ? '${fourPillars['year']} ${fourPillars['month']} ${fourPillars['day']} ${fourPillars['hour']}' : '未提供'}
星座: ${profile.zodiacSignEnglish ?? '不明'}
干支: ${profile.chineseZodiacEnglish ?? '不明'}

総合的な出生命式プレミアムインサイトレポートを作成してください。これは有料分析です — 具体的な四柱推命の論理に基づく専門家レベルの深い分析を提供してください。
${includePalm ? '\n**手相画像が添付されています。** 手相の主要線（生命線、知能線、感情線、運命線）と丘の特徴を四柱推命分析と交差比較し、より深い多次元インサイトを提供してください。手相の観察が四柱と一致する点や補足するニュアンスを明示してください。\n' : ''}
有料プレミアム分析です。日常的でわかりやすい表現を中心に記述しつつ、信頼感のために専門用語も自然に織り交ぜてください。専門用語が登場する際は、括弧内にわかりやすい説明を併記してください。

**必須セクション（9〜10セクション）：**
1. あなたの核心エネルギー — 日主分析 - 日主（生まれた日の気）の五行と特性を自然の比喩で説明。根本的な性格、強み、成長課題。他の柱との相互作用。
2. エネルギーバランス — 五行分析 - 木（成長）・火（情熱）・土（安定）・金（精密）・水（適応）の分布を日常のエネルギーで解説。強い/弱い/欠けている気と生活への影響。
3. 内面の仕組み — 通変星構成 - 核心的な通変星をわかりやすい役割で説明（例：「内なる師」「創造力の通路」「財のアンテナ」）。性格・関係・キャリアへの影響。
4. 性格＆コミュニケーションスタイル - 生まれ持ったコミュニケーション方式、決断の習慣、リーダー型vsサポーター型、ストレス反応パターン。エネルギーを与えるものと奪うもの。
5. 感情の地形図 - 感情処理の深さ、愛着スタイル、喜び/ストレス/怒りのトリガー。感情的バランスを保つ方法。
6. 恋愛＆縁の運命 - どんなタイプのパートナーに惹かれるかとその理由。理想的な恋愛/結婚パターン。縁が訪れる最適な時期。恋愛で繰り返しやすいパターンと注意点。長続きする愛を育むためのアドバイス。
7. 家族＆友情の縁 - 親子関係のエネルギー、兄弟姉妹の力学、友人関係パターン。相性の良い人のタイプと摩擦ポイント。
8. キャリア＆財運 - 生まれ持った才能分野、理想的な職場環境、財の蓄積スタイル（着実型vs機会型）。キャリア転換の最適時期。
9. 人生の四季 — 大運分析 - 現在の人生段階の意味。今後3〜5つの時期別展望と実践ガイド。人生最高の全盛期。
10. 自分だけの成長プレイブック - 不足エネルギーの補完法（ラッキーカラー、方角、食べ物、運動）、最適な日課、人間関係のコツ、キャリア戦略。具体的かつ即実行可能。

**品質要件：**
- 専門用語は自然に混ぜつつ支配的にならないこと。日常表現と比喩を中心に記述
- 各セクションに推論過程がわかるsub_detailsを2〜4個提供
- 各セクションに命式に基づく個別化されたadviceを含む
- overall_summaryは5〜7文でこの人の人生の物語を温かく紡ぐ

各セクションを0-100でスコア化してください。日本語で回答してください。$_jsonFormatInstruction''';
    }

    if (language == 'vi') {
      final fourPillars = profile.getFourPillarsByLocale('ko');
      final chineseNameLine = profile.chineseName != null
          ? 'Tên Hán tự: ${profile.chineseName}\n'
          : '';
      return '''
$profileBlock
${chineseNameLine}Tứ Trụ: ${fourPillars.isNotEmpty ? '${fourPillars['year']} ${fourPillars['month']} ${fourPillars['day']} ${fourPillars['hour']}' : 'Chưa cung cấp'}
Cung hoàng đạo: ${profile.zodiacSignEnglish ?? 'Không rõ'}
Con giáp: ${profile.chineseZodiacEnglish ?? 'Không rõ'}

Hãy tạo một báo cáo phân tích Tứ Trụ (Bát Tự) toàn diện cấp cao. Đây là phân tích trả phí — hãy cung cấp phân tích chuyên sâu cấp chuyên gia với lý luận Tứ Trụ cụ thể.
${includePalm ? '\n**Hình ảnh bàn tay đã được đính kèm.** Hãy đối chiếu các đường chỉ tay chính (đường sinh mệnh, đường trí tuệ, đường tình cảm, đường sự nghiệp) và đặc điểm các gò với phân tích Tứ Trụ để cung cấp cái nhìn đa chiều sâu hơn.\n' : ''}
Đây là phân tích cao cấp trả phí. Hãy viết chủ yếu bằng ngôn ngữ dễ hiểu, kết hợp tự nhiên các thuật ngữ chuyên môn để tăng độ tin cậy. Khi thuật ngữ chuyên môn xuất hiện, hãy thêm giải thích ngắn trong ngoặc đơn.

**Các phần bắt buộc (9~10 phần):**
1. Nguyên tố cốt lõi — Phân tích Nhật Chủ - xác định nguyên tố Nhật Chủ với các ẩn dụ thiên nhiên sinh động. Tính cách cơ bản, điểm mạnh và thách thức.
2. Cân bằng năng lượng — Bản đồ Ngũ Hành - phân bố Mộc/Hỏa/Thổ/Kim/Thủy. Giải thích như các năng lượng đời thường.
3. Cơ chế nội tại — Cấu hình Thập Thần - giải thích các Thập Thần chính như các vai trò dễ hiểu.
4. Tính cách & Phong cách giao tiếp - phương thức giao tiếp bẩm sinh, mô hình ra quyết định, phản ứng stress.
5. Bản đồ cảm xúc - chiều sâu xử lý cảm xúc, phong cách gắn bó, các trigger. Cách duy trì cân bằng cảm xúc.
6. Tình yêu & Định mệnh nhân duyên - loại đối tác bạn bị thu hút và lý do. Thời điểm tối ưu gặp người đặc biệt. Mẫu hình tình yêu cần lưu ý.
7. Gia đình & Tình bạn - động lực cha mẹ/con cái, mối quan hệ anh chị em, mẫu hình bạn bè.
8. Sự nghiệp & Tài vận - lĩnh vực tài năng bẩm sinh, môi trường làm việc lý tưởng, mô hình tích lũy tài sản. Thời kỳ chuyển đổi nghề nghiệp tối ưu.
9. Bốn mùa cuộc đời — Phân tích Đại Vận - ý nghĩa giai đoạn cuộc đời hiện tại. Triển vọng 3~5 giai đoạn tiếp theo. Đỉnh cao thịnh vượng nhất.
10. Sổ tay phát triển cá nhân - phương pháp bổ sung năng lượng thiếu hụt (màu may mắn, hướng, thực phẩm, vận động). Cụ thể và có thể thực hiện ngay.

**Yêu cầu chất lượng:**
- Thuật ngữ chuyên môn kết hợp tự nhiên, không áp đảo. Ưu tiên ngôn ngữ đời thường và ẩn dụ
- Mỗi phần cung cấp 2~4 sub_details thể hiện quá trình suy luận
- Mỗi phần bao gồm advice cá nhân hóa dựa trên mệnh
- overall_summary 5~7 câu kết nối câu chuyện cuộc đời một cách ấm áp

Chấm điểm mỗi phần 0-100. Trả lời bằng tiếng Việt. $_jsonFormatInstruction''';
    }

    if (language == 'hi') {
      final fourPillars = profile.getFourPillarsByLocale('en');
      final chineseNameLine = profile.chineseName != null
          ? 'Chinese Name (Hanja): ${profile.chineseName}\n'
          : '';
      return '''
$profileBlock
${chineseNameLine}Four Pillars (चार स्तंभ): ${fourPillars.isNotEmpty ? '${fourPillars['year']} ${fourPillars['month']} ${fourPillars['day']} ${fourPillars['hour']}' : 'उपलब्ध नहीं'}
Zodiac: ${profile.zodiacSignEnglish ?? 'अज्ञात'}
Chinese Zodiac: ${profile.chineseZodiacEnglish ?? 'अज्ञात'}

एक व्यापक, प्रीमियम-ग्रेड जन्म-प्रोफ़ाइल इनसाइट रिपोर्ट बनाएं। यह भुगतान किया गया विश्लेषण है — विशिष्ट Four Pillars तर्क के साथ विशेषज्ञ-स्तरीय गहराई प्रदान करें।
${includePalm ? '\n**हस्तरेखा चित्र संलग्न हैं।** हस्तरेखा की प्रमुख रेखाओं (जीवन रेखा, मस्तिष्क रेखा, हृदय रेखा, भाग्य रेखा) और पर्वतों की विशेषताओं की Four Pillars विश्लेषण से तुलना करें।\n' : ''}
यह भुगतान किया गया प्रीमियम विश्लेषण है। मुख्य रूप से सुलभ भाषा में लिखें, विश्वसनीयता के लिए तकनीकी शब्दों को स्वाभाविक रूप से मिलाएं। तकनीकी शब्द आने पर कोष्ठक में संक्षिप्त व्याख्या जोड़ें।

**आवश्यक अनुभाग (9~10 अनुभाग):**
1. आपका मूल तत्व — Day Master विश्लेषण - Day Master तत्व की पहचान प्रकृति उपमाओं के साथ। मूल स्वभाव, शक्तियां और चुनौतियां।
2. ऊर्जा संतुलन — पंच तत्व मानचित्र - Wood/Fire/Earth/Metal/Water वितरण। प्रत्येक को दैनिक ऊर्जा के रूप में समझाएं।
3. आंतरिक संरचना — Ten Gods विन्यास - मुख्य Ten Gods को समझने योग्य भूमिकाओं के रूप में समझाएं।
4. व्यक्तित्व और संवाद शैली - जन्मजात संवाद शैली, निर्णय लेने के पैटर्न, तनाव प्रतिक्रियाएं।
5. भावनात्मक परिदृश्य - भावना प्रसंस्करण गहराई, लगाव शैली, आनंद/तनाव/क्रोध ट्रिगर। भावनात्मक संतुलन बनाए रखने के तरीके।
6. प्रेम और रिश्तों की नियति - आप स्वाभाविक रूप से किस प्रकार के साथी की ओर आकर्षित होते हैं और क्यों। आदर्श रिश्ते का पैटर्न। महत्वपूर्ण व्यक्ति से मिलने का सर्वोत्तम समय।
7. परिवार और मित्रता के बंधन - माता-पिता/बच्चे की गतिशीलता, भाई-बहन संबंध, मित्रता पैटर्न।
8. करियर और धन पथ - प्राकृतिक प्रतिभा क्षेत्र, आदर्श उद्योग और कार्य वातावरण, धन संचय पैटर्न। करियर परिवर्तन का इष्टतम समय।
9. जीवन के मौसम — Major Luck Cycle विश्लेषण - वर्तमान जीवन चरण का अर्थ। आगामी 3~5 प्रमुख अवधियों का पूर्वावलोकन। चरम समृद्धि का समय।
10. व्यक्तिगत विकास प्लेबुक - तत्व-संतुलन गतिविधियां (भाग्यशाली रंग, दिशाएं, भोजन, व्यायाम)। विशिष्ट और तुरंत कार्यान्वयन योग्य।

**गुणवत्ता आवश्यकताएं:**
- तकनीकी शब्दों को स्वाभाविक रूप से मिलाएं — शब्दजाल हावी न हो
- प्रत्येक अनुभाग में 2~4 sub_details प्रदान करें
- प्रत्येक अनुभाग में व्यक्तिगत advice शामिल करें
- overall_summary 5~7 वाक्यों में इस व्यक्ति की जीवन कहानी को जोड़ें

प्रत्येक अनुभाग को 0-100 स्कोर करें। हिंदी में उत्तर दें। $_jsonFormatInstruction''';
    }

    final chineseNameLine =
        profile.chineseName != null ? '한자 이름: ${profile.chineseName}\n' : '';
    return '''
$profileBlock
${chineseNameLine}사주팔자: ${profile.fourPillars.isNotEmpty ? '${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}' : '미제공'}
별자리: ${profile.zodiacSign ?? '알 수 없음'}
띠: ${profile.chineseZodiac ?? '알 수 없음'}

종합 출생 프로필 프리미엄 인사이트 리포트를 작성하세요.
${includePalm ? '\n**손금 이미지가 첨부되어 있습니다.** 손금의 주요선(생명선, 두뇌선, 감정선, 운명선)과 구(丘)의 특징을 사주 분석과 교차 비교하여 더 깊은 다차원 인사이트를 제공하세요. 손금 관찰이 사주와 일치하거나 추가적 뉘앙스를 주는 부분을 명시하세요.\n' : ''}
유료 분석입니다. 일상적이고 이해하기 쉬운 표현을 중심으로 서술하되, 전문 용어도 신뢰감을 위해 적절히 섞어주세요. 전문 용어 등장 시 괄호 안에 쉬운 설명을 병기하세요.

**필수 섹션 (9~10개 섹션):**
1. 나의 핵심 에너지 — 일주 분석 - 일간(태어난 날의 기운)의 오행과 특성을 자연에 비유하여 설명. 근본적 성격, 강점, 성장 과제. 다른 기둥들과의 상호작용.
2. 에너지 밸런스 — 오행 분석 - 목(성장)·화(열정)·토(안정)·금(정밀)·수(적응)의 분포를 일상 에너지로 풀이. 강한/약한/빠진 기운과 생활 속 영향.
3. 내면의 작동 원리 — 십신 구성 - 핵심 십신을 이해하기 쉬운 역할로 설명(예: "내면의 스승", "창의력의 통로", "재물의 안테나"). 성격·관계·커리어에 미치는 영향.
4. 성격 & 소통 스타일 - 타고난 소통 방식, 결정 습관, 리더형 vs 서포터형, 스트레스 반응 패턴. 나에게 에너지를 주는 것과 빼앗는 것.
5. 감정의 지형도 - 감정 처리 깊이, 애착 스타일, 기쁨/스트레스/분노의 트리거. 감정적 균형을 유지하는 방법.
6. 사랑 & 인연 운명 - 어떤 유형의 파트너에게 끌리는지와 그 이유. 나의 이상적 연애/결혼 패턴. 인연이 들어오는 최적 시기와 만남의 계기. 연애에서 반복되기 쉬운 패턴과 주의점. 오래 가는 사랑을 키우기 위한 맞춤 조언. 이성에게 끌림을 주는 매력 포인트.
7. 가족 & 우정의 인연 - 부모/자녀 관계의 에너지, 형제/자매 역학, 친구 관계 패턴. 잘 통하는 사람 유형과 갈등 포인트. 나에게 맞는 인간관계 구축법.
8. 커리어 & 재물 운명 - 타고난 재능 분야, 이상적 직업 환경, 재물 축적 스타일(꾸준형 vs 기회형). 커리어 전환 최적 시기.
9. 인생의 계절 — 대운 분석 - 현재 인생 단계의 의미. 향후 3~5개 시기별 전망과 실전 가이드. 인생 최고의 전성기 시점.
10. 나만의 성장 플레이북 - 부족한 에너지 보완법(행운의 색상, 방향, 음식, 운동), 최적 일과 루틴, 인간관계 팁, 커리어 전략. 구체적이고 즉시 실행 가능.

**품질 요구사항:**
- 전문 용어는 자연스럽게 섞되 지배적이지 않게. 일상 표현과 비유를 중심으로 서술
- 각 섹션에 추론 과정을 알기 쉽게 보여주는 sub_details 2~4개 제공
- 각 섹션에 명식 기반 개인화된 advice 포함
- overall_summary는 5~7문장으로 이 사람의 인생 이야기를 따뜻하게 풀어서 연결

각 섹션을 0-100으로 점수화하세요. 한국어로 응답하세요. $_jsonFormatInstruction''';
  }

  // ─── Tarot Prompt ────────────────────────────────────────────

  static String _getTarotPrompt(
      UserProfile profile, String spread, String language, String? question) {
    final profileBlock = _profileBlock(profile, language);
    final lang = _languageName(language);
    final today = DateTime.now();
    final dateStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    final spreadInfo = _spreadInfo(spread, language);
    final questionBlock = (question != null && question.trim().isNotEmpty)
        ? '\n**Querent\'s Question:** $question\n'
        : '';

    if (language == 'ko') {
      return '''
$profileBlock
날짜: $dateStr
$questionBlock
당신은 20년 이상 경력의 직관적 타로 마스터입니다.
오늘 이 사람을 위해 $spreadInfo 스프레드로 타로 리딩을 진행하세요.

**진행 방식:**
1. 78장의 타로 카드(메이저 아르카나 22장 + 마이너 아르카나 56장) 중에서 스프레드에 맞는 카드를 무작위로 뽑으세요.
2. 각 카드는 정방향(Upright) 또는 역방향(Reversed)이 랜덤으로 결정됩니다.
3. 각 카드를 하나의 섹션으로 작성하세요.

**각 섹션(카드)의 구성:**
- icon: 카드의 성격에 맞는 아이콘 (star, love, money, growth, balance, energy, mood, people, work, health 등)
- title: "[포지션명] - [카드 이름] (정방향/역방향)"
- summary: 이 카드가 이 위치에서 전하는 핵심 메시지 2~3문장
- detail: 카드의 상징, 그림 속 의미, 프로필과의 연관성을 엮어 5~8문장의 깊이 있는 해석
- score: 이 카드가 전하는 에너지의 긍정도 (0-100)
- tags: [카드명, 아르카나 종류, 정/역방향]
- sub_details: 카드의 핵심 상징 2~3개 (label: 상징 이름, value: 의미 해석)
- advice: 이 카드가 주는 실천 조언 1~2문장

**마지막에 추가:**
- overall_summary: 전체 스프레드를 종합한 메시지 5~7문장. 카드들 사이의 시너지와 흐름을 연결.
- action_item: 스프레드 전체를 종합한 핵심 실천 가이드 3~4문장
- keywords: 이번 리딩의 핵심 테마 키워드 5개

한국어로 응답하세요. $_jsonFormatInstruction''';
    }

    if (language == 'ja') {
      return '''
$profileBlock
日付: $dateStr
$questionBlock
あなたは20年以上の経験を持つ直感的なタロットマスターです。
今日この方のために${spreadInfo}スプレッドでタロットリーディングを行ってください。

**進行方法：**
1. 78枚のタロットカード（メジャーアルカナ22枚＋マイナーアルカナ56枚）からスプレッドに合ったカードをランダムに引いてください。
2. 各カードは正位置（Upright）または逆位置（Reversed）がランダムに決まります。
3. 各カードを一つのセクションとして作成してください。

**各セクション（カード）の構成：**
- icon: カードの性格に合ったアイコン
- title: "[ポジション名] - [カード名]（正位置/逆位置）"
- summary: このカードがこの位置で伝える核心メッセージ2～3文
- detail: カードの象徴、絵の中の意味、プロフィールとの関連性を織り交ぜた5～8文の深い解釈
- score: このカードが伝えるエネルギーのポジティブ度（0-100）
- tags: [カード名, アルカナ種類, 正/逆位置]
- sub_details: カードの核心シンボル2～3個
- advice: このカードが与える実践アドバイス1～2文

**最後に追加：**
- overall_summary: スプレッド全体を総合したメッセージ5～7文
- action_item: スプレッド全体を総合した核心実践ガイド3～4文
- keywords: 今回のリーディングの核心テーマキーワード5個

日本語で回答してください。$_jsonFormatInstruction''';
    }

    if (language == 'zh' || language.startsWith('zh')) {
      return '''
$profileBlock
日期: $dateStr
$questionBlock
你是一位拥有20年以上经验的直觉型塔罗大师。
今天请用${spreadInfo}牌阵为这位求问者进行塔罗解读。

**进行方式：**
1. 从78张塔罗牌（大阿卡纳22张+小阿卡纳56张）中随机抽取牌阵所需的卡牌。
2. 每张牌随机决定正位（Upright）或逆位（Reversed）。
3. 每张牌作为一个板块撰写。

**每个板块（卡牌）的构成：**
- icon: 与卡牌性格匹配的图标
- title: "[位置名] - [卡牌名]（正位/逆位）"
- summary: 这张牌在此位置传达的核心信息2～3句
- detail: 融合卡牌象征、画面含义、与个人资料的关联，5～8句深度解读
- score: 这张牌传达的能量积极度（0-100）
- tags: [卡牌名, 阿卡纳类型, 正/逆位]
- sub_details: 卡牌核心象征2～3个
- advice: 这张牌给出的实践建议1～2句

**最后添加：**
- overall_summary: 综合整个牌阵的信息5～7句
- action_item: 综合牌阵的核心实践指南3～4句
- keywords: 本次解读的核心主题关键词5个

用中文回复。$_jsonFormatInstruction''';
    }

    // English (default)
    return '''
$profileBlock
Date: $dateStr
$questionBlock
You are an intuitive tarot master with 20+ years of experience.
Perform a tarot reading using the $spreadInfo spread for this person today.

**Procedure:**
1. From the 78-card tarot deck (22 Major Arcana + 56 Minor Arcana), randomly draw cards for this spread.
2. Each card is randomly Upright or Reversed.
3. Write each card as one section.

**Each section (card) structure:**
- icon: matching icon for the card's nature (star, love, money, growth, balance, energy, mood, people, work, health, etc.)
- title: "[Position Name] - [Card Name] (Upright/Reversed)"
- summary: Core message this card delivers in this position, 2-3 sentences
- detail: 5-8 sentence deep interpretation weaving card symbolism, imagery meaning, and connection to the querent's profile
- score: Positivity of this card's energy (0-100)
- tags: [Card Name, Arcana Type, Upright/Reversed]
- sub_details: 2-3 key symbols of the card (label: symbol name, value: meaning interpretation)
- advice: 1-2 sentence actionable advice from this card

**Finally add:**
- overall_summary: 5-7 sentences synthesizing the entire spread. Connect synergies and flow between cards.
- action_item: 3-4 sentence core action guide synthesizing the full spread
- keywords: 5 core theme keywords for this reading

Respond in $lang. $_jsonFormatInstruction''';
  }

  static String _spreadInfo(String spread, String language) {
    final spreads = {
      'three_card': {
        'ko': '쓰리 카드 (과거·현재·미래)',
        'en': 'Three Card (Past · Present · Future)',
        'zh': '三张牌（过去·现在·未来）',
        'ja': 'スリーカード（過去・現在・未来）',
        'vi': 'Ba Lá (Quá khứ · Hiện tại · Tương lai)',
        'hi': 'तीन कार्ड (अतीत · वर्तमान · भविष्य)',
      },
      'five_card': {
        'ko': '파이브 카드 (현재 상황·도전·과거 영향·미래 가능성·조언)',
        'en': 'Five Card (Situation · Challenge · Past Influence · Future Possibility · Advice)',
        'zh': '五张牌（现状·挑战·过去影响·未来可能·建议）',
        'ja': 'ファイブカード（現状・課題・過去の影響・未来の可能性・アドバイス）',
        'vi': 'Năm Lá (Tình hình · Thử thách · Ảnh hưởng quá khứ · Khả năng tương lai · Lời khuyên)',
        'hi': 'पांच कार्ड (स्थिति · चुनौती · अतीत का प्रभाव · भविष्य की संभावना · सलाह)',
      },
      'celtic_cross': {
        'ko': '켈틱 크로스 10장 (현재·도전·기반·과거·가능성·미래·자아·환경·희망·결과)',
        'en': 'Celtic Cross 10-Card (Present · Challenge · Foundation · Past · Possibility · Future · Self · Environment · Hopes · Outcome)',
        'zh': '凯尔特十字10张（现在·挑战·基础·过去·可能·未来·自我·环境·希望·结果）',
        'ja': 'ケルト十字10枚（現在・課題・基盤・過去・可能性・未来・自己・環境・希望・結果）',
        'vi': 'Chữ Thập Celtic 10 Lá (Hiện tại · Thử thách · Nền tảng · Quá khứ · Khả năng · Tương lai · Bản thân · Môi trường · Hy vọng · Kết quả)',
        'hi': 'केल्टिक क्रॉस 10 कार्ड (वर्तमान · चुनौती · आधार · अतीत · संभावना · भविष्य · स्वयं · वातावरण · आशा · परिणाम)',
      },
    };

    final langKey = language.startsWith('zh') ? 'zh' : language;
    return spreads[spread]?[langKey] ?? spreads[spread]?['en'] ?? spread;
  }

  // ─── Face Reading Prompt ─────────────────────────────────────

  static String _getFaceReadingPrompt(UserProfile? profile, String language) {
    final lang = _languageName(language);
    final profileBlock = profile != null && profile.hasCompleteProfile
        ? _profileBlock(profile, language)
        : '';

    if (language == 'ko') {
      return '''
$profileBlock

당신은 30년 이상 경력의 관상학 전문가입니다. 첨부된 얼굴 사진을 분석하여 관상 리딩을 제공하세요.

**분석 영역 (5~6개 섹션):**
1. 전체 인상 - 얼굴의 전체적인 균형, 형태, 첫인상이 주는 느낌
2. 이마 & 눈썹 - 지적 능력, 사회적 지위, 초년운
3. 눈 & 코 - 성격, 의지력, 중년운, 재물운
4. 입 & 턱 - 건강운, 노년운, 대인관계, 리더십
5. 귀 & 이마 라인 - 조상운, 복, 내면의 지혜
6. 종합 운세 - 전체적인 운명의 흐름과 조언

**각 섹션 구성:**
- icon: 관련 아이콘 (mood, people, work, health, money, star 등)
- title: 분석 영역명
- summary: 핵심 관상 해석 2~3문장
- detail: 5~8문장의 깊이 있는 관상 분석. 얼굴 특징과 운세의 연관성 설명
- score: 해당 영역의 운세 점수 (0-100)
- tags: 핵심 키워드 2~3개
- sub_details: 세부 관찰 포인트 2~3개 (label: 특징명, value: 의미 해석)
- advice: 실천 조언 1~2문장

**overall_summary:** 전체 관상을 종합한 5~7문장
**action_item:** 관상에 기반한 인생 조언 3~4문장
**keywords:** 핵심 테마 키워드 5개
**overall_score:** 전체 운세 점수 (0-100)

한국어로 응답하세요. $_jsonFormatInstruction''';
    }

    if (language == 'ja') {
      return '''
$profileBlock

あなたは30年以上の経験を持つ人相学の専門家です。添付された顔写真を分析して人相占いを提供してください。

**分析領域（5〜6セクション）：**
1. 全体の印象 - 顔全体のバランス、形、第一印象
2. 額と眉 - 知性、社会的地位、初年運
3. 目と鼻 - 性格、意志力、中年運、金運
4. 口と顎 - 健康運、晩年運、対人関係
5. 耳と額のライン - 先祖運、内面の知恵
6. 総合運勢 - 全体的な運命の流れとアドバイス

各セクションの構成はJSON形式で出力してください。
日本語で回答してください。$_jsonFormatInstruction''';
    }

    // English (default, also used for zh, vi, hi)
    return '''
$profileBlock

You are an expert physiognomist (face reader) with 30+ years of experience. Analyze the attached face photo and provide a face reading.

**Analysis Sections (5-6 sections):**
1. Overall Impression - facial balance, symmetry, first-impression energy
2. Forehead & Brows - intellect, ambition, early life fortune
3. Eyes & Nose - personality, willpower, mid-life fortune, wealth potential
4. Mouth & Chin - health, late-life fortune, relationships, leadership
5. Ears & Hairline - ancestral fortune, inner wisdom, resilience
6. Overall Fortune - combined destiny reading and guidance

**Each section structure:**
- icon: relevant icon (mood, people, work, health, money, star, etc.)
- title: Analysis area name
- summary: 2-3 sentence core face reading interpretation
- detail: 5-8 sentence deep face reading analysis connecting facial features to fortune
- score: Fortune score for this area (0-100)
- tags: 2-3 keywords
- sub_details: 2-3 observation points (label: feature name, value: meaning)
- advice: 1-2 sentence actionable advice

**overall_summary:** 5-7 sentences synthesizing the full face reading
**action_item:** 3-4 sentence life guidance based on face reading
**keywords:** 5 core theme keywords
**overall_score:** Overall fortune score (0-100)

Respond in $lang. $_jsonFormatInstruction''';
  }

  // ─── Helpers ───────────────────────────────────────────────────

  static String _profileBlock(UserProfile profile, String language) {
    if (language == 'en') {
      return '''**Profile:**
- Name: ${profile.name ?? 'Unknown'}
- Age: ${profile.age ?? 'Unknown'}
- Gender: ${profile.gender ?? 'Unknown'}
- Birth Date: ${profile.birthDate != null ? '${profile.birthDate!.year}-${profile.birthDate!.month.toString().padLeft(2, '0')}-${profile.birthDate!.day.toString().padLeft(2, '0')}' : 'Unknown'}
- Birth Time: ${profile.birthTime?.format() ?? 'Unknown'}''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''**个人信息：**
- 姓名: ${profile.name ?? '未知'}
- 年龄: ${profile.age ?? '未知'}岁
- 性别: ${profile.gender ?? '未知'}
- 出生日期: ${profile.birthDate != null ? '${profile.birthDate!.year}年${profile.birthDate!.month}月${profile.birthDate!.day}日' : '未知'}
- 出生时间: ${profile.birthTime?.format() ?? '未知'}''';
    } else if (language == 'vi') {
      return '''**Thông tin cá nhân:**
- Tên: ${profile.name ?? 'Không rõ'}
- Tuổi: ${profile.age ?? 'Không rõ'}
- Giới tính: ${profile.gender ?? 'Không rõ'}
- Ngày sinh: ${profile.birthDate != null ? '${profile.birthDate!.day}/${profile.birthDate!.month}/${profile.birthDate!.year}' : 'Không rõ'}
- Giờ sinh: ${profile.birthTime?.format() ?? 'Không rõ'}''';
    } else if (language == 'hi') {
      return '''**व्यक्तिगत जानकारी:**
- नाम: ${profile.name ?? 'अज्ञात'}
- आयु: ${profile.age ?? 'अज्ञात'} वर्ष
- लिंग: ${profile.gender ?? 'अज्ञात'}
- जन्म तिथि: ${profile.birthDate != null ? '${profile.birthDate!.day}/${profile.birthDate!.month}/${profile.birthDate!.year}' : 'अज्ञात'}
- जन्म समय: ${profile.birthTime?.format() ?? 'अज्ञात'}''';
    }
    return '''**개인 정보:**
- 이름: ${profile.name ?? '알 수 없음'}
- 나이: ${profile.age ?? '알 수 없음'}세
- 성별: ${profile.gender ?? '알 수 없음'}
- 생년월일: ${profile.birthDate != null ? '${profile.birthDate!.year}년 ${profile.birthDate!.month}월 ${profile.birthDate!.day}일' : '알 수 없음'}
- 출생시간: ${profile.birthTime?.format() ?? '알 수 없음'}''';
  }

  static String _biorhythmBlock(
      Map<String, double> biorhythm, String language) {
    final p = (biorhythm['physical'] ?? 0).toStringAsFixed(2);
    final e = (biorhythm['emotional'] ?? 0).toStringAsFixed(2);
    final i = (biorhythm['intellectual'] ?? 0).toStringAsFixed(2);

    if (language == 'en') {
      return '''**Today's Biorhythm:**
- Physical: $p
- Emotional: $e
- Intellectual: $i''';
    } else if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return '''**今日生物节律：**
- 身体: $p
- 情绪: $e
- 智力: $i''';
    } else if (language == 'vi') {
      return '''**Nhịp sinh học hôm nay:**
- Thể chất: $p
- Cảm xúc: $e
- Trí tuệ: $i''';
    } else if (language == 'hi') {
      return '''**आज का बायोरिदम:**
- शारीरिक: $p
- भावनात्मक: $e
- बौद्धिक: $i''';
    }
    return '''**오늘의 바이오리듬:**
- 신체: $p
- 감정: $e
- 지적: $i''';
  }

  static String _getSystemPrompt(String language) {
    if (language == 'en') return _systemPromptEn;
    if (language == 'zh' || language == 'zh-CN' || language == 'zh-TW') {
      return _systemPromptZh;
    }
    if (language == 'ja') return _systemPromptJa;
    if (language == 'vi') return _systemPromptVi;
    if (language == 'hi') return _systemPromptHi;
    return _systemPromptKo;
  }

  // ─── API Call ──────────────────────────────────────────────────

  static Future<FortuneResult> _callChatGPTStructured(
      String prompt, List<String> imageBase64List, String language,
      {bool isPaid = true}) async {
    final rawContent =
        await _callChatGPTRaw(prompt, imageBase64List, language, isPaid: isPaid);
    return FortuneResult.parse(rawContent);
  }

  static Future<String> _callChatGPTRaw(
      String prompt, List<String> imageBase64List, String language,
      {bool isPaid = true}) async {
    int maxRetries = 3;
    int retryCount = 0;
    Duration retryDelay = const Duration(seconds: 2);

    while (retryCount < maxRetries) {
      try {
        var token = _accessToken;
        if (token == null) {
          // 토큰이 없으면 자동 재인증 시도
          await _ensureAuthenticated();
          token = _accessToken;
          if (token == null) {
            throw Exception('인증 토큰이 없습니다. 앱을 다시 시작해주세요.');
          }
        }

        final userContent = <Map<String, dynamic>>[
          {"type": "text", "text": prompt},
          ...imageBase64List.map((base64) => {
                "type": "image_url",
                "image_url": {"url": "data:image/jpeg;base64,$base64"}
              }),
        ];

        final messages = [
          {
            "role": "system",
            "content": isPaid ? _getSystemPrompt(language) : _freeSystemPrompt,
          },
          {
            "role": "user",
            "content": userContent,
          }
        ];

        final response = await http
            .post(
          Uri.parse(_edgeFunctionUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode({
            'messages': messages,
            'maxTokens': isPaid ? _paidMaxTokens : _freeMaxTokens,
            'temperature': _temperature,
            'model': _model,
          }),
        )
            .timeout(
          const Duration(seconds: 180),
          onTimeout: () {
            throw Exception('요청 시간이 초과되었습니다. 네트워크 연결을 확인해주세요.');
          },
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final choices = data['choices'];
          if (choices is List && choices.isNotEmpty) {
            final message = choices[0]['message'];
            final content = message?['content'];
            if (content is String && content.trim().isNotEmpty) {
              return content;
            }
          }
          throw Exception('서버 응답에 결과가 없습니다.');
        } else if (response.statusCode == 401) {
          final body = response.body;
          // OpenAI API 키 오류와 Supabase 인증 오류 구분
          if (body.contains('API key') || body.contains('OpenAI')) {
            throw Exception('AI 서비스 연결에 문제가 있습니다. 잠시 후 다시 시도해주세요.');
          }
          // Supabase 토큰 만료 → 갱신 후 재시도
          await _ensureAuthenticated();
          retryCount++;
          if (retryCount >= maxRetries) {
            throw Exception('인증에 실패했습니다. 앱을 다시 시작해주세요.');
          }
          continue;
        } else if (response.statusCode >= 500) {
          throw Exception('서버 오류 (${response.statusCode})');
        } else {
          throw Exception(
              'API 호출 실패: ${response.statusCode} - ${response.body}');
        }
      } on SocketException catch (e) {
        retryCount++;
        if (retryCount >= maxRetries) {
          throw Exception(
              '네트워크 연결에 실패했습니다.\n인터넷 연결을 확인하고 다시 시도해주세요.\n\n오류: ${e.message}');
        }
        await Future.delayed(retryDelay * retryCount);
      } on HttpException catch (e) {
        retryCount++;
        if (retryCount >= maxRetries) {
          throw Exception(
              '서버와의 통신 중 오류가 발생했습니다.\n잠시 후 다시 시도해주세요.\n\n오류: ${e.message}');
        }
        await Future.delayed(retryDelay * retryCount);
      } on FormatException catch (e) {
        throw Exception('서버 응답 형식이 올바르지 않습니다.\n\n오류: ${e.message}');
      } catch (e) {
        if (e.toString().contains('Connection') ||
            e.toString().contains('abort') ||
            e.toString().contains('timeout')) {
          retryCount++;
          if (retryCount >= maxRetries) {
            throw Exception(
                '네트워크 연결이 불안정합니다.\n안정적인 인터넷 환경에서 다시 시도해주세요.\n\n오류: $e');
          }
          await Future.delayed(retryDelay * retryCount);
        } else {
          throw Exception('리포트 생성 중 오류가 발생했습니다.\n\n오류: $e');
        }
      }
    }

    throw Exception('최대 재시도 횟수를 초과했습니다.\n잠시 후 다시 시도해주세요.');
  }

  static Future<String> _imageToBase64(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    return base64Encode(bytes);
  }
}
