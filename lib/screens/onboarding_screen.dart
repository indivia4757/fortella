import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../utils/page_transitions.dart';
import '../widgets/observatory.dart';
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
    Navigator.of(context).pushReplacement(FadeRoute(page: const MainShell()));
    Navigator.of(context).push(SlideUpRoute(page: const ProfileScreen()));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // ----- zodiac helpers (logic unchanged) -----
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
            colorScheme: ColorScheme.dark(
              primary: AppColors.gold,
              surface: AppColors.ink,
              onSurface: AppColors.textPrimary,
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
        accent: AppColors.gold,
      ),
      _OnboardingPage(
        icon: Icons.nightlight_round,
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
        accent: AppColors.lavender,
      ),
      _OnboardingPage(
        icon: Icons.article_outlined,
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
        accent: AppColors.coral,
      ),
    ];

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: Column(
            children: [
              // top row — crest + skip
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 18, 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MonoLabel('· WELCOME ·'),
                    TextButton(
                      onPressed: _goToMain,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.textTertiary,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: Text(
                        l10n.onboardingSkip,
                        style: AppTypography.mono(
                          size: 10,
                          color: AppColors.textTertiary,
                          letterSpacing: 2.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // pages
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: totalPages,
                  onPageChanged: (index) {
                    HapticFeedback.selectionClick();
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    if (index < 3) return pages[index];
                    return _buildAhaMomentPage(l10n);
                  },
                ),
              ),
              // indicators
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    totalPages,
                    (index) => AnimatedContainer(
                      duration: AppDurations.normal,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 24 : 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? AppColors.gold
                            : AppColors.textTertiary.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
              // bottom button area
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 32),
                child: _currentPage == totalPages - 1
                    ? Column(
                        children: [
                          PillButton(
                            label: l10n.onboardingSetupProfile,
                            trailingIcon: Icons.arrow_forward,
                            onTap: _goToProfile,
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: _goToMain,
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.textSecondary,
                            ),
                            child: Text(
                              l10n.onboardingSkip,
                              style: AppTypography.serifBody(
                                size: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      )
                    : PillButton(
                        label: l10n.onboardingNext,
                        trailingIcon: Icons.arrow_forward,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          _pageController.nextPage(
                            duration: AppDurations.normal,
                            curve: Curves.easeInOut,
                          );
                        },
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
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const MonoLabel('· a first reading ·'),
          const SizedBox(height: 14),
          SerifHeadline(
            text: l10n.onboardingAhaTitle,
            size: 28,
            align: TextAlign.center,
          ),
          const SizedBox(height: 14),
          Text(
            l10n.onboardingAhaDesc,
            style: AppTypography.serifBody(size: 14, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          _DateField(
            selected: _selectedBirthDate,
            onTap: _pickBirthDate,
            placeholder: l10n.birthDateHint,
          ),
          const SizedBox(height: 22),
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
      duration: AppDurations.slow,
      child: GlassCard(
        gold: true,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildInfoChip(zodiacEmoji, zodiacName),
                const SizedBox(width: 10),
                _buildInfoChip(czEmoji, czName),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              zodiacFortune,
              style: AppTypography.serifBody(
                size: 14,
                italic: true,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            MonoLabel(l10n.onboardingAhaMore, size: 9, centered: true),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String emoji, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: AppRadius.pillAll,
        border: Border.all(color: AppColors.hairGold),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.sans(size: 12, weight: FontWeight.w500, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// page widgets
// -----------------------------------------------------------------------------

class _OnboardingPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color accent;

  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // celestial disc
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      accent.withValues(alpha: 0.3),
                      accent.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: accent.withValues(alpha: 0.3), width: 1),
                ),
              ),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.ink,
                  border: Border.all(color: accent, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.3),
                      blurRadius: 30,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: Icon(icon, size: 36, color: accent),
              ),
            ],
          ),
          const SizedBox(height: 40),
          SerifHeadline(text: title, size: 30, align: TextAlign.center),
          const SizedBox(height: 14),
          Text(
            description,
            style: AppTypography.serifBody(size: 14, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final DateTime? selected;
  final VoidCallback onTap;
  final String placeholder;
  const _DateField({required this.selected, required this.onTap, required this.placeholder});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.lgAll,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.textPrimary.withValues(alpha: 0.02),
            borderRadius: AppRadius.lgAll,
            border: Border.all(
              color: selected != null ? AppColors.goldLine : AppColors.hair,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_today_outlined, size: 16, color: AppColors.gold),
              const SizedBox(width: 12),
              Text(
                selected != null
                    ? '${selected!.year} · ${selected!.month.toString().padLeft(2, '0')} · ${selected!.day.toString().padLeft(2, '0')}'
                    : placeholder,
                style: AppTypography.serifTitle(
                  size: 17,
                  color: selected != null ? AppColors.textPrimary : AppColors.textTertiary,
                  italic: selected == null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
