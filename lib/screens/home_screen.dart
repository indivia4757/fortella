import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../services/credit_service.dart';
import '../services/user_profile_service.dart';
import '../services/streak_service.dart';
import '../widgets/observatory.dart';
import 'hand_insight_screen.dart';
import 'tarot_screen.dart';
import 'couple_compatibility_screen.dart';
import 'today_fortune_screen.dart';
import '../utils/page_transitions.dart';

/// Observatory home — the daily letter.
/// One whisper card + three asymmetric actions. Low density.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _handleDailyLogin());
  }

  Future<void> _handleDailyLogin() async {
    if (!mounted) return;
    final streakService = context.read<StreakService>();
    final earnedCredits = await streakService.checkDailyLogin();
    if (earnedCredits > 0 && mounted) {
      final creditService = context.read<CreditService>();
      await streakService.claimReward(creditService, earnedCredits);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.streakRewardReceived)),
        );
      }
    }
  }

  String _greeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.greetingMorning;
    if (hour < 18) return l10n.greetingAfternoon;
    return l10n.greetingEvening;
  }

  String _dateStrip() {
    final now = DateTime.now();
    const weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    const weekdaysKo = ['월요일', '화요일', '수요일', '목요일', '금요일', '토요일', '일요일'];
    final wd = weekdaysKo[now.weekday - 1];
    // fallback to English if not Korean locale — MonoLabel always uppercase
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'ko') {
      return '$wd · ${now.month}월 ${now.day}일';
    }
    return '${weekdays[now.weekday - 1]} · ${now.month}.${now.day.toString().padLeft(2, '0')}';
  }

  String _whisper() {
    // rotate one of 7 whispers keyed to day-of-year for daily stability
    final day = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    const whispers = [
      '오늘 가장 필요한 것은 멈춤입니다. 피하고 있던 것이 부드러워질 준비가 되었어요.',
      '천천히 쓰는 편지가 가장 오래 남습니다. 서두르지 마세요.',
      '당신의 직감이 오늘은 유난히 맞습니다. 듣는 연습을.',
      '작은 결정이 큰 흐름을 바꿉니다. 가장 가까운 하나에 집중하세요.',
      '오늘은 덜어내는 날. 하나를 놓으면 두 개가 돌아옵니다.',
      '누군가에게 먼저 말을 걸어보세요. 응답은 이미 준비되어 있습니다.',
      '쉬는 것도 일입니다. 오늘은 쉬는 편을 택하세요.',
    ];
    return whispers[day % whispers.length];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profile = context.watch<UserProfileService>().currentProfile;
    final name = profile?.name?.isNotEmpty == true ? profile!.name! : '벗';

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              AppResponsive.horizontalPadding(context),
              0,
              AppResponsive.horizontalPadding(context),
              32,
            ),
            children: [
              _HomeAppBar(),
              const SizedBox(height: 10),
              // date strip
              MonoLabel(_dateStrip(), color: AppColors.textTertiary),
              const SizedBox(height: 10),
              // greeting
              SerifHeadline(
                text: '${_greeting(l10n)},\n',
                italicAccent: '$name.',
                size: 32,
              ),
              const SizedBox(height: 22),
              // whisper card — the hero
              WhisperCard(
                quote: _whisper(),
                signature: '— the waning moon',
                labelText: '· 오늘의 속삭임 ·',
                expandText: '더 읽기',
                onExpand: () => _nav(context, const TodayFortuneScreen()),
              ),
              const SizedBox(height: 22),
              // "wander into"
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MonoLabel('· 오늘, 향해보세요 ·'),
                  MonoLabel('see all →', color: AppColors.gold),
                ],
              ),
              const SizedBox(height: 12),
              ActionRow(
                icon: Icons.back_hand_outlined,
                title: '손금 분석',
                subtitle: 'your hands, a slow conversation',
                accent: AppColors.gold,
                onTap: () => _nav(context, const HandInsightScreen()),
              ),
              const SizedBox(height: 8),
              ActionRow(
                icon: Icons.auto_awesome,
                title: '타로 분석',
                subtitle: 'one question · one answer',
                accent: AppColors.lavender,
                onTap: () => _nav(context, const TarotScreen()),
              ),
              const SizedBox(height: 8),
              ActionRow(
                icon: Icons.favorite_outline,
                title: '궁합 분석',
                subtitle: 'a reading for two',
                accent: AppColors.coral,
                onTap: () => _nav(context, const CoupleCompatibilityScreen()),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  void _nav(BuildContext context, Widget page) {
    HapticFeedback.lightImpact();
    Navigator.push(context, SlideUpRoute(page: page));
  }
}

class _HomeAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          NavIconButton(icon: Icons.menu, onTap: () {}),
          const MonoLabel('fortella · home'),
          NavIconButton(icon: Icons.auto_awesome, iconColor: AppColors.gold, onTap: () {}),
        ],
      ),
    );
  }
}
