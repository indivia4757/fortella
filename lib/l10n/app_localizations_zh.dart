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
  String get palmReading => '手相分析';

  @override
  String get faceReading => '面部分析结果';

  @override
  String get palmInstruction => '拍摄手掌，AI为您解读命运';

  @override
  String get faceInstruction => '请拍摄或选择面部照片';

  @override
  String get aiAnalysisDescription => 'AI为您分析运势\n生成专属报告';

  @override
  String get palmAnalysisDescription => '拍摄一只手即可分析\n双手可提升准确度';

  @override
  String get leftHand => '左手';

  @override
  String get rightHand => '右手';

  @override
  String get leftHandDescription => '基础倾向';

  @override
  String get rightHandDescription => '当前倾向';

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
  String get analyzeFortune => '查看运势';

  @override
  String get comprehensivePalmAnalysis => '手相分析结果';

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
  String imageSelectionError(Object error) {
    return '图片选择错误：$error';
  }

  @override
  String fortuneAnalysisError(Object error) {
    return '分析错误：$error';
  }

  @override
  String get comprehensivePalmResult => '手相分析结果';

  @override
  String get leftHandResult => '左手手相分析';

  @override
  String get rightHandResult => '右手手相分析';

  @override
  String get faceReadingResult => '面相分析结果';

  @override
  String get aiFortuneDescription => 'AI为您揭示专属运势';

  @override
  String get fortuneCheckDescription => '拍摄手掌照片\n查看您的运势';

  @override
  String get leftHandLabel => '左手（基础倾向）';

  @override
  String get rightHandLabel => '右手（当前倾向）';

  @override
  String get analyzeComprehensivePalm => '手相综合分析';

  @override
  String get analyzeLeftHand => '左手手相分析';

  @override
  String get analyzeRightHand => '右手手相分析';

  @override
  String get analysisInProgress => '正在分析您的运势...';

  @override
  String get copyResult => '复制结果';

  @override
  String get shareResult => '分享结果';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get shareTitle => 'Fortella - 运势结果';

  @override
  String get coupleCompatibility => '缘分分析';

  @override
  String get coupleCompatibilityDescription => 'AI为两人分析缘分与合拍度';

  @override
  String get coupleCompatibilityAnalysis => '缘分分析结果';

  @override
  String get faceCompatibilityDescription => '上传两人面部照片\n分析缘分';

  @override
  String get palmCompatibilityDescription => '上传两人手掌照片\n分析缘分';

  @override
  String get analysisMethodSelection => '选择分析方式';

  @override
  String get faceCompatibility => '面相缘分';

  @override
  String get faceAnalysis => '面相分析';

  @override
  String get palmCompatibility => '手相缘分';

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
  String get analyzeCompatibility => '分析缘分';

  @override
  String get analyzePalmCompatibility => '分析手相缘分';

  @override
  String get analyzingCompatibility => '正在分析缘分...';

  @override
  String get analyzingPalmCompatibility => '正在分析手相缘分...';

  @override
  String get compatibilityAnalysisResult => '缘分分析结果';

  @override
  String get palmCompatibilityAnalysisResult => '手相缘分结果';

  @override
  String compatibilityAnalysisError(Object error) {
    return '缘分分析错误：$error';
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
  String reportError(Object error) {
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
  String copyFailed(Object error) {
    return '复制失败：$error';
  }

  @override
  String shareFailed(Object error) {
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
  String get fortuneInfo => '运势档案';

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
  String get sajuFortune => '四柱分析';

  @override
  String get sajuFortuneDescription => '从出生数据解读天生命运';

  @override
  String get biorhythm => '生物节律';

  @override
  String get todayFortune => '今日运势';

  @override
  String get monthlyFortune => '本月运势';

  @override
  String get biorhythmDescription => '身体·心灵·头脑状态检测';

  @override
  String get todayFortuneDescription => '今天等待着您的能量与运势';

  @override
  String get monthlyFortuneDescription => '本月主要趋势与幸运时机';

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
  String get palmAdRequired => '请观看广告以使用手相分析。\n请重试。';

  @override
  String get sajuAdRequired => '请观看广告以使用四柱分析。\n请重试。';

  @override
  String get compatibilityAdRequired => '请观看广告以使用缘分分析。\n请重试。';

  @override
  String get analyzing => '分析中';

  @override
  String get calculatingBiorhythm => '正在计算生物节律...';

  @override
  String get generatingTodayFortune => '根据您的资料\n正在生成今日运势...';

  @override
  String get generatingMonthlyFortune => '根据您的资料\n正在生成月度运势...';

  @override
  String get analyzeBiorhythm => '查看生物节律';

  @override
  String get generateTodayFortune => '查看今日运势';

  @override
  String get generateMonthlyFortune => '查看本月运势';

  @override
  String get biorhythmAnalysisDescription => '根据出生日期\n分析身体·心灵·头脑节律。';

  @override
  String get todayFortuneAnalysisDescription => 'AI根据您的资料\n为您生成今日运势。';

  @override
  String get monthlyFortuneAnalysisDescription => 'AI根据您的资料\n为您生成月度运势。';

  @override
  String get profileRequired => '需要完善资料';

  @override
  String get palmImageRequired => '需要手相图片';

  @override
  String profileRequiredMessage(Object feature) {
    return '请完善您的个人资料\n以查看$feature。';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return '请上传手掌照片\n以查看$feature。';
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
  String get fortuneDisclaimer => '* 此结果仅供娱乐和自我参考。';

  @override
  String get share => '分享';

  @override
  String get refresh => '刷新';

  @override
  String get send => '发送';

  @override
  String get close => '关闭';

  @override
  String get profile => '资料';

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
  String get dailyFortune => '今日运势';

  @override
  String get analysisInterrupted => '分析中断';

  @override
  String get analysisInterruptedMessage => '正在分析您的运势。\n确定要停止并退出吗？';

  @override
  String get continueAnalysis => '继续分析';

  @override
  String get stopAndExit => '停止并退出';

  @override
  String estimatedTime(Object seconds) {
    return '预计时间：约 $seconds 秒';
  }

  @override
  String get almostDone => '即将完成...';

  @override
  String get couplePalmCompatibilityAnalysis => '手相缘分分析';

  @override
  String get adSkippedCompatibilityMessage => '需要观看广告才能生成分析。请再次点击按钮。';

  @override
  String get adLoadingCompatibilityMessage => '正在加载广告。请稍后再试分析。';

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
  String profileInfoTitle(Object name) {
    return '$name的信息';
  }

  @override
  String get sajuAnalysisTitle => '四柱分析';

  @override
  String get sajuAnalysisDescription => '基于出生日期与时间\n生成四柱八字分析结果。\n填写中文名可加入五行分析。';

  @override
  String get sajuProfileRequiredMessage => '请先完善资料\n以查看四柱分析。';

  @override
  String get viewSajuFortune => '查看四柱分析';

  @override
  String get analyzingSaju => '正在生成四柱分析...';

  @override
  String get sajuResultTitle => '四柱分析结果';

  @override
  String get adSkippedSajuMessage => '请观看完广告以查看四柱分析。';

  @override
  String fortuneGenerationError(Object error) {
    return '生成运势时出错：$error';
  }

  @override
  String get shareSajuTitle => '我的四柱分析结果';

  @override
  String get shareAppFooter => '- Fortella 运势结果';

  @override
  String shareTodayFortuneTitle(Object date, Object name) {
    return '$name的今日运势 ($date)';
  }

  @override
  String shareMonthlyFortuneTitle(Object month, Object name) {
    return '$name的$month运势';
  }

  @override
  String get myProfile => '我的资料';

  @override
  String get partnerProfile => '对方资料';

  @override
  String get profileRequiredTitle => '需要个人资料信息';

  @override
  String get destinyMatch => '缘分匹配';

  @override
  String get findDestinyMatch => '寻找缘分';

  @override
  String get chatList => '聊天列表';

  @override
  String get searchingDestiny => '正在寻找有缘人...';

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
  String get compatibilityAnalysis => '缘分结果';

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
  String get sajuCompatibility => '四柱';

  @override
  String get ageCompatibility => '年龄';

  @override
  String compatibilityAnalysisFor(Object name) {
    return '与$name的缘分分析';
  }

  @override
  String get sajuBasedCompatibility => '四柱缘分分析';

  @override
  String get totalAdvice => '综合建议';

  @override
  String get perfectMatch => '天作之合';

  @override
  String get goodMatch => '高契合';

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
  String get sajuFourPillars => '四柱八字分析';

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
  String get zodiacCompatibilityTitle => '星座缘分';

  @override
  String get chineseZodiacCompatibilityTitle => '生肖缘分';

  @override
  String get ageCompatibilityTitle => '年龄分析';

  @override
  String get heavenlyStem => '天干';

  @override
  String get earthlyBranch => '地支';

  @override
  String get analyzingSajuInfo => '正在分析出生档案信息...';

  @override
  String get loadingDetailInfo => '正在加载详细信息...';

  @override
  String get gradeDescriptionPerfect => '命中注定的相遇！你们完美互补。';

  @override
  String get gradeDescriptionGood => '契合度高。你们有很多匹配之处。';

  @override
  String get gradeDescriptionAverage => '契合度一般。通过努力可以建立良好关系。';

  @override
  String get gradeDescriptionChallenge => '有挑战的组合。需要努力互相理解。';

  @override
  String get gradeDescriptionDifficult => '相克关系。但爱可以克服一切。';

  @override
  String get advicePerfect => '天作之合！你们像拼图一样完美互补。有很多自然契合的地方，可以保持舒适的关系。请珍惜这段缘分！';

  @override
  String get adviceGood => '你们的契合度较高。发挥彼此优点，沟通会加深关系。';

  @override
  String get adviceAverage => '契合度一般。认可和尊重差异能建立更好的关系。';

  @override
  String get adviceChallenge => '有挑战的组合，但并非不可能。需要理解和接受差异。通过对话解决冲突，感恩小事。';

  @override
  String get adviceDifficult => '从命理上来说比较困难，但爱超越命运。需要深刻的理解和耐心。一起克服困难会让关系更加牢固。';

  @override
  String get bornYear => '年出生';

  @override
  String get findDestinyMatchDescription => '寻找与您有缘的人';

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
  String get relationSameElement => '相同元素 (高契合)';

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
  String get zodiacDescNoInfo => '星座信息不足，无法准确分析。';

  @override
  String get noInfo => '无信息';

  @override
  String get chineseZodiacRelationSamhap => '高对齐';

  @override
  String get chineseZodiacRelationYukhap => '稳定对齐';

  @override
  String get chineseZodiacRelationSangchung => '可能紧张';

  @override
  String get chineseZodiacRelationNormal => '中性对齐';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB呈现较高的对齐模式，你们更容易形成协同。';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB呈现稳定的对齐模式，更容易拉近距离。';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB可能存在差异倾向，但通过理解与体谅可以协调。';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacA和$zodiacB呈现中性对齐模式，关系可在努力中逐步发展。';
  }

  @override
  String get chineseZodiacDescNoInfo => '生肖信息不足，无法准确分析。';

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
  String get sajuDescExcellent => '四柱缘分很好。气场和谐，关系更稳定。';

  @override
  String get sajuDescGood => '四柱缘分较好。努力可以维持良好关系。';

  @override
  String get sajuDescAverage => '四柱缘分一般。认可差异很重要。';

  @override
  String get sajuDescChallenging => '四柱组合有挑战。但命理只是参考，爱和努力可以克服一切。';

  @override
  String get sajuDescNoInfo => '四柱信息不足，无法准确分析。';

  @override
  String get pillarDayImportance => '日柱代表本质和配偶运 - 最重要的柱。';

  @override
  String get pillarYearImportance => '年柱代表祖先运和童年环境。';

  @override
  String get pillarMonthImportance => '月柱代表成长环境与青年阶段。';

  @override
  String get pillarHourImportance => '时柱代表后期生活阶段。';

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

  @override
  String get tabHome => '首页';

  @override
  String get tabReadings => '运势';

  @override
  String get tabMatching => '配对';

  @override
  String get tabChat => '聊天';

  @override
  String get tabProfile => '资料';

  @override
  String get readingsHubTitle => '运势菜单';

  @override
  String get readingsSectionTitle => '分析菜单';

  @override
  String get dailyInsightsTitle => '每日运势';

  @override
  String get relationshipInsightsTitle => '缘分';

  @override
  String get connectSectionTitle => '缘分';

  @override
  String get homeGreetingTitle => '你好';

  @override
  String get homeGreetingSubtitle => '查看今日运势。';

  @override
  String get startInsight => '查看运势';

  @override
  String get noActiveChats => '暂无进行中的聊天';

  @override
  String get chatStartPrompt => '开始对话吧';

  @override
  String get chatInputHint => '输入消息...';

  @override
  String get handInsightTitle => '手相分析';

  @override
  String get handInsightSubtitle => '拍摄手掌，AI为您解读掌纹。';

  @override
  String get handInsightCaptureTitle => '拍摄手部照片';

  @override
  String get handInsightCaptureHint => '请在光线充足处清晰拍摄手掌。';

  @override
  String get handInsightSideTitle => '选择手部方向';

  @override
  String get handInsightAnalyze => '分析手相';

  @override
  String get handInsightResultTitle => '手相分析报告';

  @override
  String get handInsightEducationNote => '基于可见手部结构的教育叠加，不做未来预测。';

  @override
  String get handInsightSummaryTitle => '摘要';

  @override
  String get handInsightExploreTitle => '线路探索';

  @override
  String get handInsightDetailTitle => '线路详情';

  @override
  String get lineCardAnatomyTitle => '解剖学';

  @override
  String get lineCardHistoryTitle => '历史与文化';

  @override
  String get lineCardPracticeTitle => '反思练习';

  @override
  String get summaryCard1Title => '观察重点';

  @override
  String get summaryCard1Body => '先观察手掌形状、皮肤纹理和主要折痕，再看细节。';

  @override
  String get summaryCard2Title => '线条差异';

  @override
  String get summaryCard2Body => '线条深浅与断续属自然变化，也受动作与习惯影响。';

  @override
  String get summaryCard3Title => '语境提醒';

  @override
  String get summaryCard3Body => '不同地区与时代的解释不同，把它当作故事更合适。';

  @override
  String get summaryCard4Title => '自我反思';

  @override
  String get summaryCard4Body => '用叠加引导你关注习惯、压力与沟通方式。';

  @override
  String get summaryCard5Title => '护理意识';

  @override
  String get summaryCard5Body => '如有不适或疼痛，请优先护理并咨询专业人士。';

  @override
  String get lineLifeTitle => '生命线';

  @override
  String get lineLifeSummary => '拇指附近的弧线，常被作为生命力的象征。';

  @override
  String get lifeAnatomyBody => '由拇指活动与握持形成的自然屈曲折痕。';

  @override
  String get lifeHistoryBody => '许多传统将其视为生命力象征，现代更多视为故事隐喻。';

  @override
  String get lifePracticeBody => '想想休息、运动与日常节律如何影响你的精力。';

  @override
  String get lineHeadTitle => '智慧线';

  @override
  String get lineHeadSummary => '横贯掌心的线条，被用于描述思考方式。';

  @override
  String get headAnatomyBody => '掌心反复屈曲时形成的主要折痕之一。';

  @override
  String get headHistoryBody => '经典文本常把它与专注与思维联系起来。';

  @override
  String get headPracticeBody => '回顾你的学习方式与需要结构化的地方。';

  @override
  String get lineHeartTitle => '感情线';

  @override
  String get lineHeartSummary => '手指下方的上部线条，常被联想到情感表达。';

  @override
  String get heartAnatomyBody => '由手指屈曲与掌心张力形成的折痕。';

  @override
  String get heartHistoryBody => '在多种文化中作为共情与关系的象征。';

  @override
  String get heartPracticeBody => '思考近期关系中的情绪表达与边界。';

  @override
  String get lineFateTitle => '命运线';

  @override
  String get lineFateSummary => '从掌心下方向上延伸的竖线，被视作方向感象征。';

  @override
  String get fateAnatomyBody => '并非人人清晰可见，属于自然差异。';

  @override
  String get fateHistoryBody => '有传统把它与工作/目标联系，也有文化不强调。';

  @override
  String get fatePracticeBody => '检查你的长期项目节奏与目标设定。';

  @override
  String get lineSunTitle => '太阳线';

  @override
  String get lineSunSummary => '无名指下方竖线，常与表达与创造联系。';

  @override
  String get sunAnatomyBody => '手指活动可能在此形成细小折痕。';

  @override
  String get sunHistoryBody => '旧文献中常被视为认可或成就的象征。';

  @override
  String get sunPracticeBody => '记录让你更有表达欲与自信的时刻。';

  @override
  String get lineHealthTitle => '健康线';

  @override
  String get lineHealthSummary => '靠近小指的斜线，需要谨慎解读。';

  @override
  String get healthAnatomyBody => '与手掌压力和肌肉紧张相关的折痕。';

  @override
  String get healthHistoryBody => '部分传统将其与身心状态关联，但不作医学判断。';

  @override
  String get healthPracticeBody => '留意睡眠、水分与压力管理。';

  @override
  String get lineMarriageTitle => '婚姻线';

  @override
  String get lineMarriageSummary => '小指下方掌缘的短线。';

  @override
  String get marriageAnatomyBody => '掌缘皮肤折叠形成的小折痕。';

  @override
  String get marriageHistoryBody => '传统中与伴侣关系有关，现代多作象征。';

  @override
  String get marriagePracticeBody => '整理自己对沟通与承诺的期待。';

  @override
  String get lineTravelTitle => '旅行线';

  @override
  String get lineTravelSummary => '掌心外侧下方的短线。';

  @override
  String get travelAnatomyBody => '手腕旋转与掌心拉伸产生的折痕。';

  @override
  String get travelHistoryBody => '民俗常将其与移动与变化联系。';

  @override
  String get travelPracticeBody => '思考新环境带来的能量变化与恢复方式。';

  @override
  String get lineIntuitionTitle => '直觉线';

  @override
  String get lineIntuitionSummary => '掌外侧弧线附近的线条，与敏感度相关联。';

  @override
  String get intuitionAnatomyBody => '常见于手部姿势习惯形成的细痕。';

  @override
  String get intuitionHistoryBody => '在部分文化中作为直觉的隐喻。';

  @override
  String get intuitionPracticeBody => '记录直觉并用事实校验。';

  @override
  String get handInsightTapHint => '点击线路或下方标签查看详情。';

  @override
  String get insightHeroTitle => '您的专属运势';

  @override
  String get insightHeroDescription => 'AI根据个人资料与手相图像为您解读运势。';

  @override
  String handInsightAnalysisError(Object error) {
    return '手相分析错误：$error';
  }

  @override
  String get overviewTitle => '综合概述';

  @override
  String get scoreExcellent => '非常好';

  @override
  String get scoreVeryGood => '很好';

  @override
  String get scoreGood => '良好';

  @override
  String get scoreFair => '一般';

  @override
  String get scoreNeedsAttention => '需要注意';

  @override
  String get viewOtherRecommendations => '查看其他推荐';

  @override
  String get tabExplore => '运势';

  @override
  String get tabMyReports => '报告';

  @override
  String get exploreTitle => '运势菜单';

  @override
  String get exploreAiAnalysis => 'AI运势';

  @override
  String get exploreDailyInsights => '每日运势';

  @override
  String get myReportsTitle => '我的记录';

  @override
  String get myReportsEmpty => '暂无保存的结果';

  @override
  String get myReportsEmptyHint => '运势分析结果将自动保存在这里';

  @override
  String get myReportsViewAll => '查看全部';

  @override
  String get myReportsRecent => '最近结果';

  @override
  String get myReportsDelete => '删除';

  @override
  String get myReportsDeleteConfirm => '确定删除此结果吗？';

  @override
  String get myReportsDeleteDone => '结果已删除';

  @override
  String get myReportsClearAll => '全部删除';

  @override
  String get myReportsClearConfirm => '确定删除所有结果吗？';

  @override
  String get myReportsSettings => '设置';

  @override
  String get reportTypePalm => '手相';

  @override
  String get reportTypeCouple => '缘分';

  @override
  String get reportTypeSaju => '四柱';

  @override
  String get reportTypeToday => '今日运势';

  @override
  String get reportTypeMonthly => '月度运势';

  @override
  String get reportTypeBiorhythm => '生物节律';

  @override
  String get featureNew => 'NEW';

  @override
  String get exploreStartAnalysis => '查看运势';

  @override
  String get onboardingTitle1 => 'AI运势解读';

  @override
  String get onboardingDesc1 => '从四柱到手相和生物节律\nAI为您解读命运';

  @override
  String get onboardingTitle2 => '每日专属运势';

  @override
  String get onboardingDesc2 => '设置资料后\n即可获得每日专属运势';

  @override
  String get onboardingTitle3 => '立即开始';

  @override
  String get onboardingDesc3 => '免费查看运势\n保存您的结果';

  @override
  String get onboardingSetupProfile => '设置个人资料';

  @override
  String get onboardingSkip => '以后再说';

  @override
  String get onboardingNext => '下一步';

  @override
  String get tarotReading => '塔罗牌';

  @override
  String get tarotDescription => '通过AI抽取的塔罗牌，为您传递此刻最需要的信息';

  @override
  String get tarotInstruction => '选择牌阵，心中想着您的问题';

  @override
  String get selectSpread => '选择牌阵';

  @override
  String get threeCardSpread => '三张牌（过去·现在·未来）';

  @override
  String get fiveCardSpread => '五张牌（深度分析）';

  @override
  String get celticCrossSpread => '凯尔特十字（10张综合解读）';

  @override
  String get tarotQuestion => '问题（选填）';

  @override
  String get tarotQuestionHint => '输入您的问题（选填）';

  @override
  String get startTarotReading => '抽牌';

  @override
  String get generatingTarot => '正在解读您的塔罗牌...';

  @override
  String get tarotAdRequired => '观看短视频后\n即可解锁塔罗解读';

  @override
  String get tarotDisclaimer => 'AI塔罗仅供娱乐与自我反思，\n不替代专业咨询';

  @override
  String shareTarotTitle(String name, String date) {
    return '$name的塔罗解读（$date）';
  }

  @override
  String get tabTarot => '塔罗';

  @override
  String get tabMy => '我的';

  @override
  String get quickAccess => '快速入口';

  @override
  String get reportTypeFace => '面相';

  @override
  String get faceReadingTitle => '面相分析';

  @override
  String get faceReadingDesc => 'AI通过面部照片解读您的运势';

  @override
  String get analyzingFaceReading => '正在分析面相...';

  @override
  String get faceAdRequired => '观看广告后即可使用面相分析。\n请重试。';

  @override
  String shareFaceReadingTitle(String name, String date) {
    return '$name的面相分析 ($date)';
  }

  @override
  String get analyzeFaceReading => '分析面相';

  @override
  String get lockedContent => '此内容已锁定';

  @override
  String get unlockFullReport => '查看完整报告';

  @override
  String get watchAdForSummary => '观看广告查看摘要';

  @override
  String get curiosityHook => '想看完整分析吗？';

  @override
  String get settingsTitle => '设置';

  @override
  String get clearAllData => '清除所有数据';

  @override
  String get clearAllDataConfirm => '确定要删除所有保存的数据吗？此操作无法撤销。';

  @override
  String get dataCleared => '所有数据已清除';

  @override
  String get creditBalance => '积分余额';

  @override
  String creditCount(int count) {
    return '$count';
  }

  @override
  String get creditNeeded => '需要积分';

  @override
  String get creditNeededDesc => '每次分析需要1个积分';

  @override
  String get creditPack5 => '5个积分';

  @override
  String get creditPack15 => '15个积分';

  @override
  String get creditPack30 => '30个积分';

  @override
  String get creditWatchAd => '观看广告获取免费积分';

  @override
  String creditUsed(int remaining) {
    return '已使用1个积分（剩余：$remaining）';
  }

  @override
  String get signInTitle => '欢迎使用 Fortella';

  @override
  String get signInSubtitle => '登录后可在多设备间同步积分';

  @override
  String get signInWithApple => '通过 Apple 登录';

  @override
  String get signInWithGoogle => '通过 Google 登录';

  @override
  String get continueWithoutAccount => '无需账户继续使用';

  @override
  String get accountSettings => '账户';

  @override
  String get signOut => '退出登录';

  @override
  String get signOutConfirm => '确定要退出登录吗？将切换为匿名账户。';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountConfirm => '确定要删除账户吗？所有云端数据将被立即删除，无法恢复。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyPolicyContent =>
      '隐私政策\n\n1. 收集信息\n社交登录标识（ID）\n\n2. 收集目的\n用户识别和积分管理\n\n3. 保留期限\n注销账户时立即删除\n\n4. 第三方共享\n无\n\n5. 联系方式\ncontact@fortella.app';

  @override
  String get accountLinked => '账户已关联';

  @override
  String get linkAccount => '关联账户';

  @override
  String get streakTitle => '连续签到';

  @override
  String streakDays(int count) {
    return '连续签到$count天';
  }

  @override
  String get streakReward => '连续签到3天可获得1个免费积分';

  @override
  String get streakCongrats => '获得奖励！';

  @override
  String get streakRewardReceived => '签到奖励：获得1个免费积分！';

  @override
  String get dailyCheckIn => '今日已签到！';

  @override
  String get greetingMorning => '早上好';

  @override
  String get greetingAfternoon => '下午好';

  @override
  String get greetingEvening => '晚上好';

  @override
  String get dailyMotivation1 => '愿好运今天与你同在';

  @override
  String get dailyMotivation2 => '新的可能性正在向你招手';

  @override
  String get dailyMotivation3 => '今天请相信你的直觉';

  @override
  String get dailyMotivation4 => '小小的改变带来大大的幸运';

  @override
  String get dailyMotivation5 => '今天可能会遇到特别的缘分';

  @override
  String get dailyMotivation6 => '倾听内心的声音';

  @override
  String get dailyMotivation7 => '用正能量填满你的一天';

  @override
  String get emptyStateFirstFortune => '去看第一次运势';

  @override
  String get sharePromptTitle => '把结果分享给朋友吧';

  @override
  String get shareAsImage => '分享图片';

  @override
  String get shareAsText => '分享文字';

  @override
  String get onboardingAhaTitle => '你的星座运势';

  @override
  String get onboardingAhaDesc => '选择生日即可查看迷你运势';

  @override
  String get onboardingAhaMore => '完善个人资料可获得更详细的分析 ✨';

  @override
  String get zodiacAries => '白羊座';

  @override
  String get zodiacTaurus => '金牛座';

  @override
  String get zodiacGemini => '双子座';

  @override
  String get zodiacCancer => '巨蟹座';

  @override
  String get zodiacLeo => '狮子座';

  @override
  String get zodiacVirgo => '处女座';

  @override
  String get zodiacLibra => '天秤座';

  @override
  String get zodiacScorpio => '天蝎座';

  @override
  String get zodiacSagittarius => '射手座';

  @override
  String get zodiacCapricorn => '摩羯座';

  @override
  String get zodiacAquarius => '水瓶座';

  @override
  String get zodiacPisces => '双鱼座';

  @override
  String get zodiacFortuneAries => '充满激情和勇气的你！新的开始蕴含着强大的能量。';

  @override
  String get zodiacFortuneTaurus => '追求稳定与富足的你！坚持不懈的努力终将结出硕果。';

  @override
  String get zodiacFortuneGemini => '机智与沟通能力出众的你！多样的人脉将为你带来好运。';

  @override
  String get zodiacFortuneCancer => '温暖而直觉敏锐的你！身边的人是你幸运的钥匙。';

  @override
  String get zodiacFortuneLeo => '魅力与自信满满的你！展现领导力的机会即将到来。';

  @override
  String get zodiacFortuneVirgo => '细腻而善于分析的你！追求完美的努力将带来特别的机会。';

  @override
  String get zodiacFortuneLibra => '热爱和谐与美的你！平衡的选择将招来好运。';

  @override
  String get zodiacFortuneScorpio => '拥有深刻洞察力和专注力的你！相信直觉，重大转折即将来临。';

  @override
  String get zodiacFortuneSagittarius => '热爱自由与冒险的你！新的体验将丰富你的人生。';

  @override
  String get zodiacFortuneCapricorn => '责任感与耐心的代名词！默默的努力很快就会得到丰厚回报。';

  @override
  String get zodiacFortuneAquarius => '独创而进步的你！独特的视角将创造特别的机会。';

  @override
  String get zodiacFortunePisces => '情感与想象力丰富的你！艺术感将为你打开幸运之门。';

  @override
  String get czRat => '鼠';

  @override
  String get czOx => '牛';

  @override
  String get czTiger => '虎';

  @override
  String get czRabbit => '兔';

  @override
  String get czDragon => '龙';

  @override
  String get czSnake => '蛇';

  @override
  String get czHorse => '马';

  @override
  String get czGoat => '羊';

  @override
  String get czMonkey => '猴';

  @override
  String get czRooster => '鸡';

  @override
  String get czDog => '狗';

  @override
  String get czPig => '猪';

  @override
  String get diaryTitle => '我的运势日记';

  @override
  String get diaryHint => '写下你对这次运势的感想...';

  @override
  String get diarySave => '保存';

  @override
  String get diarySaved => '日记已保存';

  @override
  String get diaryEmpty => '点击记录你的想法';

  @override
  String get palmEduTitle => '手相指南';

  @override
  String get palmEduBannerTitle => '学习手相线';

  @override
  String get palmEduBannerDesc => '了解每条手相线的含义和解读方法';

  @override
  String get palmEduIntroTitle => '手相学基础';

  @override
  String get palmEduIntroDesc => '手相学是有数千年历史的自我认知工具。通过手掌的线条和形态，可以解读性格、才能和人生走向。';

  @override
  String get palmEduMajorLines => '四大主线';

  @override
  String get palmEduLifeLine => '生命线';

  @override
  String get palmEduLifeLineDesc => '从拇指和食指之间开始，向手腕方向延伸。代表生命力、健康和活力。';

  @override
  String get palmEduLifeLineTips =>
      '生命线的长度与寿命没有直接关系。线的深度和清晰度更重要——越深越清晰表示生命力越强。';

  @override
  String get palmEduHeadLine => '智慧线';

  @override
  String get palmEduHeadLineDesc => '从拇指和食指之间开始，横穿手掌。展示思维方式、智力和学习风格。';

  @override
  String get palmEduHeadLineTips => '直线型表示逻辑分析型思维，曲线型表示创意直觉型思维。线越长代表越喜欢深度思考。';

  @override
  String get palmEduHeartLine => '感情线';

  @override
  String get palmEduHeartLineDesc => '从小指下方开始，向食指方向延伸。代表情感表达、爱情和人际关系风格。';

  @override
  String get palmEduHeartLineTips =>
      '延伸到食指表示追求理想爱情，在中指处结束表示务实的恋爱观。曲线越深表示情感越丰富。';

  @override
  String get palmEduFateLine => '命运线';

  @override
  String get palmEduFateLineDesc => '从手腕向中指方向垂直上升。展示职业方向、人生目标和社会成就。';

  @override
  String get palmEduFateLineTips => '没有命运线不用担心——自由生活的人常见。分成多条表示多才多艺。';

  @override
  String get palmEduMinorLines => '辅助线';

  @override
  String get palmEduSunLine => '太阳线（成功线）';

  @override
  String get palmEduSunLineDesc => '无名指下方的垂直线，与名誉、成功和艺术才能相关。';

  @override
  String get palmEduSunLineTips => '太阳线清晰表示有获得公众认可的可能。它可能较晚出现，持续努力很重要。';

  @override
  String get palmEduHealthLine => '健康线';

  @override
  String get palmEduHealthLineDesc => '从小指下方向手腕方向延伸，表示整体健康状况。';

  @override
  String get palmEduHealthLineTips => '没有健康线反而是好兆头。线条明显可能意味着需要更加关注健康。';

  @override
  String get palmEduMarriageLine => '婚姻线';

  @override
  String get palmEduMarriageLineDesc => '小指下方、感情线上方的短横线，表示重要姻缘和结婚时机。';

  @override
  String get palmEduMarriageLineTips =>
      '线的数量不代表结婚次数——而是深厚缘分的数量。最长最清晰的线代表最重要的姻缘。';

  @override
  String get palmEduHandShape => '手型分析';

  @override
  String get palmEduHandShapeTitle => '手掌和手指形态';

  @override
  String get palmEduHandShapeDesc => '手掌大小、手指长度比例、关节形态等也是了解性格和才能的重要因素。';

  @override
  String get palmEduHandShapeTips => '宽手掌短手指表示务实性格，窄手掌长手指表示分析学术型。关节突出者偏好系统性思维。';

  @override
  String get palmEduTipTitle => '更准确的分析';

  @override
  String get palmEduTipDesc =>
      '双手一起分析结果更准确。左手展示天生特质，右手展示后天努力的成果。在明亮光线下轻轻张开手掌拍照。';

  @override
  String get seasonNewYear => '新年运势';

  @override
  String get seasonNewYearDesc => '新年伊始，查看今年的运势吧';

  @override
  String get seasonSpring => '春季新起点';

  @override
  String get seasonSpringDesc => '新的开始，查看今日运势吧';

  @override
  String get seasonSummer => '夏季手相分析';

  @override
  String get seasonSummerDesc => '活力四射的夏天，通过手相读取你的能量';

  @override
  String get seasonAutumn => '秋季面相分析';

  @override
  String get seasonAutumnDesc => '收获的季节，读取你面相中的故事';

  @override
  String get seasonYearEnd => '明年运势预览';

  @override
  String get seasonYearEndDesc => '年末之际，提前查看明年的运势';

  @override
  String get seasonTagSpring => '春季推荐';

  @override
  String get seasonTagSummer => '夏季推荐';

  @override
  String get seasonTagAutumn => '秋季推荐';

  @override
  String get seasonTagWinter => '冬季推荐';

  @override
  String get seasonTagEvent => '季节活动';

  @override
  String get referralTitle => '邀请朋友';

  @override
  String get referralDesc => '邀请朋友，双方各获得2个免费积分！';

  @override
  String get referralMyCode => '我的代码';

  @override
  String get referralEnterCode => '有朋友的推荐码吗？';

  @override
  String get referralApply => '使用';

  @override
  String referralShareText(String code) {
    return '在Fortella获取免费AI运势！推荐码：$code\nhttps://fortella.app';
  }

  @override
  String referralCount(int count) {
    return '$count位朋友接受了邀请';
  }

  @override
  String referralSuccess(int credits) {
    return '推荐码已使用！获得$credits个积分';
  }

  @override
  String get referralInvalidCode => '无效的推荐码';

  @override
  String get referralOwnCode => '不能使用自己的推荐码';

  @override
  String get referralAlreadyUsed => '已经使用过推荐码';

  @override
  String get referralAlreadyApplied => '推荐码已使用';

  @override
  String get referralError => '处理推荐码时出错';
}
