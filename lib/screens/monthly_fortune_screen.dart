import 'package:flutter/material.dart';
import '../services/user_profile_service.dart';
import '../services/chatgpt_service.dart';
import '../services/ad_service.dart';
import '../config/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../utils/date_formatter.dart';
import '../services/language_service.dart';
import 'package:provider/provider.dart';

class MonthlyFortuneScreen extends StatefulWidget {
  const MonthlyFortuneScreen({super.key});

  @override
  State<MonthlyFortuneScreen> createState() => _MonthlyFortuneScreenState();
}

class _MonthlyFortuneScreenState extends State<MonthlyFortuneScreen> {
  final _profileService = UserProfileService();
  final _adService = AdService();
  String? _fortuneResult;
  bool _isLoading = false;
  DateTime _selectedMonth = DateTime.now();

  Future<void> _showAdAndGenerate() async {
    final profile = _profileService.currentProfile;
    if (profile?.hasCompleteProfile != true || !profile!.hasPalmImages) {
      return;
    }

    // 광고 초기화 및 로드
    await AdService.initialize();
    final adLoaded = await _adService.loadInterstitialAd();

    // 광고 시청 상태 초기화
    _adService.resetAdWatchedStatus();

    // 광고가 성공적으로 로드되었으면 표시
    if (adLoaded && _adService.isInterstitialAdReady) {
      await _adService.showInterstitialAd(
        onAdWatched: () async {
          // 광고를 실제로 시청한 경우에만 자동으로 운세 생성
          _generateMonthlyFortune();
        },
        onAdClosed: () {
          // 광고가 닫혔지만 시청하지 않은 경우 경고 표시
          if (!_adService.wasAdWatched && mounted) {
            _showAdRequiredDialog();
          }
        },
      );
    } else {
      // 광고가 준비되지 않은 경우 경고 표시 후 화면 닫기
      if (mounted) {
        _showAdRequiredDialog();
      }
    }
  }

  void _showAdRequiredDialog() {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.accent, size: 28),
            const SizedBox(width: 10),
            Text(
              localizations.adRequired,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Text(
          localizations.monthlyFortuneAdRequired,
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop(); // 화면 닫기
            },
            child: Text(
              localizations.ok,
              style: const TextStyle(color: AppColors.accent),
            ),
          ),
        ],
      ),
    );

    // 광고 미시청 시 로딩 상태 해제
    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _generateMonthlyFortune() async {
    final profile = _profileService.currentProfile;
    if (profile?.hasCompleteProfile != true || !profile!.hasPalmImages) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final fortune = await ChatGPTService.generateMonthlyFortune(profile, _selectedMonth, languageService.currentLocale.languageCode);
      setState(() {
        _fortuneResult = fortune;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.fortuneGenerationError(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile;

    if (profile?.hasCompleteProfile != true) {
      return _buildProfileRequiredScreen(localizations.profileRequired, localizations.profileRequiredMessage(localizations.monthlyFortune));
    }

    if (!profile!.hasPalmImages) {
      return _buildProfileRequiredScreen(localizations.palmImageRequired, localizations.palmImageRequiredMessage(localizations.monthlyFortune));
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          localizations.monthlyFortune,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _showAdAndGenerate,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.surface,
              AppColors.surfaceLight,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildMonthSelector(),
                const SizedBox(height: 20),
                _buildProfileSummaryCard(profile),
                const SizedBox(height: 20),
                if (_isLoading)
                  _buildLoadingWidget()
                else if (_fortuneResult != null)
                  _buildFortuneResultCard()
                else
                  _buildGenerateButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileRequiredScreen(String title, String message) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          localizations.monthlyFortune,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.surface,
              AppColors.surfaceLight,
            ],
          ),
        ),
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.calendar_month,
                  size: 80,
                  color: AppColors.accent,
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    localizations.goToProfileSettings,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMonthSelector() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Text(
            localizations.monthSelection,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: _selectMonth,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
              ),
              child: Consumer<LanguageService>(
                builder: (context, languageService, child) {
                  return Text(
                    DateFormatter.formatYearMonth(_selectedMonth, languageService.currentLocale.languageCode),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildQuickMonthButton(localizations.lastMonth, DateTime(_selectedMonth.year, _selectedMonth.month - 1)),
              _buildQuickMonthButton(localizations.thisMonth, DateTime.now()),
              _buildQuickMonthButton(localizations.nextMonth, DateTime(_selectedMonth.year, _selectedMonth.month + 1)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickMonthButton(String label, DateTime month) {
    final isSelected = _selectedMonth.year == month.year && _selectedMonth.month == month.month;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedMonth = month;
          _fortuneResult = null;
        });
        _showAdAndGenerate();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.accent : Colors.white.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Future<void> _selectMonth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedMonth,
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime(DateTime.now().year + 1, 12),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.accent,
              onPrimary: Colors.white,
              surface: AppColors.surface,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedMonth = DateTime(picked.year, picked.month);
        _fortuneResult = null;
      });
      _showAdAndGenerate();
    }
  }

  Widget _buildProfileSummaryCard(UserProfile profile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.person,
                color: AppColors.accent,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                AppLocalizations.of(context)!.profileInfoTitle(profile.name ?? ''),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(AppLocalizations.of(context)!.ageLabel, AppLocalizations.of(context)!.ageYears(profile.age ?? 0)),
              ),
              Expanded(
                child: _buildInfoItem(AppLocalizations.of(context)!.genderLabel, profile.gender ?? ''),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(AppLocalizations.of(context)!.zodiacSignLabel, profile.zodiacSign ?? ''),
              ),
              Expanded(
                child: _buildInfoItem(AppLocalizations.of(context)!.chineseZodiacLabel, profile.chineseZodiac ?? ''),
              ),
            ],
          ),
          if (profile.fourPillars.isNotEmpty) ...[
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.stars,
                    color: AppColors.accent,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${AppLocalizations.of(context)!.fourPillars}: ${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingWidget() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
          ),
          const SizedBox(height: 20),
          Text(
            localizations.generatingMonthlyFortune,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFortuneResultCard() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                color: AppColors.accent,
                size: 24,
              ),
              const SizedBox(width: 10),
              Consumer<LanguageService>(
                builder: (context, languageService, child) {
                  return Text(
                    '${DateFormatter.formatYearMonth(_selectedMonth, languageService.currentLocale.languageCode)} ${localizations.fortuneResult}',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(
                  Icons.share,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                onPressed: _shareFortune,
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _fortuneResult!,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            localizations.fortuneDisclaimer,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 11,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenerateButton() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.calendar_month,
            size: 60,
            color: AppColors.accent,
          ),
          const SizedBox(height: 20),
          Consumer<LanguageService>(
            builder: (context, languageService, child) {
              return Text(
                '${DateFormatter.formatYearMonth(_selectedMonth, languageService.currentLocale.languageCode)} ${localizations.viewFortune}',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Text(
            localizations.monthlyFortuneAnalysisDescription,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _showAdAndGenerate,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                localizations.generateMonthlyFortune,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _shareFortune() {
    if (_fortuneResult != null) {
      final profile = _profileService.currentProfile!;
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final formattedMonth = DateFormatter.formatYearMonth(_selectedMonth, languageService.currentLocale.languageCode);

      final localizations = AppLocalizations.of(context)!;
      final shareText = '''
${localizations.shareMonthlyFortuneTitle(profile.name ?? '', formattedMonth)}

$_fortuneResult

${localizations.shareAppFooter}
      ''';

      // Share 기능 구현 (share_plus 패키지 사용)
      // Share.share(shareText);
    }
  }
}