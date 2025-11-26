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
  String get analyzing => '分析中...';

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
}
