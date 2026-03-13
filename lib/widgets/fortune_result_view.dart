import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/fortune_result.dart';

class FortuneResultView extends StatefulWidget {
  final FortuneResult result;
  final VoidCallback? onShare;
  /// Number of sections visible for free (0 = all visible, >0 = rest locked)
  final int freeSectionCount;
  /// Callback when user taps "unlock" on locked content
  final VoidCallback? onUnlock;

  const FortuneResultView({
    super.key,
    required this.result,
    this.onShare,
    this.freeSectionCount = 0,
    this.onUnlock,
  });

  @override
  State<FortuneResultView> createState() => _FortuneResultViewState();
}

class _FortuneResultViewState extends State<FortuneResultView>
    with TickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scoreAnimation;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  final Set<int> _expandedSections = {};

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: AppDurations.scoreAnimation,
      vsync: this,
    );
    _scoreAnimation = Tween<double>(
      begin: 0,
      end: widget.result.overallScore.toDouble(),
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.bounceOut,
    ));

    // 글로우 펄스 (점수 카운트 완료 후)
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _glowAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _animController.forward().then((_) {
      if (mounted) {
        _glowController.repeat(reverse: true);
        HapticFeedback.mediumImpact();
      }
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final result = widget.result;

    if (result.sections.isEmpty) {
      return _buildRawTextFallback(result.overallSummary);
    }

    final hasLock = widget.freeSectionCount > 0;
    final freeCount = hasLock ? widget.freeSectionCount : result.sections.length;

    return Column(
      children: [
        if (result.overallScore > 0) _buildOverallScoreCard(result),
        if (result.overallScore > 0) const SizedBox(height: 16),
        _buildSummaryCard(result),
        const SizedBox(height: 16),
        if (result.keywords.isNotEmpty) ...[
          _buildKeywordsChips(result.keywords),
          const SizedBox(height: 16),
        ],
        ...List.generate(freeCount.clamp(0, result.sections.length), (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildSectionCard(result.sections[index], index),
          );
        }),
        if (hasLock && freeCount < result.sections.length) ...[
          _buildLockedOverlay(context),
          const SizedBox(height: 12),
        ],
        if (!hasLock && result.actionItem != null) ...[
          const SizedBox(height: 4),
          _buildActionItemCard(result.actionItem!),
        ],
        if (!hasLock && widget.onShare != null) ...[
          const SizedBox(height: 16),
          _buildSharePromptCard(),
        ],
      ],
    );
  }

  Widget _buildSharePromptCard() {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Text(
            l10n?.sharePromptTitle ?? 'Share your result with friends',
            style: AppTypography.labelLarge.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: widget.onShare,
                  icon: const Icon(Icons.image, size: 18),
                  label: Text(l10n?.shareAsImage ?? 'Image'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryLight,
                    side: BorderSide(
                        color: AppColors.primary.withValues(alpha: 0.3)),
                    shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.mdAll),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    final text = widget.result.toShareText();
                    Share.share(text);
                  },
                  icon: const Icon(Icons.text_snippet, size: 18),
                  label: Text(l10n?.shareAsText ?? 'Text'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.accentLight,
                    side: BorderSide(
                        color: AppColors.accent.withValues(alpha: 0.3)),
                    shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.mdAll),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRawTextFallback(String text) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 15,
          height: 1.7,
        ),
      ),
    );
  }

  Widget _buildOverallScoreCard(FortuneResult result) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.15),
            AppColors.accent.withValues(alpha: 0.10),
          ],
        ),
        borderRadius: AppRadius.xlAll,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: Listenable.merge([_scoreAnimation, _glowAnimation]),
            builder: (context, child) {
              return Container(
                decoration: _glowController.isAnimating
                    ? BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _getScoreColor(widget.result.overallScore)
                                .withValues(alpha: 0.3 * _glowAnimation.value),
                            blurRadius: 20 * _glowAnimation.value,
                            spreadRadius: 4 * _glowAnimation.value,
                          ),
                        ],
                      )
                    : null,
                child: _ScoreGauge(
                  score: _scoreAnimation.value,
                  size: 100,
                ),
              );
            },
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _getScoreLabel(result.overallScore),
                  style: TextStyle(
                    color: _getScoreColor(result.overallScore),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (widget.onShare != null)
            IconButton(
              onPressed: widget.onShare,
              icon: const Icon(Icons.share, color: AppColors.textSecondary),
              tooltip: AppLocalizations.of(context)!.share,
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(FortuneResult result) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.15),
                  borderRadius: AppRadius.mdAll,
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: AppColors.accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)?.overviewTitle ?? 'Overview',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            result.overallSummary,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeywordsChips(List<String> keywords) {
    return SizedBox(
      height: 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: keywords.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(17),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.25),
              ),
            ),
            child: Text(
              '#${keywords[index]}',
              style: const TextStyle(
                color: AppColors.primaryLight,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionCard(FortuneSection section, int index) {
    final isExpanded = _expandedSections.contains(index);
    final hasScore = section.score != null && section.score! > 0;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Semantics(
            label: section.title,
            button: true,
            expanded: isExpanded,
            child: InkWell(
            borderRadius: AppRadius.lgAll,
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() {
                if (isExpanded) {
                  _expandedSections.remove(index);
                } else {
                  _expandedSections.add(index);
                }
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _getSectionColor(index).withValues(alpha: 0.15),
                          borderRadius: AppRadius.mdAll,
                        ),
                        child: Icon(
                          _mapIcon(section.icon),
                          color: _getSectionColor(index),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          section.title,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (hasScore) ...[
                        Text(
                          '${section.score}',
                          style: TextStyle(
                            color: _getScoreColor(section.score!),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '/100',
                          style: TextStyle(
                            color: AppColors.textTertiary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                      const SizedBox(width: 8),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: AppDurations.fast,
                        child: const Icon(
                          Icons.expand_more,
                          color: AppColors.textTertiary,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                  if (hasScore) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: section.score! / 100,
                        backgroundColor: AppColors.divider,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getScoreColor(section.score!),
                        ),
                        minHeight: 4,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Text(
                    section.summary,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  if (section.tags.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: section.tags.map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getSectionColor(index).withValues(alpha: 0.08),
                            borderRadius: AppRadius.mdAll,
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              color: _getSectionColor(index),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 상세 분석 텍스트
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: AppRadius.mdAll,
                      border: Border.all(
                        color: AppColors.divider.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      section.detail,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        height: 1.7,
                      ),
                    ),
                  ),
                  // 세부 관찰 포인트 (sub_details)
                  if (section.subDetails.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    ...section.subDetails.map((sub) {
                      return Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _getSectionColor(index).withValues(alpha: 0.05),
                          borderRadius: AppRadius.mdAll,
                          border: Border.all(
                            color: _getSectionColor(index).withValues(alpha: 0.12),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 2),
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: _getSectionColor(index),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    sub.label,
                                    style: TextStyle(
                                      color: _getSectionColor(index),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    sub.value,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                  // 맞춤 조언 (advice)
                  if (section.advice != null && section.advice!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.starGold.withValues(alpha: 0.08),
                        borderRadius: AppRadius.mdAll,
                        border: Border.all(
                          color: AppColors.starGold.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.lightbulb_outline,
                            color: AppColors.starGold,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              section.advice!,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                                height: 1.5,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }

  Widget _buildLockedOverlay(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary.withValues(alpha: 0.08),
            AppColors.accent.withValues(alpha: 0.12),
          ],
        ),
        borderRadius: AppRadius.lgAll,
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.lock_outline,
            color: AppColors.accent,
            size: 40,
          ),
          const SizedBox(height: 12),
          Text(
            l10n?.curiosityHook ?? 'Want to see the full analysis?',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            l10n?.lockedContent ?? 'This content is locked',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          if (widget.onUnlock != null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.onUnlock,
                icon: const Icon(Icons.lock_open, size: 18),
                label: Text(l10n?.unlockFullReport ?? 'Unlock Full Report'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionItemCard(FortuneActionItem actionItem) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.starGold.withValues(alpha: 0.12),
            AppColors.starGold.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: AppRadius.lgAll,
        border: Border.all(
          color: AppColors.starGold.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.starGold.withValues(alpha: 0.2),
                  borderRadius: AppRadius.mdAll,
                ),
                child: const Icon(
                  Icons.lightbulb,
                  color: AppColors.starGold,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  actionItem.title,
                  style: const TextStyle(
                    color: AppColors.starGold,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            actionItem.description,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  String _getScoreLabel(int score) {
    final l10n = AppLocalizations.of(context);
    if (score >= 85) return l10n?.scoreExcellent ?? 'Excellent';
    if (score >= 70) return l10n?.scoreVeryGood ?? 'Very Good';
    if (score >= 55) return l10n?.scoreGood ?? 'Good';
    if (score >= 40) return l10n?.scoreFair ?? 'Fair';
    return l10n?.scoreNeedsAttention ?? 'Needs Attention';
  }

  Color _getScoreColor(int score) {
    if (score >= 80) return AppColors.success;
    if (score >= 60) return AppColors.accent;
    if (score >= 40) return AppColors.warning;
    return AppColors.error;
  }

  Color _getSectionColor(int index) {
    const colors = [
      Color(0xFF6D5CFF),
      Color(0xFF5B8DFF),
      Color(0xFF2DCE89),
      Color(0xFFFB8C4A),
      Color(0xFF4CC9F0),
      Color(0xFFF5365C),
      Color(0xFFFFD166),
      Color(0xFFA78BFA),
    ];
    return colors[index % colors.length];
  }

  IconData _mapIcon(String iconName) {
    const iconMap = <String, IconData>{
      'mood': Icons.mood,
      'people': Icons.people,
      'work': Icons.work,
      'health': Icons.favorite,
      'favorite': Icons.favorite,
      'school': Icons.school,
      'psychology': Icons.psychology,
      'self_improvement': Icons.self_improvement,
      'calendar': Icons.calendar_today,
      'star': Icons.star,
      'trending_up': Icons.trending_up,
      'lightbulb': Icons.lightbulb,
      'warning': Icons.warning_amber,
      'handshake': Icons.handshake,
      'family': Icons.family_restroom,
      'money': Icons.attach_money,
      'fitness': Icons.fitness_center,
      'nature': Icons.nature_people,
      'travel': Icons.flight,
      'love': Icons.favorite_border,
      'communication': Icons.chat_bubble_outline,
      'creativity': Icons.palette,
      'energy': Icons.bolt,
      'balance': Icons.balance,
      'growth': Icons.eco,
      'pan_tool': Icons.pan_tool,
      'timeline': Icons.timeline,
    };
    return iconMap[iconName] ?? Icons.auto_awesome;
  }
}

class _ScoreGauge extends StatelessWidget {
  final double score;
  final double size;

  const _ScoreGauge({required this.score, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ScoreGaugePainter(
          score: score,
          color: _getColor(),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${score.round()}',
                style: TextStyle(
                  color: _getColor(),
                  fontSize: size * 0.28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '/100',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: size * 0.11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColor() {
    if (score >= 80) return AppColors.success;
    if (score >= 60) return AppColors.accent;
    if (score >= 40) return AppColors.warning;
    return AppColors.error;
  }
}

class _ScoreGaugePainter extends CustomPainter {
  final double score;
  final Color color;

  _ScoreGaugePainter({required this.score, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;
    const startAngle = -math.pi * 0.75;
    const totalAngle = math.pi * 1.5;
    final sweepAngle = totalAngle * (score / 100);

    // Background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      totalAngle,
      false,
      Paint()
        ..color = AppColors.divider
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Score arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = color
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreGaugePainter oldDelegate) =>
      oldDelegate.score != score || oldDelegate.color != color;
}
