// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Fortella';

  @override
  String get palmReading => '看手相';

  @override
  String get faceReading => '看面相';

  @override
  String get palmInstruction => '请拍摄左手、右手或双手照片';

  @override
  String get faceInstruction => '请拍摄或选择面部照片';

  @override
  String get aiAnalysisDescription => 'AI分析您的照片\n为您提供专属运势';

  @override
  String get palmAnalysisDescription => '拍摄一只手即可分析\n拍摄双手可获得更准确的运势';

  @override
  String get leftHand => '左手';

  @override
  String get rightHand => '右手';

  @override
  String get leftHandDescription => '先天运势';

  @override
  String get rightHandDescription => '后天运势';

  @override
  String get leftHandDetail => '天生性格和能力';

  @override
  String get rightHandDetail => '当前状况和努力成果';

  @override
  String get takePhoto => '拍照';

  @override
  String get retakePhoto => '重新拍摄';

  @override
  String get takeFromCamera => '使用相机拍摄';

  @override
  String get selectFromGallery => '从相册选择';

  @override
  String get selectAgain => '重新选择';

  @override
  String get analyzeFortune => '运势分析';

  @override
  String get comprehensivePalmAnalysis => '综合手相分析';

  @override
  String get leftHandAnalysis => '左手手相分析';

  @override
  String get rightHandAnalysis => '右手手相分析';

  @override
  String get analyzingPhoto => 'AI正在分析照片...';

  @override
  String get error => '错误';

  @override
  String get ok => '确定';

  @override
  String imageSelectionError(String error) {
    return '图片选择错误：$error';
  }

  @override
  String fortuneAnalysisError(String error) {
    return '运势分析错误：$error';
  }

  @override
  String get comprehensivePalmResult => '综合手相分析结果';

  @override
  String get leftHandResult => '左手手相分析结果';

  @override
  String get rightHandResult => '右手手相分析结果';

  @override
  String get faceReadingResult => '面相分析结果';

  @override
  String get aiFortuneDescription => 'AI为您解读运势';

  @override
  String get fortuneCheckDescription => '通过手相或面相\n查看您的专属运势';

  @override
  String get leftHandLabel => '左手（先天运势）';

  @override
  String get rightHandLabel => '右手（后天运势）';

  @override
  String get analyzeComprehensivePalm => '综合手相分析';

  @override
  String get analyzeLeftHand => '左手手相分析';

  @override
  String get analyzeRightHand => '右手手相分析';

  @override
  String get analysisInProgress => 'AI正在分析照片...';

  @override
  String get copyResult => '复制结果';

  @override
  String get shareResult => '分享结果';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get shareTitle => 'Fortella - AI运势分析结果';

  @override
  String get coupleCompatibility => '情侣配对';

  @override
  String get coupleCompatibilityDescription => '通过两人的照片查看配对度';

  @override
  String get coupleCompatibilityAnalysis => '情侣配对分析';

  @override
  String get faceCompatibilityDescription => '上传两人的面部照片\nAI将为您分析配对度';

  @override
  String get palmCompatibilityDescription => '上传两人的手相照片\nAI将通过手相为您分析配对度';

  @override
  String get analysisMethodSelection => '选择分析方式';

  @override
  String get faceCompatibility => '面相配对';

  @override
  String get faceAnalysis => '面相分析';

  @override
  String get palmCompatibility => '手相配对';

  @override
  String get palmAnalysis => '手相分析';

  @override
  String get firstPerson => '第一个人';

  @override
  String get secondPerson => '第二个人';

  @override
  String get camera => '相机';

  @override
  String get gallery => '相册';

  @override
  String get analyzeCompatibility => '分析配对度';

  @override
  String get analyzePalmCompatibility => '分析手相配对度';

  @override
  String get analyzingCompatibility => '正在分析配对度...';

  @override
  String get analyzingPalmCompatibility => '正在分析手相配对度...';

  @override
  String get compatibilityAnalysisResult => '配对度分析结果';

  @override
  String get palmCompatibilityAnalysisResult => '手相配对度分析结果';

  @override
  String compatibilityAnalysisError(String error) {
    return '配对度分析错误：$error';
  }

  @override
  String get reportContent => '举报内容';

  @override
  String get reportTitle => '举报不当内容';

  @override
  String get reportDescription => '如果您发现不当或令人不适的内容，请举报。';

  @override
  String get reportReasonHint => '请详细说明举报原因...';

  @override
  String get cancel => '取消';

  @override
  String get submit => '提交';

  @override
  String get reportSubmitted => '举报已成功提交';

  @override
  String reportError(String error) {
    return '举报提交失败：$error';
  }

  @override
  String get adWatchedAutoAnalysis => '广告观看完成 - 自动开始分析。';

  @override
  String get adSkippedPalmMessage => '需要观看广告才能进行手相分析。请再次点击按钮。';

  @override
  String get adSkippedFaceMessage => '需要观看广告才能进行面相分析。请再次点击按钮。';

  @override
  String get adLoadingPalmMessage => '正在加载广告。请稍后再试手相分析。';

  @override
  String get adLoadingFaceMessage => '正在加载广告。请稍后再试面相分析。';

  @override
  String get adNotWatchedMessage => '未观看广告。请再次点击分析按钮或观看广告。';

  @override
  String get adLoadingWaitMessage => '正在加载广告。请稍后再试。';

  @override
  String copyFailed(String error) {
    return '复制失败：$error';
  }

  @override
  String shareFailed(String error) {
    return '分享失败：$error';
  }

  @override
  String get reportProcessing => '正在处理举报...';

  @override
  String get unknownError => '发生未知错误。';

  @override
  String get profileSettings => '个人资料设置';

  @override
  String get name => '姓名';

  @override
  String get nameHint => '请输入您的姓名';

  @override
  String get birthDate => '出生日期';

  @override
  String get birthDateHint => '请选择出生日期';

  @override
  String get birthTime => '出生时间';

  @override
  String get birthTimeHint => '请选择出生时间';

  @override
  String get gender => '性别';

  @override
  String get male => '男';

  @override
  String get female => '女';

  @override
  String get profileInfo => '个人资料信息';

  @override
  String get saveProfile => '保存资料';

  @override
  String get profileSaved => '资料已保存成功。';

  @override
  String get notification => '通知';

  @override
  String get enterName => '请输入您的姓名。';

  @override
  String get selectBirthDate => '请选择您的出生日期。';

  @override
  String get selectBirthTime => '请选择您的出生时间。';

  @override
  String get selectGender => '请选择您的性别。';

  @override
  String get age => '年龄';

  @override
  String ageYears(Object age) {
    return '$age岁';
  }

  @override
  String get birthTimeLabel => '出生时间';

  @override
  String get fortuneInfo => '运势信息';

  @override
  String get zodiacSign => '星座';

  @override
  String get chineseZodiac => '生肖';

  @override
  String get fourPillars => '四柱八字';

  @override
  String get palmImages => '手相图片';

  @override
  String get addImage => '添加';

  @override
  String get changeImage => '更换';

  @override
  String get deleteImage => '删除';

  @override
  String get selectImageSource => '选择图片来源';

  @override
  String get leftHandImageSaved => '左手图片已保存。';

  @override
  String get rightHandImageSaved => '右手图片已保存。';

  @override
  String get imageSaveFailed => '图片保存失败。';

  @override
  String imageSelectionFailed(Object error) {
    return '图片选择错误：$error';
  }

  @override
  String get deleteImageTitle => '删除图片';

  @override
  String get deleteLeftHandConfirm => '您确定要删除左手图片吗？';

  @override
  String get deleteRightHandConfirm => '您确定要删除右手图片吗？';

  @override
  String get leftHandImageDeleted => '左手图片已删除。';

  @override
  String get rightHandImageDeleted => '右手图片已删除。';

  @override
  String get selectImageMethod => '选择图片方式';

  @override
  String get useProfileImage => '使用个人资料图片';

  @override
  String noProfileImage(Object hand) {
    return '个人资料中没有保存$hand图片。';
  }

  @override
  String get sajuFortune => '四柱运势';

  @override
  String get sajuFortuneDescription => '根据生辰八字分析四柱';

  @override
  String get biorhythm => '生物节律';

  @override
  String get todayFortune => '今日运势';

  @override
  String get monthlyFortune => '本月运势';

  @override
  String get biorhythmDescription => '身体、情绪、智力节律分析';

  @override
  String get todayFortuneDescription => '今天的运势';

  @override
  String get monthlyFortuneDescription => '本月整体运势';

  @override
  String get adRequired => '需要观看广告';

  @override
  String adRequiredMessage(Object feature) {
    return '广告未完整观看。\n请观看广告以查看$feature。';
  }

  @override
  String get biorhythmAdRequired => '请观看广告以查看生物节律。';

  @override
  String get todayFortuneAdRequired => '请观看广告以查看今日运势。';

  @override
  String get monthlyFortuneAdRequired => '请观看广告以查看本月运势。';

  @override
  String get analyzing => '分析中';

  @override
  String get calculatingBiorhythm => '正在计算生物节律...';

  @override
  String get generatingTodayFortune => 'AI正在分析您的手相和四柱\n生成今日运势...';

  @override
  String get generatingMonthlyFortune => 'AI正在分析您的手相和四柱\n生成本月运势...';

  @override
  String get analyzeBiorhythm => '分析生物节律';

  @override
  String get generateTodayFortune => '生成今日运势';

  @override
  String get generateMonthlyFortune => '生成本月运势';

  @override
  String get biorhythmAnalysisDescription => '根据您的出生日期\n分析身体、情绪和智力节律。';

  @override
  String get todayFortuneAnalysisDescription => 'AI根据您的手相和四柱信息\n分析今日运势。';

  @override
  String get monthlyFortuneAnalysisDescription => 'AI根据您的手相和四柱信息\n分析本月运势。';

  @override
  String get profileRequired => '需要设置个人资料';

  @override
  String get palmImageRequired => '需要手相图片';

  @override
  String profileRequiredMessage(Object feature) {
    return '请完善您的个人资料\n以查看$feature。';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return '请上传手相照片\n以查看$feature。';
  }

  @override
  String get goToProfileSettings => '前往个人资料设置';

  @override
  String get dateSelection => '选择日期';

  @override
  String get monthSelection => '选择月份';

  @override
  String get yesterday => '昨天';

  @override
  String get today => '今天';

  @override
  String get tomorrow => '明天';

  @override
  String get lastMonth => '上个月';

  @override
  String get thisMonth => '本月';

  @override
  String get nextMonth => '下个月';

  @override
  String get biorhythmChart => '生物节律图表';

  @override
  String get biorhythmDetails => '生物节律详情';

  @override
  String get todaysAdvice => '今日建议';

  @override
  String get physicalRhythm => '身体节律';

  @override
  String get emotionalRhythm => '情绪节律';

  @override
  String get intellectualRhythm => '智力节律';

  @override
  String get physical => '身体';

  @override
  String get emotional => '情绪';

  @override
  String get intellectual => '智力';

  @override
  String get physicalDescription => '体力、健康、运动能力';

  @override
  String get emotionalDescription => '心情、情感、创造力';

  @override
  String get intellectualDescription => '思维、专注力、学习能力';

  @override
  String get high => '高';

  @override
  String get medium => '中等';

  @override
  String get low => '低';

  @override
  String get fortuneResult => '运势结果';

  @override
  String get fortuneDisclaimer => '* 此运势是AI根据手相分析和四柱信息生成的，仅供参考。';

  @override
  String get share => '分享';

  @override
  String get refresh => '刷新';

  @override
  String get viewFortune => '查看运势';

  @override
  String get chineseName => '中文名';

  @override
  String get chineseNameOptional => '中文名（可选）';

  @override
  String get chineseNameHint => '例如：金英熙';

  @override
  String get chineseNameHelper => '输入中文名可包含五行分析';

  @override
  String get nameLabel => '姓名';

  @override
  String get ageLabel => '年龄';

  @override
  String get genderLabel => '性别';

  @override
  String get zodiacSignLabel => '星座';

  @override
  String get chineseZodiacLabel => '生肖';

  @override
  String get dailyFortune => '每日运势';

  @override
  String get analysisInterrupted => '分析中断';

  @override
  String get analysisInterruptedMessage => '正在分析手相。\n您确定要停止并退出吗？';

  @override
  String get continueAnalysis => '继续分析';

  @override
  String get stopAndExit => '停止并退出';

  @override
  String estimatedTime(String seconds) {
    return '预计时间：约 $seconds 秒';
  }

  @override
  String get almostDone => '即将完成...';

  @override
  String get couplePalmCompatibilityAnalysis => '情侣手相配对分析';

  @override
  String get adSkippedCompatibilityMessage => '需要观看广告才能进行配对分析。请再次点击按钮。';

  @override
  String get adLoadingCompatibilityMessage => '正在加载广告。请稍后再试配对分析。';

  @override
  String get biorhythmAllHigh => '所有节奏都达到顶峰！是做出重要决定或开始新挑战的完美时机。';

  @override
  String get biorhythmAllLow => '所有节奏都很低。今天专注于休息和充电。';

  @override
  String get biorhythmPhysicalHigh => '身体节奏活跃。适合运动或积极活动。';

  @override
  String get biorhythmEmotionalHigh => '情绪节奏良好。专注于创造性活动或沟通。';

  @override
  String get biorhythmIntellectualHigh => '智力节奏极佳。适合学习或解决复杂问题。';

  @override
  String get biorhythmStable => '今天状态平稳。保持日常活动并寻找平衡。';

  @override
  String profileInfoTitle(String name) {
    return '$name的信息';
  }

  @override
  String get sajuAnalysisTitle => '八字运势分析';

  @override
  String get sajuAnalysisDescription =>
      'AI根据您的出生日期和时间详细分析您的八字和运势。\n输入中文名字包含五行分析。';

  @override
  String get sajuProfileRequiredMessage =>
      '要查看八字运势，请先在个人资料中输入您的姓名、出生日期、出生时间和性别。';

  @override
  String get viewSajuFortune => '查看八字运势';

  @override
  String get analyzingSaju => '正在分析八字...';

  @override
  String get sajuResultTitle => '八字运势分析结果';

  @override
  String get adSkippedSajuMessage => '您没有观看广告。请观看完广告以查看八字分析。';

  @override
  String fortuneGenerationError(String error) {
    return '生成运势时出错：$error';
  }

  @override
  String get shareSajuTitle => '我的八字运势';

  @override
  String get shareAppFooter => '- 由 Fortella AI 运势应用生成';

  @override
  String shareTodayFortuneTitle(String name, String date) {
    return '$name的今日运势 ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(String name, String month) {
    return '$name的$month运势';
  }

  @override
  String get myProfile => '我的资料';

  @override
  String get profileRequiredTitle => '需要个人资料信息';

  @override
  String get destinyMatch => '命中注定';

  @override
  String get findDestinyMatch => '寻找命中注定的人';

  @override
  String get chatList => '聊天列表';

  @override
  String get searchingDestiny => '正在寻找您的命中注定...';

  @override
  String get noMatchesFound => '未找到匹配';

  @override
  String get tryAgainLater => '请稍后再试';

  @override
  String get completeProfileFirst => '请先完善您的个人资料';

  @override
  String get profileRequiredInfoMatching => '需要姓名、出生日期、出生时间和性别。';

  @override
  String get goBack => '返回';

  @override
  String get compatibilityAnalysis => '配对分析';

  @override
  String get matchRequest => '配对请求';

  @override
  String matchRequestSent(Object name) {
    return '已向$name发送配对请求！';
  }

  @override
  String get matchRequestFailed => '配对请求失败。请重试。';

  @override
  String get errorOccurred => '发生错误';

  @override
  String get retry => '重试';

  @override
  String get zodiacCompatibility => '星座';

  @override
  String get chineseZodiacCompatibility => '生肖';

  @override
  String get sajuCompatibility => '八字';

  @override
  String get ageCompatibility => '年龄';

  @override
  String compatibilityAnalysisFor(Object name) {
    return '与$name的配对分析';
  }

  @override
  String get sajuBasedCompatibility => '基于八字的详细配对信息';

  @override
  String get totalAdvice => '综合建议';

  @override
  String get perfectMatch => '天作之合';

  @override
  String get goodMatch => '良好姻缘';

  @override
  String get averageMatch => '普通';

  @override
  String get needsEffort => '需要努力';

  @override
  String get notCompatible => '相克';

  @override
  String bornInYear(Object year) {
    return '$year年出生';
  }

  @override
  String points(Object score) {
    return '$score分';
  }

  @override
  String scoreOutOf(Object max, Object score) {
    return '$score/$max分';
  }

  @override
  String get me => '我';

  @override
  String get partner => '对方';

  @override
  String get cannotAnalyze => '无法分析';

  @override
  String get sajuFourPillars => '八字（四柱）';

  @override
  String get dayPillar => '日柱';

  @override
  String get yearPillar => '年柱';

  @override
  String get monthPillar => '月柱';

  @override
  String get hourPillar => '时柱';

  @override
  String get spouseDestiny => '配偶运';

  @override
  String get ancestorDestiny => '祖先运';

  @override
  String get parentDestiny => '父母运';

  @override
  String get childDestiny => '子女运';

  @override
  String get zodiacCompatibilityTitle => '星座配对';

  @override
  String get chineseZodiacCompatibilityTitle => '生肖配对';

  @override
  String get ageCompatibilityTitle => '年龄配对';

  @override
  String get heavenlyStem => '天干';

  @override
  String get earthlyBranch => '地支';

  @override
  String get analyzingSajuInfo => '正在分析八字信息...';

  @override
  String get loadingDetailInfo => '正在加载详细信息...';

  @override
  String get gradeDescriptionPerfect => '命中注定的相遇！你们完美互补。';

  @override
  String get gradeDescriptionGood => '良好的配对。你们有很多契合之处。';

  @override
  String get gradeDescriptionAverage => '普通配对。通过努力可以建立良好关系。';

  @override
  String get gradeDescriptionChallenge => '有挑战的组合。需要努力互相理解。';

  @override
  String get gradeDescriptionDifficult => '相克关系。但爱可以克服一切。';

  @override
  String get advicePerfect => '天作之合！你们像拼图一样完美互补。有很多自然契合的地方，可以保持舒适的关系。请珍惜这段缘分！';

  @override
  String get adviceGood => '你们的配对很好。可以发挥彼此的优点，弥补缺点。敞开心扉沟通可以加深关系。';

  @override
  String get adviceAverage => '虽然是普通配对，但关系是通过努力建立的。认可和尊重差异可以创造美好的关系。沟通和体贴是关键。';

  @override
  String get adviceChallenge => '有挑战的组合，但并非不可能。需要理解和接受差异。通过对话解决冲突，感恩小事。';

  @override
  String get adviceDifficult => '从命理上来说比较困难，但爱超越命运。需要深刻的理解和耐心。一起克服困难会让关系更加牢固。';

  @override
  String get bornYear => '年出生';

  @override
  String get findDestinyMatchDescription => '寻找与您契合的对象';

  @override
  String get chatListDescription => '与匹配的对象聊天';

  @override
  String get chineseZodiacSuffix => '';

  @override
  String get genderMale => '男';

  @override
  String get genderFemale => '女';

  @override
  String get countryLabel => '国家';

  @override
  String get selectCountry => '请选择国家';

  @override
  String get countrySouthKorea => '韩国';

  @override
  String get countryUSA => '美国';

  @override
  String get countryChina => '中国';

  @override
  String get countryJapan => '日本';

  @override
  String get countryUK => '英国';

  @override
  String get countryFrance => '法国';

  @override
  String get countryGermany => '德国';

  @override
  String get countryCanada => '加拿大';

  @override
  String get countryAustralia => '澳大利亚';

  @override
  String get countryTaiwan => '台湾';

  @override
  String get countryHongKong => '香港';

  @override
  String get countrySingapore => '新加坡';

  @override
  String get countryThailand => '泰国';

  @override
  String get countryVietnam => '越南';

  @override
  String get countryOther => '其他';

  @override
  String get elementFire => '火';

  @override
  String get elementEarth => '土';

  @override
  String get elementAir => '风';

  @override
  String get elementWater => '水';

  @override
  String get elementUnknown => '未知';

  @override
  String get relationSameElement => '相同元素 (最佳配对)';

  @override
  String get relationCompatible => '相生关系';

  @override
  String get relationConflicting => '相克关系';

  @override
  String get relationNeutral => '中性关系';

  @override
  String get relationCannotAnalyze => '无法分析';

  @override
  String zodiacDescSameElement(Object element) {
    return '两位都是$element元素，性格和价值观非常契合。可以建立深厚的情感联系，本能地理解对方。';
  }

  @override
  String zodiacDescCompatible(Object elementA, Object elementB) {
    return '$elementA和$elementB是互补关系。可以发挥彼此的优点，弥补不足之处。';
  }

  @override
  String zodiacDescConflicting(Object elementA, Object elementB) {
    return '$elementA和$elementB可能会有冲突。不同的性格倾向可能导致分歧，但努力可以找到平衡。';
  }

  @override
  String zodiacDescNeutral(Object elementA, Object elementB) {
    return '$elementA和$elementB是普通关系。既不特别好也不特别差，通过共同努力关系可以发展。';
  }

  @override
  String get zodiacDescNoInfo => '星座信息不足，无法进行准确分析。';

  @override
  String get noInfo => '无信息';

  @override
  String get chineseZodiacRelationSamhap => '三合 - 最佳配对';

  @override
  String get chineseZodiacRelationYukhap => '六合 - 良好配对';

  @override
  String get chineseZodiacRelationSangchung => '相冲 - 需要注意';

  @override
  String get chineseZodiacRelationNormal => '普通关系';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB是三合关系 - 最佳配对！你们的气场完美融合，产生巨大协同效应。在一起可以成就任何事情。';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB是六合关系 - 非常好的配对。你们天生相互吸引，很容易亲近。';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB是相冲关系，可能会有冲突。不同的气质可能导致分歧，但理解和体谅可以克服。';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB既不特别好也不特别差。通过共同努力，可以建立良好的关系。';
  }

  @override
  String get chineseZodiacDescNoInfo => '生肖信息不足，无法进行准确分析。';

  @override
  String get ageRelationPeers => '同龄 (最佳)';

  @override
  String get ageRelationModerate => '适当差距';

  @override
  String get ageRelationSomeDiff => '有些差距';

  @override
  String get ageRelationLargeDiff => '较大差距';

  @override
  String ageDescPeers(Object diff) {
    return '$diff岁差距 - 年龄相近。作为同代人，容易分享文化和价值观，形成平等关系。';
  }

  @override
  String ageDescModerate(Object diff) {
    return '$diff岁差距是适当的年龄差。可以分享不同的经验，同时代沟不大。';
  }

  @override
  String ageDescSomeDiff(Object diff) {
    return '$diff岁差距。可能感受到代沟，但不同的视角可以为关系带来新鲜感。';
  }

  @override
  String ageDescLargeDiff(Object diff) {
    return '$diff岁的较大年龄差。可能存在代际价值观差异，但相互尊重和理解可以克服。';
  }

  @override
  String get ageDescNoInfo => '年龄信息不足，无法进行准确分析。';

  @override
  String ageYearsOld(Object age) {
    return '$age岁';
  }

  @override
  String get sajuDescExcellent => '八字配对非常好！特别是日柱相合，是天生一对。你们的气场和谐，能建立幸福的家庭。';

  @override
  String get sajuDescGood => '八字配对较好。很多方面都很契合，努力可以维持良好关系。';

  @override
  String get sajuDescAverage => '八字配对一般。有契合也有不合的地方，认可差异和体谅对方很重要。';

  @override
  String get sajuDescChallenging => '八字组合有挑战性。但八字只是参考，爱和努力可以克服一切。';

  @override
  String get sajuDescNoInfo => '八字信息不足，无法进行准确分析。';

  @override
  String get pillarDayImportance => '日柱代表本质和配偶运 - 最重要的柱。';

  @override
  String get pillarYearImportance => '年柱代表祖先运和童年环境。';

  @override
  String get pillarMonthImportance => '月柱代表父母运和青年运势。';

  @override
  String get pillarHourImportance => '时柱代表子女运和晚年运势。';

  @override
  String pillarDescExcellent(Object importance, Object pillar) {
    return '$pillar非常契合！天干地支都很和谐。$importance';
  }

  @override
  String pillarDescGood(Object importance, Object pillar) {
    return '$pillar还不错。$importance';
  }

  @override
  String pillarDescSomeConflict(Object importance, Object pillar) {
    return '$pillar有些冲突。$importance';
  }

  @override
  String pillarDescConflict(Object importance, Object pillar) {
    return '$pillar有冲突需要注意。但可以通过努力克服。$importance';
  }

  @override
  String pillarDescNoInfo(Object importance, Object pillar) {
    return '$pillar信息不足。$importance';
  }

  @override
  String get stemRelationHap => '天干合 - 相互吸引';

  @override
  String get stemRelationChung => '天干冲 - 冲突关系';

  @override
  String get stemRelationNormal => '普通关系';

  @override
  String get branchRelationHap => '地支合 - 和谐关系';

  @override
  String get branchRelationChung => '地支冲 - 冲突关系';

  @override
  String get branchRelationNormal => '普通关系';

  @override
  String get matchRequests => '配对请求';

  @override
  String get matchRequestsDescription => '查看收到的配对请求';

  @override
  String get noMatchRequests => '没有收到配对请求';

  @override
  String matchRequestFrom(Object name) {
    return '$name向您发送了配对请求';
  }

  @override
  String get viewProfile => '查看资料';

  @override
  String get acceptMatch => '接受';

  @override
  String get rejectMatch => '拒绝';

  @override
  String get matchAccepted => '已接受配对请求';

  @override
  String get matchRejected => '已拒绝配对请求';

  @override
  String get matchActionFailed => '操作失败，请重试';

  @override
  String get userProfile => '个人资料';

  @override
  String get basicInfo => '基本信息';

  @override
  String get requestedAt => '请求时间';

  @override
  String get noProfileData => '没有可用的资料';

  @override
  String get acceptedMatches => '已接受的配对';

  @override
  String get acceptedMatchesDescription => '接受您请求的人';

  @override
  String get noAcceptedMatches => '暂无已接受的配对';

  @override
  String matchAcceptedBy(Object name) {
    return '$name接受了您的配对请求';
  }

  @override
  String get acceptedAt => '接受时间';

  @override
  String get incomingRequests => '收到的请求';

  @override
  String get acceptedNotifications => '接受通知';
}
