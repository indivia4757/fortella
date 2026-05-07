// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Fortella';

  @override
  String get palmReading => '手相占い';

  @override
  String get faceReading => '人相占い';

  @override
  String get palmInstruction => '手のひらの写真であなたの運命を読み解きます';

  @override
  String get faceInstruction => '顔写真を撮影または選択してください';

  @override
  String get aiAnalysisDescription => 'AIがあなたの運勢を分析し\nパーソナルレポートをお届けします';

  @override
  String get palmAnalysisDescription => '片手だけでも分析できます\n両手ならさらに正確に';

  @override
  String get leftHand => '左手';

  @override
  String get rightHand => '右手';

  @override
  String get leftHandDescription => '生まれ持った資質';

  @override
  String get rightHandDescription => '現在の傾向';

  @override
  String get leftHandDetail => '生まれつきの性格と才能';

  @override
  String get rightHandDetail => '現在の状況と努力の結果';

  @override
  String get takePhoto => '撮影する';

  @override
  String get retakePhoto => '撮り直す';

  @override
  String get takeFromCamera => 'カメラで撮影';

  @override
  String get selectFromGallery => 'ギャラリーから選択';

  @override
  String get selectAgain => '再選択';

  @override
  String get analyzeFortune => '運勢を見る';

  @override
  String get comprehensivePalmAnalysis => '手相分析結果';

  @override
  String get leftHandAnalysis => '左手の手相分析';

  @override
  String get rightHandAnalysis => '右手の手相分析';

  @override
  String get analyzingPhoto => 'AIが写真を分析しています...';

  @override
  String get error => 'エラー';

  @override
  String get ok => 'OK';

  @override
  String imageSelectionError(Object error) {
    return '画像選択エラー: $error';
  }

  @override
  String fortuneAnalysisError(Object error) {
    return '分析エラー: $error';
  }

  @override
  String get comprehensivePalmResult => '手相分析結果';

  @override
  String get leftHandResult => '左手の手相分析';

  @override
  String get rightHandResult => '右手の手相分析';

  @override
  String get faceReadingResult => '人相分析結果';

  @override
  String get aiFortuneDescription => 'AIがあなただけの運勢をお伝えします';

  @override
  String get fortuneCheckDescription => '手のひらを撮影して\nあなたの運勢を確認しましょう';

  @override
  String get leftHandLabel => '左手（生まれ持った資質）';

  @override
  String get rightHandLabel => '右手（現在の傾向）';

  @override
  String get analyzeComprehensivePalm => '手相総合分析';

  @override
  String get analyzeLeftHand => '左手の手相分析';

  @override
  String get analyzeRightHand => '右手の手相分析';

  @override
  String get analysisInProgress => '運勢を分析しています...';

  @override
  String get copyResult => '結果をコピー';

  @override
  String get shareResult => '結果をシェア';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get shareTitle => 'Fortella - 占い結果';

  @override
  String get coupleCompatibility => '相性占い';

  @override
  String get coupleCompatibilityDescription => '二人の相性をAIが占います';

  @override
  String get coupleCompatibilityAnalysis => '相性占い結果';

  @override
  String get faceCompatibilityDescription => '二人の顔写真から\n相性を分析します';

  @override
  String get palmCompatibilityDescription => '二人の手相写真から\n相性を分析します';

  @override
  String get analysisMethodSelection => '分析方法を選択';

  @override
  String get faceCompatibility => '人相で相性占い';

  @override
  String get faceAnalysis => '人相で分析';

  @override
  String get palmCompatibility => '手相で相性占い';

  @override
  String get palmAnalysis => '手相で分析';

  @override
  String get firstPerson => '1人目';

  @override
  String get secondPerson => '2人目';

  @override
  String get camera => 'カメラ';

  @override
  String get gallery => 'ギャラリー';

  @override
  String get analyzeCompatibility => '相性を占う';

  @override
  String get analyzePalmCompatibility => '手相で相性を占う';

  @override
  String get analyzingCompatibility => '相性を分析しています...';

  @override
  String get analyzingPalmCompatibility => '手相で相性を分析しています...';

  @override
  String get compatibilityAnalysisResult => '相性占い結果';

  @override
  String get palmCompatibilityAnalysisResult => '手相相性結果';

  @override
  String compatibilityAnalysisError(Object error) {
    return '相性分析エラー: $error';
  }

  @override
  String get reportContent => 'コンテンツを報告';

  @override
  String get reportTitle => '不適切なコンテンツの報告';

  @override
  String get reportDescription => '不適切または不快なコンテンツを見つけた場合は報告してください。';

  @override
  String get reportReasonHint => '報告理由を詳しくご記入ください...';

  @override
  String get cancel => 'キャンセル';

  @override
  String get submit => '送信';

  @override
  String get reportSubmitted => '報告が正常に送信されました';

  @override
  String reportError(Object error) {
    return '報告の送信に失敗しました: $error';
  }

  @override
  String get adWatchedAutoAnalysis => '広告視聴完了 - 自動的に分析を開始します。';

  @override
  String get adSkippedPalmMessage => '手相分析には広告の視聴が必要です。もう一度ボタンを押してください。';

  @override
  String get adSkippedFaceMessage => '人相分析には広告の視聴が必要です。もう一度ボタンを押してください。';

  @override
  String get adLoadingPalmMessage => '広告を読み込んでいます。手相分析はしばらくしてからお試しください。';

  @override
  String get adLoadingFaceMessage => '広告を読み込んでいます。人相分析はしばらくしてからお試しください。';

  @override
  String get adNotWatchedMessage => '広告を視聴していません。分析ボタンをもう一度押すか、広告をご視聴ください。';

  @override
  String get adLoadingWaitMessage => '広告を読み込んでいます。しばらくしてからお試しください。';

  @override
  String copyFailed(Object error) {
    return 'コピーに失敗しました: $error';
  }

  @override
  String shareFailed(Object error) {
    return 'シェアに失敗しました: $error';
  }

  @override
  String get reportProcessing => '報告を処理しています...';

  @override
  String get unknownError => '不明なエラーが発生しました。';

  @override
  String get profileSettings => 'プロフィール設定';

  @override
  String get name => '名前';

  @override
  String get nameHint => '名前を入力してください';

  @override
  String get birthDate => '生年月日';

  @override
  String get birthDateHint => '生年月日を選択してください';

  @override
  String get birthTime => '出生時刻';

  @override
  String get birthTimeHint => '出生時刻を選択してください';

  @override
  String get gender => '性別';

  @override
  String get male => '男性';

  @override
  String get female => '女性';

  @override
  String get profileInfo => 'プロフィール情報';

  @override
  String get saveProfile => 'プロフィールを保存';

  @override
  String get profileSaved => 'プロフィールが保存されました。';

  @override
  String get notification => 'お知らせ';

  @override
  String get enterName => '名前を入力してください。';

  @override
  String get selectBirthDate => '生年月日を選択してください。';

  @override
  String get selectBirthTime => '出生時刻を選択してください。';

  @override
  String get selectGender => '性別を選択してください。';

  @override
  String get age => '年齢';

  @override
  String ageYears(Object age) {
    return '$age歳';
  }

  @override
  String get birthTimeLabel => '出生時刻';

  @override
  String get fortuneInfo => '占い情報';

  @override
  String get zodiacSign => '星座';

  @override
  String get chineseZodiac => '干支';

  @override
  String get fourPillars => '四柱推命';

  @override
  String get palmImages => '手相画像';

  @override
  String get addImage => '追加';

  @override
  String get changeImage => '変更';

  @override
  String get deleteImage => '削除';

  @override
  String get selectImageSource => '画像を選択';

  @override
  String get leftHandImageSaved => '左手の画像が保存されました。';

  @override
  String get rightHandImageSaved => '右手の画像が保存されました。';

  @override
  String get imageSaveFailed => '画像の保存に失敗しました。';

  @override
  String imageSelectionFailed(Object error) {
    return '画像選択中にエラーが発生しました: $error';
  }

  @override
  String get deleteImageTitle => '画像を削除';

  @override
  String get deleteLeftHandConfirm => '左手の画像を削除しますか？';

  @override
  String get deleteRightHandConfirm => '右手の画像を削除しますか？';

  @override
  String get leftHandImageDeleted => '左手の画像が削除されました。';

  @override
  String get rightHandImageDeleted => '右手の画像が削除されました。';

  @override
  String get selectImageMethod => '画像の選択方法';

  @override
  String get useProfileImage => 'プロフィール画像を使用';

  @override
  String noProfileImage(Object hand) {
    return 'プロフィールに$handの画像がありません。';
  }

  @override
  String get sajuFortune => '四柱推命';

  @override
  String get sajuFortuneDescription => '生年月日で読み解くあなたの運命';

  @override
  String get biorhythm => 'バイオリズム';

  @override
  String get todayFortune => '今日の運勢';

  @override
  String get monthlyFortune => '今月の運勢';

  @override
  String get biorhythmDescription => '体・心・頭のコンディションチェック';

  @override
  String get todayFortuneDescription => '今日あなたに訪れる気の流れ';

  @override
  String get monthlyFortuneDescription => '今月の主な流れと幸運のタイミング';

  @override
  String get adRequired => '広告の視聴が必要';

  @override
  String adRequiredMessage(Object feature) {
    return '広告を最後まで視聴していません。\n$featureを見るには広告をご視聴ください。';
  }

  @override
  String get biorhythmAdRequired => 'バイオリズムを見るには広告をご視聴ください。';

  @override
  String get todayFortuneAdRequired => '今日の運勢を見るには広告をご視聴ください。';

  @override
  String get monthlyFortuneAdRequired => '今月の運勢を見るには広告をご視聴ください。';

  @override
  String get palmAdRequired => '手相占いを見るには広告を最後までご視聴ください。\nもう一度お試しください。';

  @override
  String get sajuAdRequired => '四柱推命を見るには広告を最後までご視聴ください。\nもう一度お試しください。';

  @override
  String get compatibilityAdRequired =>
      '相性占いを見るには広告を最後までご視聴ください。\nもう一度お試しください。';

  @override
  String get analyzing => '分析中';

  @override
  String get calculatingBiorhythm => 'バイオリズムを計算しています...';

  @override
  String get generatingTodayFortune => 'プロフィール情報をもとに\n今日の運勢を作成しています...';

  @override
  String get generatingMonthlyFortune => 'プロフィール情報をもとに\n今月の運勢を作成しています...';

  @override
  String get analyzeBiorhythm => 'バイオリズムを確認';

  @override
  String get generateTodayFortune => '今日の運勢を見る';

  @override
  String get generateMonthlyFortune => '今月の運勢を見る';

  @override
  String get biorhythmAnalysisDescription => '生年月日をもとに\n体・心・頭のリズムを分析します。';

  @override
  String get todayFortuneAnalysisDescription =>
      'プロフィール情報をもとに\nAIが今日の運勢をお伝えします。';

  @override
  String get monthlyFortuneAnalysisDescription =>
      'プロフィール情報をもとに\nAIが今月の運勢をお伝えします。';

  @override
  String get profileRequired => 'プロフィールが必要';

  @override
  String get palmImageRequired => '手相画像が必要です';

  @override
  String profileRequiredMessage(Object feature) {
    return '$featureを見るには\nプロフィールを完成させてください。';
  }

  @override
  String palmImageRequiredMessage(Object feature) {
    return '$featureを見るには\n手相写真を登録してください。';
  }

  @override
  String get goToProfileSettings => 'プロフィール設定へ';

  @override
  String get dateSelection => '日付選択';

  @override
  String get monthSelection => '月の選択';

  @override
  String get yesterday => '昨日';

  @override
  String get today => '今日';

  @override
  String get tomorrow => '明日';

  @override
  String get lastMonth => '先月';

  @override
  String get thisMonth => '今月';

  @override
  String get nextMonth => '来月';

  @override
  String get biorhythmChart => 'バイオリズムチャート';

  @override
  String get biorhythmDetails => 'バイオリズム詳細';

  @override
  String get todaysAdvice => '今日のアドバイス';

  @override
  String get physicalRhythm => '身体リズム';

  @override
  String get emotionalRhythm => '感情リズム';

  @override
  String get intellectualRhythm => '知性リズム';

  @override
  String get physical => '身体';

  @override
  String get emotional => '感情';

  @override
  String get intellectual => '知性';

  @override
  String get physicalDescription => '体力、健康、運動能力';

  @override
  String get emotionalDescription => '気分、感情、創造力';

  @override
  String get intellectualDescription => '思考力、集中力、学習能力';

  @override
  String get high => '高い';

  @override
  String get medium => '普通';

  @override
  String get low => '低い';

  @override
  String get fortuneResult => '占い結果';

  @override
  String get fortuneDisclaimer => '※ この結果は娯楽・参考用です。';

  @override
  String get share => 'シェア';

  @override
  String get refresh => '更新';

  @override
  String get send => '送信';

  @override
  String get close => '閉じる';

  @override
  String get profile => 'プロフィール';

  @override
  String get viewFortune => '運勢を見る';

  @override
  String get chineseName => '漢字名';

  @override
  String get chineseNameOptional => '漢字名（任意）';

  @override
  String get chineseNameHint => '例：山田太郎';

  @override
  String get chineseNameHelper => '漢字名を入力すると五行分析が含まれます';

  @override
  String get nameLabel => '名前';

  @override
  String get ageLabel => '年齢';

  @override
  String get genderLabel => '性別';

  @override
  String get zodiacSignLabel => '星座';

  @override
  String get chineseZodiacLabel => '干支';

  @override
  String get dailyFortune => '今日の運勢';

  @override
  String get analysisInterrupted => '分析中断';

  @override
  String get analysisInterruptedMessage => '現在運勢を分析しています。\n分析を中断して戻りますか？';

  @override
  String get continueAnalysis => '分析を続ける';

  @override
  String get stopAndExit => '中断して戻る';

  @override
  String estimatedTime(Object seconds) {
    return '推定時間：約$seconds秒';
  }

  @override
  String get almostDone => 'まもなく完了します...';

  @override
  String get couplePalmCompatibilityAnalysis => '手相相性占い';

  @override
  String get adSkippedCompatibilityMessage => '分析には広告の視聴が必要です。もう一度ボタンを押してください。';

  @override
  String get adLoadingCompatibilityMessage => '広告を読み込んでいます。分析はしばらくしてからお試しください。';

  @override
  String get biorhythmAllHigh => 'すべてのリズムが最高潮です！重要な決断や新しい挑戦に最適な時期です。';

  @override
  String get biorhythmAllLow => 'すべてのリズムが低調です。今日は休息を取り、エネルギーを充電しましょう。';

  @override
  String get biorhythmPhysicalHigh => '身体リズムが活発です。運動や活動的なことに最適な時期です。';

  @override
  String get biorhythmEmotionalHigh => '感情リズムが良好です。創作活動や人とのコミュニケーションに集中しましょう。';

  @override
  String get biorhythmIntellectualHigh => '知性リズムが優れています。学習や複雑な問題解決に最適な日です。';

  @override
  String get biorhythmStable => '今日は穏やかな状態です。日常のルーティンを保ちながらバランスを取りましょう。';

  @override
  String profileInfoTitle(Object name) {
    return '$nameさんの情報';
  }

  @override
  String get sajuAnalysisTitle => '四柱推命';

  @override
  String get sajuAnalysisDescription =>
      '生年月日と出生時刻をもとに\n四柱推命の分析結果を作成します。\n漢字名を入力すると五行分析が含まれます。';

  @override
  String get sajuProfileRequiredMessage => '四柱推命を見るには\nプロフィール情報を先に入力してください。';

  @override
  String get viewSajuFortune => '四柱推命を見る';

  @override
  String get analyzingSaju => '四柱推命の結果を作成中...';

  @override
  String get sajuResultTitle => '四柱推命の結果';

  @override
  String get adSkippedSajuMessage => '広告を視聴していません。四柱推命を見るには広告を最後までご視聴ください。';

  @override
  String fortuneGenerationError(Object error) {
    return '結果の作成中にエラーが発生しました: $error';
  }

  @override
  String get shareSajuTitle => '私の四柱推命結果';

  @override
  String get shareAppFooter => '- Fortella 占い結果';

  @override
  String shareTodayFortuneTitle(Object date, Object name) {
    return '$nameさんの今日の運勢（$date）';
  }

  @override
  String shareMonthlyFortuneTitle(Object month, Object name) {
    return '$nameさんの$monthの運勢';
  }

  @override
  String get myProfile => 'マイプロフィール';

  @override
  String get partnerProfile => 'お相手のプロフィール';

  @override
  String get profileRequiredTitle => 'プロフィール情報が必要です';

  @override
  String get destinyMatch => '運命のマッチング';

  @override
  String get findDestinyMatch => '運命の相手を探す';

  @override
  String get chatList => 'チャット一覧';

  @override
  String get searchingDestiny => '相性の良い相手を探しています...';

  @override
  String get noMatchesFound => 'おすすめの相手が見つかりませんでした';

  @override
  String get tryAgainLater => '後でもう一度お試しください';

  @override
  String get completeProfileFirst => '先にプロフィールを完成させてください';

  @override
  String get profileRequiredInfoMatching => '名前、生年月日、出生時刻、性別の情報が\n必要です。';

  @override
  String get goBack => '戻る';

  @override
  String get compatibilityAnalysis => '相性結果';

  @override
  String get matchRequest => 'マッチングリクエスト';

  @override
  String matchRequestSent(Object name) {
    return '$nameさんにマッチングリクエストを送りました！';
  }

  @override
  String get matchRequestFailed => 'マッチングリクエストに失敗しました。もう一度お試しください。';

  @override
  String get errorOccurred => 'エラーが発生しました';

  @override
  String get retry => '再試行';

  @override
  String get zodiacCompatibility => '星座';

  @override
  String get chineseZodiacCompatibility => '干支';

  @override
  String get sajuCompatibility => '四柱';

  @override
  String get ageCompatibility => '年齢';

  @override
  String compatibilityAnalysisFor(Object name) {
    return '$nameさんとの相性占い';
  }

  @override
  String get sajuBasedCompatibility => '四柱推命に基づく相性占い';

  @override
  String get totalAdvice => '総合アドバイス';

  @override
  String get perfectMatch => '運命の相手';

  @override
  String get goodMatch => '高い相性';

  @override
  String get averageMatch => '普通';

  @override
  String get needsEffort => '努力が必要';

  @override
  String get notCompatible => '相克';

  @override
  String bornInYear(Object year) {
    return '$year年生まれ';
  }

  @override
  String points(Object score) {
    return '$score点';
  }

  @override
  String scoreOutOf(Object max, Object score) {
    return '$score/$max点';
  }

  @override
  String get me => '自分';

  @override
  String get partner => '相手';

  @override
  String get cannotAnalyze => '分析不可';

  @override
  String get sajuFourPillars => '四柱推命（四柱）分析';

  @override
  String get dayPillar => '日柱';

  @override
  String get yearPillar => '年柱';

  @override
  String get monthPillar => '月柱';

  @override
  String get hourPillar => '時柱';

  @override
  String get spouseDestiny => '配偶者運・本質';

  @override
  String get ancestorDestiny => '先祖運';

  @override
  String get parentDestiny => '親の運';

  @override
  String get childDestiny => '子供の運';

  @override
  String get zodiacCompatibilityTitle => '星座の相性';

  @override
  String get chineseZodiacCompatibilityTitle => '干支の相性';

  @override
  String get ageCompatibilityTitle => '年齢の相性';

  @override
  String get heavenlyStem => '天干';

  @override
  String get earthlyBranch => '地支';

  @override
  String get analyzingSajuInfo => '四柱推命の情報を分析中です。';

  @override
  String get loadingDetailInfo => '詳細情報を読み込んでいます。';

  @override
  String get gradeDescriptionPerfect => '相性が非常に高いです。お互いを補い合える関係です。';

  @override
  String get gradeDescriptionGood => '相性が高いです。合う部分が多くあります。';

  @override
  String get gradeDescriptionAverage => '普通の相性です。努力すれば良い関係を築けます。';

  @override
  String get gradeDescriptionChallenge => '挑戦的な組み合わせです。理解し合う努力が必要です。';

  @override
  String get gradeDescriptionDifficult => '相克の関係です。しかし愛で乗り越えることができます。';

  @override
  String get advicePerfect => '相性が非常に高いです。お互いの強みを活かせば安定した関係を築けます。';

  @override
  String get adviceGood => '相性が良い方です。オープンなコミュニケーションが関係をより深めます。';

  @override
  String get adviceAverage => '普通の相性です。違いを認め合い、尊重することで良い関係を築けます。';

  @override
  String get adviceChallenge => '挑戦的な組み合わせかもしれません。お互いの違いを理解する努力が大切です。';

  @override
  String get adviceDifficult => '挑戦的な組み合わせかもしれません。深い理解と忍耐が関係を強くします。';

  @override
  String get bornYear => '年生まれ';

  @override
  String get findDestinyMatchDescription => '運命の相手を見つけましょう';

  @override
  String get chatListDescription => 'マッチングした相手とチャットしましょう';

  @override
  String get chineseZodiacSuffix => '年';

  @override
  String get genderMale => '男性';

  @override
  String get genderFemale => '女性';

  @override
  String get countryLabel => '国';

  @override
  String get selectCountry => '国を選択してください';

  @override
  String get countrySouthKorea => '韓国';

  @override
  String get countryUSA => 'アメリカ';

  @override
  String get countryChina => '中国';

  @override
  String get countryJapan => '日本';

  @override
  String get countryUK => 'イギリス';

  @override
  String get countryFrance => 'フランス';

  @override
  String get countryGermany => 'ドイツ';

  @override
  String get countryCanada => 'カナダ';

  @override
  String get countryAustralia => 'オーストラリア';

  @override
  String get countryTaiwan => '台湾';

  @override
  String get countryHongKong => '香港';

  @override
  String get countrySingapore => 'シンガポール';

  @override
  String get countryThailand => 'タイ';

  @override
  String get countryVietnam => 'ベトナム';

  @override
  String get countryOther => 'その他';

  @override
  String get elementFire => '火';

  @override
  String get elementEarth => '土';

  @override
  String get elementAir => '風';

  @override
  String get elementWater => '水';

  @override
  String get elementUnknown => '不明';

  @override
  String get relationSameElement => '同じ元素（高い相性）';

  @override
  String get relationCompatible => '相生の関係';

  @override
  String get relationConflicting => '相克の関係';

  @override
  String get relationNeutral => '中立の関係';

  @override
  String get relationCannotAnalyze => '分析不可';

  @override
  String zodiacDescSameElement(Object element) {
    return 'お二人とも$elementの元素で、性格や価値観がよく合います。深い絆を築き、本能的に理解し合えます。';
  }

  @override
  String zodiacDescCompatible(Object elementA, Object elementB) {
    return '$elementAと$elementBは互いを補い合う関係です。お互いの長所を引き出し、足りない部分を補えます。';
  }

  @override
  String zodiacDescConflicting(Object elementA, Object elementB) {
    return '$elementAと$elementBは衝突の可能性がある関係です。異なる性質から摩擦が生じることもありますが、努力でバランスを見つけられます。';
  }

  @override
  String zodiacDescNeutral(Object elementA, Object elementB) {
    return '$elementAと$elementBは穏やかな関係です。特別に良くも悪くもなく、お互いの努力次第で関係が発展します。';
  }

  @override
  String get zodiacDescNoInfo => '星座の情報が不足しており、正確な分析が困難です。';

  @override
  String get noInfo => '情報なし';

  @override
  String get chineseZodiacRelationSamhap => '高い調和';

  @override
  String get chineseZodiacRelationYukhap => '安定した調和';

  @override
  String get chineseZodiacRelationSangchung => '緊張の可能性';

  @override
  String get chineseZodiacRelationNormal => '中立的な調和';

  @override
  String chineseZodiacDescSamhap(Object zodiacA, Object zodiacB) {
    return '$zodiacAと$zodiacBは高い調和パターンを示します。お互いの流れが合い、シナジーがあります。';
  }

  @override
  String chineseZodiacDescYukhap(Object zodiacA, Object zodiacB) {
    return '$zodiacAと$zodiacBは安定した調和パターンを示します。自然と親しくなれます。';
  }

  @override
  String chineseZodiacDescSangchung(Object zodiacA, Object zodiacB) {
    return '$zodiacAと$zodiacBは相反する傾向がある可能性があります。理解と思いやりがあれば十分に調和できます。';
  }

  @override
  String chineseZodiacDescNormal(Object zodiacA, Object zodiacB) {
    return '$zodiacAと$zodiacBは中立的な調和パターンを示します。お互いの努力次第で良い関係を築けます。';
  }

  @override
  String get chineseZodiacDescNoInfo => '干支の情報が不足しており、正確な分析が困難です。';

  @override
  String get ageRelationPeers => '同世代（最適）';

  @override
  String get ageRelationModerate => '適度な差';

  @override
  String get ageRelationSomeDiff => 'やや差あり';

  @override
  String get ageRelationLargeDiff => '大きな差';

  @override
  String ageDescPeers(Object diff) {
    return '$diff歳差で同世代です。文化や価値観を共有しやすく、対等な関係を築けます。';
  }

  @override
  String ageDescModerate(Object diff) {
    return '$diff歳差は適度な年齢差です。異なる経験を共有でき、世代間ギャップも大きくありません。';
  }

  @override
  String ageDescSomeDiff(Object diff) {
    return '$diff歳差があります。世代差を感じることもありますが、異なる視点が関係に新鮮さをもたらします。';
  }

  @override
  String ageDescLargeDiff(Object diff) {
    return '$diff歳の大きな年齢差があります。世代間の価値観の違いがあるかもしれませんが、互いの尊重と理解で乗り越えられます。';
  }

  @override
  String get ageDescNoInfo => '年齢情報が不足しており、正確な分析が困難です。';

  @override
  String ageYearsOld(Object age) {
    return '$age歳';
  }

  @override
  String get sajuDescExcellent => '四柱の相性がとても良いです。流れが合い、安定した関係を築けます。';

  @override
  String get sajuDescGood => '四柱の相性が良い方です。お互いに努力すれば良い関係を維持できます。';

  @override
  String get sajuDescAverage => '四柱の相性は普通です。お互いの違いを認め、思いやることが大切です。';

  @override
  String get sajuDescChallenging =>
      '四柱で見ると挑戦的な組み合わせです。しかし四柱は参考に過ぎず、愛と努力で十分に乗り越えられます。';

  @override
  String get sajuDescNoInfo => '四柱の情報が不足しており、正確な分析が困難です。';

  @override
  String get pillarDayImportance => '日柱は自分の本質と配偶者運を表す最も重要な柱です。';

  @override
  String get pillarYearImportance => '年柱は先祖運と幼少期の環境を表します。';

  @override
  String get pillarMonthImportance => '月柱は成長環境と青年期の流れを表します。';

  @override
  String get pillarHourImportance => '時柱は後半生の流れを表します。';

  @override
  String pillarDescExcellent(Object importance, Object pillar) {
    return '$pillarがとても良く合います！天干と地支の両方が調和しています。$importance';
  }

  @override
  String pillarDescGood(Object importance, Object pillar) {
    return '$pillarはまずまず良い方です。$importance';
  }

  @override
  String pillarDescSomeConflict(Object importance, Object pillar) {
    return '$pillarにやや衝突があります。$importance';
  }

  @override
  String pillarDescConflict(Object importance, Object pillar) {
    return '$pillarに衝突があり注意が必要です。しかし努力で乗り越えられます。$importance';
  }

  @override
  String pillarDescNoInfo(Object importance, Object pillar) {
    return '$pillarの情報が不足しています。$importance';
  }

  @override
  String get stemRelationHap => '天干合 - 惹かれ合う関係';

  @override
  String get stemRelationChung => '天干冲 - 衝突の関係';

  @override
  String get stemRelationNormal => '一般的な関係';

  @override
  String get branchRelationHap => '地支合 - 調和のある関係';

  @override
  String get branchRelationChung => '地支冲 - 衝突の関係';

  @override
  String get branchRelationNormal => '一般的な関係';

  @override
  String get matchRequests => 'マッチングリクエスト';

  @override
  String get matchRequestsDescription => '届いたマッチングリクエストを確認しましょう';

  @override
  String get noMatchRequests => 'マッチングリクエストはありません';

  @override
  String matchRequestFrom(Object name) {
    return '$nameさんからマッチングリクエストが届きました';
  }

  @override
  String get viewProfile => 'プロフィールを見る';

  @override
  String get acceptMatch => '承諾';

  @override
  String get rejectMatch => '辞退';

  @override
  String get matchAccepted => 'マッチングリクエストを承諾しました';

  @override
  String get matchRejected => 'マッチングリクエストを辞退しました';

  @override
  String get matchActionFailed => '処理に失敗しました。もう一度お試しください';

  @override
  String get userProfile => 'プロフィール';

  @override
  String get basicInfo => '基本情報';

  @override
  String get requestedAt => 'リクエスト日時';

  @override
  String get noProfileData => 'プロフィール情報がありません';

  @override
  String get acceptedMatches => '承諾済みマッチング';

  @override
  String get acceptedMatchesDescription => 'リクエストを承諾した方々';

  @override
  String get noAcceptedMatches => '承諾済みのマッチングはありません';

  @override
  String matchAcceptedBy(Object name) {
    return '$nameさんがマッチングを承諾しました';
  }

  @override
  String get acceptedAt => '承諾日時';

  @override
  String get incomingRequests => '受信リクエスト';

  @override
  String get acceptedNotifications => '承諾通知';

  @override
  String get tabHome => 'ホーム';

  @override
  String get tabReadings => '占い';

  @override
  String get tabMatching => 'マッチング';

  @override
  String get tabChat => 'チャット';

  @override
  String get tabProfile => 'プロフィール';

  @override
  String get readingsHubTitle => '占いメニュー';

  @override
  String get readingsSectionTitle => '占いメニュー';

  @override
  String get dailyInsightsTitle => '毎日の運勢';

  @override
  String get relationshipInsightsTitle => '相性占い';

  @override
  String get connectSectionTitle => 'ご縁';

  @override
  String get homeGreetingTitle => 'こんにちは';

  @override
  String get homeGreetingSubtitle => '今日の運勢を確認しましょう。';

  @override
  String get startInsight => '占いを見る';

  @override
  String get noActiveChats => '進行中のチャットはありません';

  @override
  String get chatStartPrompt => '会話を始めましょう';

  @override
  String get chatInputHint => 'メッセージを入力...';

  @override
  String get handInsightTitle => '手相占い';

  @override
  String get handInsightSubtitle => '手のひらを撮影するとAIが手相を分析します。';

  @override
  String get handInsightCaptureTitle => '手の写真を撮影';

  @override
  String get handInsightCaptureHint => '手のひらがよく見えるよう明るくはっきりと撮影してください。';

  @override
  String get handInsightSideTitle => '手の向きを選択';

  @override
  String get handInsightAnalyze => '手相を分析する';

  @override
  String get handInsightResultTitle => '手相分析結果';

  @override
  String get handInsightEducationNote => '手の構造に基づいた教育的オーバーレイです。未来の予測は行いません。';

  @override
  String get handInsightSummaryTitle => 'まとめ';

  @override
  String get handInsightExploreTitle => '線を探る';

  @override
  String get handInsightDetailTitle => '線の詳細';

  @override
  String get lineCardAnatomyTitle => '解剖学';

  @override
  String get lineCardHistoryTitle => '歴史・文化';

  @override
  String get lineCardPracticeTitle => '振り返り';

  @override
  String get summaryCard1Title => '観察ポイント';

  @override
  String get summaryCard1Body => '手のひらの形、肌の質感、主なしわをまず観察しましょう。';

  @override
  String get summaryCard2Title => '線の違い';

  @override
  String get summaryCard2Body => '線の太さや途切れは自然な変異であり、動きや習慣の影響も大きいです。';

  @override
  String get summaryCard3Title => '文脈';

  @override
  String get summaryCard3Body => '解釈は地域や時代によって異なり、物語として受け取るのが良いでしょう。';

  @override
  String get summaryCard4Title => '自己振り返り';

  @override
  String get summaryCard4Body => 'オーバーレイを通じて習慣、ストレス、コミュニケーション方法を振り返りましょう。';

  @override
  String get summaryCard5Title => 'ケア';

  @override
  String get summaryCard5Body => '不快感や痛みがある場合は、まず対処し、必要に応じて専門家にご相談ください。';

  @override
  String get lineLifeTitle => '生命線';

  @override
  String get lineLifeSummary => '親指近くの大きな曲線で、文化的に生命力の象徴とされています。';

  @override
  String get lifeAnatomyBody => '親指の動きとグリップ動作から生じる自然な屈曲のしわです。';

  @override
  String get lifeHistoryBody => '多くの伝統で生命力の象徴とされましたが、現代では象徴的な物語として理解されています。';

  @override
  String get lifePracticeBody => '休息、運動、ルーティンを見直し、エネルギー管理を考えてみましょう。';

  @override
  String get lineHeadTitle => '知能線';

  @override
  String get lineHeadSummary => '手のひら中央を横切る線で、思考スタイルの象徴として紹介されます。';

  @override
  String get headAnatomyBody => '手のひらを握る動作で生じる屈曲のしわが長く続きます。';

  @override
  String get headHistoryBody => '古典文献で集中力と思考の象徴として使われていました。';

  @override
  String get headPracticeBody => '学習方法と集中力を高める環境を見直してみましょう。';

  @override
  String get lineHeartTitle => '感情線';

  @override
  String get lineHeartSummary => '指の下の上部の線で、感情表現の象徴として知られています。';

  @override
  String get heartAnatomyBody => '指の曲げと手のひらの緊張によって形成されるしわです。';

  @override
  String get heartHistoryBody => '共感と人間関係を象徴する線として説明されてきました。';

  @override
  String get heartPracticeBody => '最近の人間関係での感情表現と境界について振り返りましょう。';

  @override
  String get lineFateTitle => '運命線';

  @override
  String get lineFateSummary => '手のひらの下から上に向かう線で、方向性の象徴として使われます。';

  @override
  String get fateAnatomyBody => 'すべての人にはっきりと現れるわけではない縦のしわです。';

  @override
  String get fateHistoryBody => '仕事・目的と結びつけて解釈する伝統がありますが、強調しない文化もあります。';

  @override
  String get fatePracticeBody => '長期プロジェクトの流れと目標設定を見直してみましょう。';

  @override
  String get lineSunTitle => '太陽線';

  @override
  String get lineSunSummary => '薬指の下の縦線で、創造性・表現の象徴として紹介されます。';

  @override
  String get sunAnatomyBody => '指の動きによって生じる細いしわがこの領域に現れます。';

  @override
  String get sunHistoryBody => '達成や認知を象徴する線として描写されてきました。';

  @override
  String get sunPracticeBody => '自分を表現する方法と自信を高める行動を考えてみましょう。';

  @override
  String get lineHealthTitle => '健康線';

  @override
  String get lineHealthSummary => '小指側の斜めの線で、解釈には慎重さが必要です。';

  @override
  String get healthAnatomyBody => '手のひらの圧力と筋肉の緊張によって生じることがあるしわです。';

  @override
  String get healthHistoryBody => 'ウェルビーイングと結びつける伝統がありますが、医学的な意味はありません。';

  @override
  String get healthPracticeBody => '睡眠、水分、ストレス管理の習慣を見直してみましょう。';

  @override
  String get lineMarriageTitle => '結婚線';

  @override
  String get lineMarriageSummary => '小指の下の外側にある短い線です。';

  @override
  String get marriageAnatomyBody => '手のひら側面の皮膚のたたみから生じる小さなしわです。';

  @override
  String get marriageHistoryBody => 'パートナーシップの象徴として扱われましたが、現代では比喩として見られています。';

  @override
  String get marriagePracticeBody => 'コミュニケーションと約束について自分の基準を整理してみましょう。';

  @override
  String get lineTravelTitle => '旅行線';

  @override
  String get lineTravelSummary => '手のひらの下の外側に短く現れる線です。';

  @override
  String get travelAnatomyBody => '手首の回転と手のひらの伸展で生じるしわです。';

  @override
  String get travelHistoryBody => '移動と変化の象徴として解釈されてきました。';

  @override
  String get travelPracticeBody => '新しい環境がもたらす刺激と回復のポイントを考えてみましょう。';

  @override
  String get lineIntuitionTitle => '直感線';

  @override
  String get lineIntuitionSummary => '手の外側の曲線周辺の線で、感受性の象徴として紹介されます。';

  @override
  String get intuitionAnatomyBody => '手の姿勢の習慣によって生じる微細なしわの可能性があります。';

  @override
  String get intuitionHistoryBody => '直感についての文化的なメタファーとして使われることもあります。';

  @override
  String get intuitionPracticeBody => '直感を記録し、事実とのバランスを確認してみましょう。';

  @override
  String get handInsightTapHint => '線をタップするかチップを押して詳細を確認してください。';

  @override
  String get insightHeroTitle => 'あなたの運勢を見る';

  @override
  String get insightHeroDescription => 'プロフィール情報と手相画像からAIがあなたの運勢をお伝えします。';

  @override
  String handInsightAnalysisError(Object error) {
    return '手相分析エラー: $error';
  }

  @override
  String get overviewTitle => '総合まとめ';

  @override
  String get scoreExcellent => '非常に良い';

  @override
  String get scoreVeryGood => '良い';

  @override
  String get scoreGood => 'まずまず';

  @override
  String get scoreFair => '普通';

  @override
  String get scoreNeedsAttention => '注意が必要';

  @override
  String get viewOtherRecommendations => '他のおすすめを見る';

  @override
  String get tabExplore => '占い';

  @override
  String get tabMyReports => 'レポート';

  @override
  String get exploreTitle => '占いメニュー';

  @override
  String get exploreAiAnalysis => 'AI占い';

  @override
  String get exploreDailyInsights => '毎日の運勢';

  @override
  String get myReportsTitle => '記録';

  @override
  String get myReportsEmpty => '保存された結果はまだありません';

  @override
  String get myReportsEmptyHint => '占いをすると結果がここに自動保存されます';

  @override
  String get myReportsViewAll => 'すべて見る';

  @override
  String get myReportsRecent => '最近の結果';

  @override
  String get myReportsDelete => '削除';

  @override
  String get myReportsDeleteConfirm => 'この結果を削除しますか？';

  @override
  String get myReportsDeleteDone => '結果が削除されました';

  @override
  String get myReportsClearAll => 'すべて削除';

  @override
  String get myReportsClearConfirm => 'すべての結果を削除しますか？';

  @override
  String get myReportsSettings => '設定';

  @override
  String get reportTypePalm => '手相';

  @override
  String get reportTypeCouple => '相性';

  @override
  String get reportTypeSaju => '四柱推命';

  @override
  String get reportTypeToday => '今日の運勢';

  @override
  String get reportTypeMonthly => '今月の運勢';

  @override
  String get reportTypeBiorhythm => 'バイオリズム';

  @override
  String get featureNew => 'NEW';

  @override
  String get exploreStartAnalysis => '占いを見る';

  @override
  String get onboardingTitle1 => 'AIが読み解くあなたの運勢';

  @override
  String get onboardingDesc1 => '四柱推命、手相、バイオリズムまで\nAIがあなたの運命を読み解きます';

  @override
  String get onboardingTitle2 => '毎日のパーソナル運勢';

  @override
  String get onboardingDesc2 => 'プロフィールを設定すると\n毎日あなただけの運勢が届きます';

  @override
  String get onboardingTitle3 => '今すぐ始めましょう';

  @override
  String get onboardingDesc3 => '無料で運勢をチェックして\n結果を保存しましょう';

  @override
  String get onboardingSetupProfile => 'プロフィールを設定';

  @override
  String get onboardingSkip => 'あとで';

  @override
  String get onboardingNext => '次へ';

  @override
  String get tarotReading => 'タロットカード';

  @override
  String get tarotDescription => 'AIが引いたタロットカードで、今あなたに必要なメッセージをお届けします';

  @override
  String get tarotInstruction => 'スプレッドを選んで、質問を思い浮かべてください';

  @override
  String get selectSpread => 'スプレッドを選択';

  @override
  String get threeCardSpread => 'スリーカード（過去・現在・未来）';

  @override
  String get fiveCardSpread => 'ファイブカード（深層分析）';

  @override
  String get celticCrossSpread => 'ケルト十字（10枚総合リーディング）';

  @override
  String get tarotQuestion => '質問（任意）';

  @override
  String get tarotQuestionHint => '質問を入力してください（任意）';

  @override
  String get startTarotReading => 'カードを引く';

  @override
  String get generatingTarot => 'タロットカードを解釈しています...';

  @override
  String get tarotAdRequired => 'タロットリーディングには\n短い動画の視聴が必要です';

  @override
  String get tarotDisclaimer =>
      'AIタロットは楽しみと自己省察のためのものであり、\n専門的な相談に代わるものではありません';

  @override
  String shareTarotTitle(String name, String date) {
    return '$nameさんのタロットリーディング（$date）';
  }

  @override
  String get tabTarot => 'タロット';

  @override
  String get tabMy => 'マイ';

  @override
  String get quickAccess => 'クイックアクセス';

  @override
  String get reportTypeFace => '人相';

  @override
  String get faceReadingTitle => '人相占い';

  @override
  String get faceReadingDesc => 'AIが顔写真から運勢を分析します';

  @override
  String get analyzingFaceReading => '人相を分析中...';

  @override
  String get faceAdRequired => '広告を視聴すると人相占いをご利用いただけます。\nもう一度お試しください。';

  @override
  String shareFaceReadingTitle(String name, String date) {
    return '$nameさんの人相占い ($date)';
  }

  @override
  String get analyzeFaceReading => '人相を占う';

  @override
  String get lockedContent => 'このコンテンツはロックされています';

  @override
  String get unlockFullReport => 'フルレポートを見る';

  @override
  String get watchAdForSummary => '広告を見て要約を見る';

  @override
  String get curiosityHook => 'もっと詳しい分析が気になりますか？';

  @override
  String get settingsTitle => '設定';

  @override
  String get clearAllData => 'すべてのデータを消去';

  @override
  String get clearAllDataConfirm => '保存されたデータをすべて削除しますか？元に戻せません。';

  @override
  String get dataCleared => 'すべてのデータが消去されました';

  @override
  String get creditBalance => 'クレジット残高';

  @override
  String creditCount(int count) {
    return '$count';
  }

  @override
  String get creditNeeded => 'クレジットが必要です';

  @override
  String get creditNeededDesc => '分析1回にクレジット1つが必要です';

  @override
  String get creditPack5 => 'クレジット5つ';

  @override
  String get creditPack15 => 'クレジット15つ';

  @override
  String get creditPack30 => 'クレジット30つ';

  @override
  String get creditWatchAd => '広告を見て無料クレジットを獲得';

  @override
  String creditUsed(int remaining) {
    return 'クレジット1つ使用（残り：$remaining）';
  }

  @override
  String get signInTitle => 'Fortellaへようこそ';

  @override
  String get signInSubtitle => 'ログインするとデバイス間でクレジットが同期されます';

  @override
  String get signInWithApple => 'Appleでサインイン';

  @override
  String get signInWithGoogle => 'Googleでサインイン';

  @override
  String get continueWithoutAccount => 'アカウントなしで続ける';

  @override
  String get accountSettings => 'アカウント';

  @override
  String get signOut => 'ログアウト';

  @override
  String get signOutConfirm => 'ログアウトしますか？匿名アカウントに切り替わります。';

  @override
  String get deleteAccount => 'アカウント削除';

  @override
  String get deleteAccountConfirm =>
      'アカウントを削除しますか？すべてのクラウドデータが即座に削除され、元に戻すことはできません。';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get privacyPolicyContent =>
      'プライバシーポリシー\n\n1. 収集項目\nソーシャルログイン識別子（ID）\n\n2. 収集目的\nユーザー識別とクレジット管理\n\n3. 保有期間\nアカウント削除時に即座に破棄\n\n4. 第三者提供\nなし\n\n5. お問い合わせ\ncontact@fortella.app';

  @override
  String get accountLinked => 'アカウントが連携されました';

  @override
  String get linkAccount => 'アカウント連携';

  @override
  String get streakTitle => '連続ログイン';

  @override
  String streakDays(int count) {
    return '$count日連続';
  }

  @override
  String get streakReward => '3日連続ログインでクレジット1つプレゼント';

  @override
  String get streakCongrats => '報酬獲得！';

  @override
  String get streakRewardReceived => 'ログインボーナスでクレジット1つを獲得しました！';

  @override
  String get dailyCheckIn => '今日もログイン完了！';

  @override
  String get greetingMorning => 'おはようございます';

  @override
  String get greetingAfternoon => 'こんにちは';

  @override
  String get greetingEvening => 'こんばんは';

  @override
  String get dailyMotivation1 => '今日も良い運気が一緒にありますように';

  @override
  String get dailyMotivation2 => '新しい可能性が開く一日です';

  @override
  String get dailyMotivation3 => '今日は直感を信じてみてください';

  @override
  String get dailyMotivation4 => '小さな変化が大きな幸運を呼びます';

  @override
  String get dailyMotivation5 => '今日は特別な出会いがあるかも';

  @override
  String get dailyMotivation6 => '心の声に耳を傾けてみてください';

  @override
  String get dailyMotivation7 => 'ポジティブなエネルギーで満たされた一日を';

  @override
  String get emptyStateFirstFortune => '初めての占いを見に行く';

  @override
  String get sharePromptTitle => '友達に結果をシェアしよう';

  @override
  String get shareAsImage => '画像でシェア';

  @override
  String get shareAsText => 'テキストでシェア';

  @override
  String get onboardingAhaTitle => 'あなたの星座占い';

  @override
  String get onboardingAhaDesc => '生年月日を選ぶとミニ占いがすぐ見られます';

  @override
  String get onboardingAhaMore => 'プロフィールを完成させるとより詳しい分析が受けられます ✨';

  @override
  String get zodiacAries => 'おひつじ座';

  @override
  String get zodiacTaurus => 'おうし座';

  @override
  String get zodiacGemini => 'ふたご座';

  @override
  String get zodiacCancer => 'かに座';

  @override
  String get zodiacLeo => 'しし座';

  @override
  String get zodiacVirgo => 'おとめ座';

  @override
  String get zodiacLibra => 'てんびん座';

  @override
  String get zodiacScorpio => 'さそり座';

  @override
  String get zodiacSagittarius => 'いて座';

  @override
  String get zodiacCapricorn => 'やぎ座';

  @override
  String get zodiacAquarius => 'みずがめ座';

  @override
  String get zodiacPisces => 'うお座';

  @override
  String get zodiacFortuneAries => '情熱とチャレンジ精神に溢れるあなた！新しい始まりに強いエネルギーを持っています。';

  @override
  String get zodiacFortuneTaurus => '安定と豊かさを追求するあなた！着実な努力が大きな実りをもたらします。';

  @override
  String get zodiacFortuneGemini => '機知とコミュニケーション力が光るあなた！多様な縁が幸運を運んできます。';

  @override
  String get zodiacFortuneCancer => '温かい心と直感が強いあなた！身近な人があなたの幸運の鍵です。';

  @override
  String get zodiacFortuneLeo => 'カリスマと自信に満ちたあなた！リーダーシップを発揮するチャンスが訪れます。';

  @override
  String get zodiacFortuneVirgo => '繊細で分析的なあなた！完璧を目指す努力が特別な機会につながります。';

  @override
  String get zodiacFortuneLibra => '調和と美を愛するあなた！バランスの取れた選択が幸運を呼びます。';

  @override
  String get zodiacFortuneScorpio => '深い洞察力と集中力の持ち主！直感を信じれば大きな転換点が訪れます。';

  @override
  String get zodiacFortuneSagittarius => '自由と冒険を愛するあなた！新しい経験が人生を豊かにしてくれます。';

  @override
  String get zodiacFortuneCapricorn => '責任感と忍耐のアイコン！黙々とした努力がすぐに大きな報酬として返ってきます。';

  @override
  String get zodiacFortuneAquarius => '独創的で進歩的なあなた！ユニークな視点が特別な機会を生み出します。';

  @override
  String get zodiacFortunePisces => '感性と想像力が豊かなあなた！芸術的センスが幸運の扉を開きます。';

  @override
  String get czRat => '子（ねずみ）';

  @override
  String get czOx => '丑（うし）';

  @override
  String get czTiger => '寅（とら）';

  @override
  String get czRabbit => '卯（うさぎ）';

  @override
  String get czDragon => '辰（たつ）';

  @override
  String get czSnake => '巳（へび）';

  @override
  String get czHorse => '午（うま）';

  @override
  String get czGoat => '未（ひつじ）';

  @override
  String get czMonkey => '申（さる）';

  @override
  String get czRooster => '酉（とり）';

  @override
  String get czDog => '戌（いぬ）';

  @override
  String get czPig => '亥（いのしし）';

  @override
  String get diaryTitle => '占い日記';

  @override
  String get diaryHint => 'この鑑定を見て感じたことやメモを残しましょう...';

  @override
  String get diarySave => '保存';

  @override
  String get diarySaved => '日記が保存されました';

  @override
  String get diaryEmpty => 'タップして今日の感想を記録しましょう';

  @override
  String get palmEduTitle => '手相ガイド';

  @override
  String get palmEduBannerTitle => '手相の線を学ぶ';

  @override
  String get palmEduBannerDesc => '各手相線の意味と読み方を学びましょう';

  @override
  String get palmEduIntroTitle => '手相学の基本';

  @override
  String get palmEduIntroDesc =>
      '手相学は数千年の歴史を持つ自己理解のツールです。手のひらの線や形を通して、性格、才能、人生の流れを読み取ることができます。';

  @override
  String get palmEduMajorLines => '主要4大線';

  @override
  String get palmEduLifeLine => '生命線';

  @override
  String get palmEduLifeLineDesc => '親指と人差し指の間から手首方向に伸びる線です。生命力、健康、活力を表します。';

  @override
  String get palmEduLifeLineTips =>
      '生命線の長さは寿命と直接関係ありません。線の深さと鮮明さがより重要で、深く鮮明なほど強い生命力を意味します。';

  @override
  String get palmEduHeadLine => '頭脳線';

  @override
  String get palmEduHeadLineDesc =>
      '親指と人差し指の間から手のひらを横切る線です。思考方法、知的能力、学習スタイルを示します。';

  @override
  String get palmEduHeadLineTips =>
      '直線型は論理的・分析的思考を、曲線型は創造的・直感的思考を意味します。長いほど深い思索を楽しむタイプです。';

  @override
  String get palmEduHeartLine => '感情線';

  @override
  String get palmEduHeartLineDesc =>
      '小指の下から人差し指方向に伸びる線です。感情表現、恋愛、対人関係のスタイルを表します。';

  @override
  String get palmEduHeartLineTips =>
      '人差し指まで長く伸びると理想的な恋愛を追求し、中指で終わると実用的な恋愛観を持ちます。曲線が深いほど感情が豊かです。';

  @override
  String get palmEduFateLine => '運命線';

  @override
  String get palmEduFateLineDesc => '手首から中指方向に垂直に上がる線です。職業、人生の方向、社会的成功を示します。';

  @override
  String get palmEduFateLineTips =>
      '運命線がなくても心配不要です。自由な生き方をする人によくあります。複数に分かれると多才さを意味します。';

  @override
  String get palmEduMinorLines => '補助線';

  @override
  String get palmEduSunLine => '太陽線（成功線）';

  @override
  String get palmEduSunLineDesc => '薬指の下に向かう垂直線で、名誉、成功、芸術的才能に関連します。';

  @override
  String get palmEduSunLineTips =>
      '太陽線が鮮明だと公の認知を受ける可能性が高いです。遅く現れることもあるので、継続的な努力が大切です。';

  @override
  String get palmEduHealthLine => '健康線';

  @override
  String get palmEduHealthLineDesc => '小指の下から手首方向に伸びる線で、全体的な健康状態を表します。';

  @override
  String get palmEduHealthLineTips =>
      '健康線がないのはむしろ良い兆候です。線が目立つ場合は健康により気を配る必要があるかもしれません。';

  @override
  String get palmEduMarriageLine => '結婚線';

  @override
  String get palmEduMarriageLineDesc => '小指の下、感情線の上にある短い水平線で、重要な縁と結婚時期を表します。';

  @override
  String get palmEduMarriageLineTips =>
      '線の数は結婚回数ではなく、深い縁の数を意味します。最も長く鮮明な線が最も重要な縁です。';

  @override
  String get palmEduHandShape => '手の形分析';

  @override
  String get palmEduHandShapeTitle => '手のひらと指の形';

  @override
  String get palmEduHandShapeDesc => '手のひらの大きさ、指の長さの比率、関節の形も性格や才能を把握する重要な要素です。';

  @override
  String get palmEduHandShapeTips =>
      '広い手のひらに短い指は実用的な性格、狭い手のひらに長い指は分析的・学問的な傾向を表します。関節が太いと体系的思考を好みます。';

  @override
  String get palmEduTipTitle => 'より正確な分析のために';

  @override
  String get palmEduTipDesc =>
      '両手を一緒に分析するとより正確です。左手は生まれ持った傾向を、右手は現在の努力の結果を表します。明るい照明で手のひらを軽く開いて撮影してください。';

  @override
  String get seasonNewYear => '新年の運勢';

  @override
  String get seasonNewYearDesc => '新年を迎え、今年の運勢を確認しましょう';

  @override
  String get seasonSpring => '春の新出発';

  @override
  String get seasonSpringDesc => '新しい始まりにふさわしい今日の運勢を確認しましょう';

  @override
  String get seasonSummer => '夏の手相分析';

  @override
  String get seasonSummerDesc => '活気ある夏、手相であなたのエネルギーを読みましょう';

  @override
  String get seasonAutumn => '秋の人相分析';

  @override
  String get seasonAutumnDesc => '実りの季節、顔に刻まれたあなたの物語を読みましょう';

  @override
  String get seasonYearEnd => '来年の運勢プレビュー';

  @override
  String get seasonYearEndDesc => '一年の締めくくりに、来年の運勢を先取りしましょう';

  @override
  String get seasonTagSpring => '春のおすすめ';

  @override
  String get seasonTagSummer => '夏のおすすめ';

  @override
  String get seasonTagAutumn => '秋のおすすめ';

  @override
  String get seasonTagWinter => '冬のおすすめ';

  @override
  String get seasonTagEvent => '季節イベント';

  @override
  String get referralTitle => '友達を招待';

  @override
  String get referralDesc => '友達を招待すると、お互いにクレジット2個もらえます！';

  @override
  String get referralMyCode => 'マイコード';

  @override
  String get referralEnterCode => '友達の紹介コードをお持ちですか？';

  @override
  String get referralApply => '適用';

  @override
  String referralShareText(String code) {
    return 'Fortellaで無料AI占いを体験しよう！紹介コード：$code\nhttps://fortella.app';
  }

  @override
  String referralCount(int count) {
    return '$count人の友達が招待を受けました';
  }

  @override
  String referralSuccess(int credits) {
    return '紹介コードが適用されました！クレジット$credits個を獲得';
  }

  @override
  String get referralInvalidCode => '無効な紹介コードです';

  @override
  String get referralOwnCode => '自分の紹介コードは使用できません';

  @override
  String get referralAlreadyUsed => 'すでに紹介コードを使用済みです';

  @override
  String get referralAlreadyApplied => '紹介コード適用済み';

  @override
  String get referralError => '紹介コードの処理中にエラーが発生しました';
}
