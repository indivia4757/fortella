import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../services/user_profile_service.dart';
import '../services/ad_service.dart';
import '../config/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../utils/date_formatter.dart';
import '../services/language_service.dart';
import 'package:provider/provider.dart';

class BiorhythmScreen extends StatefulWidget {
  const BiorhythmScreen({super.key});

  @override
  State<BiorhythmScreen> createState() => _BiorhythmScreenState();
}

class _BiorhythmScreenState extends State<BiorhythmScreen> {
  final _profileService = UserProfileService();
  final _adService = AdService();
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;
  Map<String, double>? _biorhythmResult;

  Future<void> _showAdAndGenerate() async {
    final profile = _profileService.currentProfile;
    if (profile?.birthDate == null) {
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
          // 광고를 실제로 시청한 경우에만 바이오리듬 생성
          _generateBiorhythm();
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

  void _generateBiorhythm() {
    final profile = _profileService.currentProfile;
    if (profile?.birthDate == null) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // 바이오리듬 계산
    final biorhythm = profile!.getBiorhythm(_selectedDate);

    setState(() {
      _biorhythmResult = biorhythm;
      _isLoading = false;
    });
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
          localizations.biorhythmAdRequired,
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

    // 다이얼로그 표시 후 화면 닫기 (광고 미시청 시)
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile;

    if (profile?.birthDate == null) {
      return _buildProfileRequiredScreen();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          localizations.biorhythm,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        actions: _biorhythmResult != null
            ? [
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _showAdAndGenerate,
                ),
              ]
            : null,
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
                _buildDateSelector(),
                const SizedBox(height: 20),
                if (_isLoading)
                  _buildLoadingWidget()
                else if (_biorhythmResult != null)
                  ...[
                    _buildBiorhythmChart(_biorhythmResult!),
                    const SizedBox(height: 20),
                    _buildBiorhythmDetails(_biorhythmResult!),
                    const SizedBox(height: 20),
                    _buildBiorhythmAdvice(_biorhythmResult!),
                  ]
                else
                  _buildGenerateButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileRequiredScreen() {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          localizations.biorhythm,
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
                  Icons.person_outline,
                  size: 80,
                  color: AppColors.accent,
                ),
                const SizedBox(height: 20),
                Text(
                  localizations.profileRequired,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  localizations.profileRequiredMessage(localizations.biorhythm),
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

  Widget _buildDateSelector() {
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
            localizations.dateSelection,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: _selectDate,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.divider),
              ),
              child: Consumer<LanguageService>(
                builder: (context, languageService, child) {
                  return Text(
                    DateFormatter.formatYearMonthDay(_selectedDate, languageService.currentLocale.languageCode),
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
              _buildQuickDateButton(localizations.yesterday, DateTime.now().subtract(const Duration(days: 1))),
              _buildQuickDateButton(localizations.today, DateTime.now()),
              _buildQuickDateButton(localizations.tomorrow, DateTime.now().add(const Duration(days: 1))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickDateButton(String label, DateTime date) {
    final isSelected = _selectedDate.year == date.year &&
        _selectedDate.month == date.month &&
        _selectedDate.day == date.day;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedDate = date;
          _biorhythmResult = null;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.divider,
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

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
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
        _selectedDate = picked;
        _biorhythmResult = null;
      });
    }
  }

  Widget _buildBiorhythmChart(Map<String, double> biorhythm) {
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
            localizations.biorhythmChart,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: CustomPaint(
              painter: BiorhythmChartPainter(biorhythm),
              size: const Size(double.infinity, 200),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBiorhythmDetails(Map<String, double> biorhythm) {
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
          Text(
            localizations.biorhythmDetails,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          _buildBiorhythmItem(
            localizations.physicalRhythm,
            biorhythm['physical'] ?? 0,
            Colors.red,
            localizations.physicalDescription,
          ),
          const SizedBox(height: 10),
          _buildBiorhythmItem(
            localizations.emotionalRhythm,
            biorhythm['emotional'] ?? 0,
            Colors.blue,
            localizations.emotionalDescription,
          ),
          const SizedBox(height: 10),
          _buildBiorhythmItem(
            localizations.intellectualRhythm,
            biorhythm['intellectual'] ?? 0,
            Colors.green,
            localizations.intellectualDescription,
          ),
        ],
      ),
    );
  }

  Widget _buildBiorhythmItem(String title, double value, Color color, String description) {
    final localizations = AppLocalizations.of(context)!;
    final percentage = ((math.sin(value) + 1) / 2 * 100).round();
    final status = percentage >= 70 ? localizations.high : percentage >= 30 ? localizations.medium : localizations.low;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$percentage% ($status)',
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          description,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: AppColors.cardBorder,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    );
  }

  Widget _buildBiorhythmAdvice(Map<String, double> biorhythm) {
    final localizations = AppLocalizations.of(context)!;
    final physical = ((math.sin(biorhythm['physical'] ?? 0) + 1) / 2 * 100).round();
    final emotional = ((math.sin(biorhythm['emotional'] ?? 0) + 1) / 2 * 100).round();
    final intellectual = ((math.sin(biorhythm['intellectual'] ?? 0) + 1) / 2 * 100).round();

    String advice = _getBiorhythmAdvice(physical, emotional, intellectual);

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
          Text(
            localizations.todaysAdvice,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
            ),
            child: Text(
              advice,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getBiorhythmAdvice(int physical, int emotional, int intellectual) {
    if (physical >= 70 && emotional >= 70 && intellectual >= 70) {
      return '모든 리듬이 최고조에 달했습니다! 중요한 결정을 내리거나 새로운 도전을 시작하기에 완벽한 시기입니다.';
    } else if (physical <= 30 && emotional <= 30 && intellectual <= 30) {
      return '모든 리듬이 저조한 상태입니다. 오늘은 휴식을 취하고 에너지를 충전하는데 집중하세요.';
    } else if (physical >= 70) {
      return '신체 리듬이 활발합니다. 운동이나 활동적인 일을 하기에 좋은 시기입니다.';
    } else if (emotional >= 70) {
      return '감정 리듬이 좋습니다. 창작 활동이나 사람들과의 소통에 집중해보세요.';
    } else if (intellectual >= 70) {
      return '지적 리듬이 뛰어납니다. 학습이나 복잡한 문제 해결에 몰두하기 좋은 날입니다.';
    } else {
      return '오늘은 평온한 상태입니다. 일상적인 활동을 유지하며 균형을 잡아보세요.';
    }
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
            localizations.calculatingBiorhythm,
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
            Icons.timeline,
            size: 60,
            color: AppColors.accent,
          ),
          const SizedBox(height: 20),
          Consumer<LanguageService>(
            builder: (context, languageService, child) {
              return Text(
                '${DateFormatter.formatYearMonthDay(_selectedDate, languageService.currentLocale.languageCode)} ${localizations.biorhythm}',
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
            localizations.biorhythmAnalysisDescription,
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
                localizations.analyzeBiorhythm,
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
}

class BiorhythmChartPainter extends CustomPainter {
  final Map<String, double> biorhythm;

  BiorhythmChartPainter(this.biorhythm);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 20;

    // 배경 원
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.cardBackground
        ..style = PaintingStyle.fill,
    );

    // 중심선
    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      Paint()
        ..color = AppColors.divider
        ..strokeWidth = 1,
    );

    canvas.drawLine(
      Offset(center.dx, center.dy - radius),
      Offset(center.dx, center.dy + radius),
      Paint()
        ..color = AppColors.divider
        ..strokeWidth = 1,
    );

    // 바이오리듬 호 그리기
    final colors = [Colors.red, Colors.blue, Colors.green];
    final labels = ['physical', 'emotional', 'intellectual'];
    
    for (int i = 0; i < labels.length; i++) {
      final value = biorhythm[labels[i]] ?? 0;
      final percentage = (math.sin(value) + 1) / 2;
      final sweepAngle = 2 * math.pi * percentage;

      paint.color = colors[i];
      
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - i * 15),
        -math.pi / 2,
        sweepAngle,
        false,
        paint,
      );

      // 퍼센트 텍스트
      final percent = (percentage * 100).round();
      final textPainter = TextPainter(
        text: TextSpan(
          text: '$percent%',
          style: TextStyle(
            color: colors[i],
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      
      final textOffset = Offset(
        center.dx + (radius - i * 15) * math.cos(sweepAngle - math.pi / 2) - textPainter.width / 2,
        center.dy + (radius - i * 15) * math.sin(sweepAngle - math.pi / 2) - textPainter.height / 2,
      );
      textPainter.paint(canvas, textOffset);
    }

    // 범례
    final legendY = size.height - 30;
    for (int i = 0; i < labels.length; i++) {
      final legendX = 20 + i * 80;
      
      canvas.drawCircle(
        Offset(legendX.toDouble(), legendY),
        5,
        Paint()..color = colors[i],
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: labels[i] == 'physical' ? 'P' :
                labels[i] == 'emotional' ? 'E' : 'I', // Using initials for chart legend
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 10,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(legendX + 10, legendY - 5));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}