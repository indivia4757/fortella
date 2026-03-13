import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../utils/page_transitions.dart';
import 'profile_screen.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const String _onboardingKey = 'onboarding_complete';

  static Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  static Future<void> markComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  DateTime? _selectedBirthDate;
  bool _showMiniResult = false;

  void _goToMain() {
    OnboardingScreen.markComplete();
    Navigator.of(context).pushReplacement(
      FadeRoute(page: const MainShell()),
    );
  }

  void _goToProfile() {
    OnboardingScreen.markComplete();
    Navigator.of(context).pushReplacement(
      FadeRoute(page: const MainShell()),
    );
    Navigator.of(context).push(
      SlideUpRoute(page: const ProfileScreen()),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  static String _getZodiacKey(DateTime date) {
    final m = date.month;
    final d = date.day;
    if ((m == 3 && d >= 21) || (m == 4 && d <= 19)) return 'aries';
    if ((m == 4 && d >= 20) || (m == 5 && d <= 20)) return 'taurus';
    if ((m == 5 && d >= 21) || (m == 6 && d <= 20)) return 'gemini';
    if ((m == 6 && d >= 21) || (m == 7 && d <= 22)) return 'cancer';
    if ((m == 7 && d >= 23) || (m == 8 && d <= 22)) return 'leo';
    if ((m == 8 && d >= 23) || (m == 9 && d <= 22)) return 'virgo';
    if ((m == 9 && d >= 23) || (m == 10 && d <= 22)) return 'libra';
    if ((m == 10 && d >= 23) || (m == 11 && d <= 21)) return 'scorpio';
    if ((m == 11 && d >= 22) || (m == 12 && d <= 21)) return 'sagittarius';
    if ((m == 12 && d >= 22) || (m == 1 && d <= 19)) return 'capricorn';
    if ((m == 1 && d >= 20) || (m == 2 && d <= 18)) return 'aquarius';
    return 'pisces';
  }

  static String _getZodiacEmoji(String key) {
    const emojis = {
      'aries': '♈', 'taurus': '♉', 'gemini': '♊', 'cancer': '♋',
      'leo': '♌', 'virgo': '♍', 'libra': '♎', 'scorpio': '♏',
      'sagittarius': '♐', 'capricorn': '♑', 'aquarius': '♒', 'pisces': '♓',
    };
    return emojis[key] ?? '⭐';
  }

  static String _getChineseZodiacEmoji(int year) {
    const emojis = ['🐒', '🐓', '🐕', '🐖', '🐀', '🐂', '🐅', '🐇', '🐉', '🐍', '🐎', '🐑'];
    return emojis[year % 12];
  }

  String _getZodiacName(AppLocalizations l10n, String key) {
    switch (key) {
      case 'aries': return l10n.zodiacAries;
      case 'taurus': return l10n.zodiacTaurus;
      case 'gemini': return l10n.zodiacGemini;
      case 'cancer': return l10n.zodiacCancer;
      case 'leo': return l10n.zodiacLeo;
      case 'virgo': return l10n.zodiacVirgo;
      case 'libra': return l10n.zodiacLibra;
      case 'scorpio': return l10n.zodiacScorpio;
      case 'sagittarius': return l10n.zodiacSagittarius;
      case 'capricorn': return l10n.zodiacCapricorn;
      case 'aquarius': return l10n.zodiacAquarius;
      case 'pisces': return l10n.zodiacPisces;
      default: return '';
    }
  }

  String _getZodiacFortune(AppLocalizations l10n, String key) {
    switch (key) {
      case 'aries': return l10n.zodiacFortuneAries;
      case 'taurus': return l10n.zodiacFortuneTaurus;
      case 'gemini': return l10n.zodiacFortuneGemini;
      case 'cancer': return l10n.zodiacFortuneCancer;
      case 'leo': return l10n.zodiacFortuneLeo;
      case 'virgo': return l10n.zodiacFortuneVirgo;
      case 'libra': return l10n.zodiacFortuneLibra;
      case 'scorpio': return l10n.zodiacFortuneScorpio;
      case 'sagittarius': return l10n.zodiacFortuneSagittarius;
      case 'capricorn': return l10n.zodiacFortuneCapricorn;
      case 'aquarius': return l10n.zodiacFortuneAquarius;
      case 'pisces': return l10n.zodiacFortunePisces;
      default: return '';
    }
  }

  String _getChineseZodiacName(AppLocalizations l10n, int year) {
    final index = year % 12;
    switch (index) {
      case 0: return l10n.czMonkey;
      case 1: return l10n.czRooster;
      case 2: return l10n.czDog;
      case 3: return l10n.czPig;
      case 4: return l10n.czRat;
      case 5: return l10n.czOx;
      case 6: return l10n.czTiger;
      case 7: return l10n.czRabbit;
      case 8: return l10n.czDragon;
      case 9: return l10n.czSnake;
      case 10: return l10n.czHorse;
      case 11: return l10n.czGoat;
      default: return '';
    }
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1930),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.accent,
              surface: AppColors.surface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      HapticFeedback.lightImpact();
      setState(() {
        _selectedBirthDate = picked;
        _showMiniResult = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const totalPages = 4;

    final pages = [
      _OnboardingPage(
        icon: Icons.auto_awesome,
        title: l10n.onboardingTitle1,
        description: l10n.onboardingDesc1,
      ),
      _OnboardingPage(
        icon: Icons.person_outline,
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
      ),
      _OnboardingPage(
        icon: Icons.article_outlined,
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton(
                    onPressed: _goToMain,
                    child: Text(
                      l10n.onboardingSkip,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ),
              ),
              // Pages
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: totalPages,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemBuilder: (context, index) {
                    if (index < 3) return pages[index];
                    return _buildAhaMomentPage(l10n);
                  },
                ),
              ),
              // Indicators
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    totalPages,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? AppColors.accent
                            : AppColors.textTertiary.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
              // Bottom buttons
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: _currentPage == totalPages - 1
                    ? Column(
                        children: [
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: _goToProfile,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.accent,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppRadius.lgAll,
                                ),
                              ),
                              child: Text(
                                l10n.onboardingSetupProfile,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextButton(
                            onPressed: _goToMain,
                            child: Text(
                              l10n.onboardingSkip,
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      )
                    : SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: AppRadius.lgAll,
                            ),
                          ),
                          child: Text(
                            l10n.onboardingNext,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAhaMomentPage(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.onboardingAhaTitle,
            style: AppTypography.headingLarge.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingAhaDesc,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          // 생년월일 선택 버튼
          InkWell(
            onTap: _pickBirthDate,
            borderRadius: AppRadius.lgAll,
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: AppRadius.lgAll,
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.calendar_today, color: AppColors.accent, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    _selectedBirthDate != null
                        ? '${_selectedBirthDate!.year}.${_selectedBirthDate!.month.toString().padLeft(2, '0')}.${_selectedBirthDate!.day.toString().padLeft(2, '0')}'
                        : l10n.birthDateHint,
                    style: AppTypography.bodyMedium.copyWith(
                      color: _selectedBirthDate != null
                          ? AppColors.textPrimary
                          : AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // 미니 운세 결과
          if (_showMiniResult && _selectedBirthDate != null)
            _buildMiniResult(l10n),
        ],
      ),
    );
  }

  Widget _buildMiniResult(AppLocalizations l10n) {
    final date = _selectedBirthDate!;
    final zodiacKey = _getZodiacKey(date);
    final zodiacEmoji = _getZodiacEmoji(zodiacKey);
    final zodiacName = _getZodiacName(l10n, zodiacKey);
    final zodiacFortune = _getZodiacFortune(l10n, zodiacKey);
    final czEmoji = _getChineseZodiacEmoji(date.year);
    final czName = _getChineseZodiacName(l10n, date.year);

    return AnimatedOpacity(
      opacity: _showMiniResult ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 500),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary.withValues(alpha: 0.15),
              AppColors.accent.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: AppRadius.lgAll,
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            // 별자리 + 띠
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildInfoChip(zodiacEmoji, zodiacName),
                const SizedBox(width: 12),
                _buildInfoChip(czEmoji, czName),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              zodiacFortune,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.onboardingAhaMore,
              style: AppTypography.caption.copyWith(
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String emoji, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.buttonGradient,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Icon(icon, size: 56, color: Colors.white),
          ),
          const SizedBox(height: 40),
          Text(
            title,
            style: AppTypography.headingLarge.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondary,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
