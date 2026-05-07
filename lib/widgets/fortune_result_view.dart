// Fortella Observatory — unified result view used by every fortune feature.
//
// Palette: deep twilight + champagne gold + semantic accents
// Layout:  arc gauge → italic serif pull-quote → section list
//          (tap to expand, not all expanded by default)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/fortune_result.dart';
import 'observatory.dart';

class FortuneResultView extends StatefulWidget {
  final FortuneResult result;
  final VoidCallback? onShare;

  /// Number of sections visible for free (0 = all, >0 = rest locked)
  final int freeSectionCount;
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
  late AnimationController _scoreCtrl;
  late Animation<double> _scoreAnim;
  final Set<int> _expanded = {};

  @override
  void initState() {
    super.initState();
    _scoreCtrl = AnimationController(
      duration: AppDurations.scoreAnimation,
      vsync: this,
    );
    _scoreAnim = Tween<double>(
      begin: 0,
      end: widget.result.overallScore.toDouble(),
    ).animate(CurvedAnimation(parent: _scoreCtrl, curve: Curves.easeOutCubic));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scoreCtrl.forward().then((_) {
        if (mounted) HapticFeedback.selectionClick();
      });
    });
  }

  @override
  void dispose() {
    _scoreCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final result = widget.result;
    if (result.sections.isEmpty) {
      return _rawTextFallback(result.overallSummary);
    }

    final hasLock = widget.freeSectionCount > 0;
    final freeCount =
        hasLock ? widget.freeSectionCount : result.sections.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Hero — score arc + title
        if (result.overallScore > 0) _heroArcHeader(result),
        if (result.overallSummary.isNotEmpty) ...[
          _pullQuote(result.overallSummary),
          const SizedBox(height: 18),
        ],
        if (result.keywords.isNotEmpty) ...[
          _keywords(result.keywords),
          const SizedBox(height: 18),
        ],

        // Section list
        _sectionsHeader(),
        const SizedBox(height: 10),

        ...List.generate(freeCount.clamp(0, result.sections.length), (i) {
          return _SectionTile(
            section: result.sections[i],
            index: i,
            expanded: _expanded.contains(i),
            onToggle: () {
              HapticFeedback.selectionClick();
              setState(() {
                if (_expanded.contains(i)) {
                  _expanded.remove(i);
                } else {
                  _expanded.add(i);
                }
              });
            },
          );
        }),

        if (hasLock && freeCount < result.sections.length) ...[
          const SizedBox(height: 14),
          _lockedOverlay(),
        ],

        if (!hasLock && result.actionItem != null) ...[
          const SizedBox(height: 20),
          _actionItem(result.actionItem!),
        ],

        if (!hasLock && widget.onShare != null) ...[
          const SizedBox(height: 24),
          _shareFooter(),
        ],

        const SizedBox(height: 40),
      ],
    );
  }

  // ================================================================
  // HERO — arc gauge + title
  // ================================================================

  Widget _heroArcHeader(FortuneResult result) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          MonoLabel(
            '· ${_scoreLabel(result.overallScore).toUpperCase()} ·',
            color: _scoreColor(result.overallScore),
            centered: true,
          ),
          const SizedBox(height: 14),
          AnimatedBuilder(
            animation: _scoreAnim,
            builder: (_, __) => ArcGauge(
              value: _scoreAnim.value,
              label: '오늘의 흐름',
              size: 200,
              colors: _scoreColors(result.overallScore),
            ),
          ),
          if (result.title.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              result.title,
              style: AppTypography.serifHeadline(size: 24, italic: false),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  // ================================================================
  // PULL QUOTE — italic serif, gold hairlines above/below
  // ================================================================

  Widget _pullQuote(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.hairGold, width: 1),
          bottom: BorderSide(color: AppColors.hairGold, width: 1),
        ),
      ),
      child: Text(
        text,
        style: AppTypography.serifHeadline(
          size: 17,
          italic: true,
          color: AppColors.textPrimary,
          height: 1.4,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  // ================================================================
  // KEYWORDS — small mono chips
  // ================================================================

  Widget _keywords(List<String> tags) {
    return Wrap(
      spacing: 6, runSpacing: 6,
      alignment: WrapAlignment.center,
      children: tags.take(6).map((t) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: AppRadius.pillAll,
            border: Border.all(color: AppColors.hairGold, width: 1),
            color: AppColors.textPrimary.withValues(alpha: 0.02),
          ),
          child: Text(
            t,
            style: AppTypography.sans(size: 11, color: AppColors.gold, weight: FontWeight.w500),
          ),
        );
      }).toList(),
    );
  }

  // ================================================================
  // SECTIONS — header + tiles
  // ================================================================

  Widget _sectionsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const MonoLabel('· details ·'),
        MonoLabel('${widget.result.sections.length} in all', color: AppColors.textTertiary),
      ],
    );
  }

  // ================================================================
  // LOCKED OVERLAY — paywall for locked sections
  // ================================================================

  Widget _lockedOverlay() {
    return GlassCard(
      gold: true,
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
      child: Column(
        children: [
          Icon(Icons.lock_outline, color: AppColors.gold, size: 24),
          const SizedBox(height: 10),
          Text(
            '전체 결과 열어보기',
            style: AppTypography.serifTitle(size: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            '광고 시청 후 모든 내용을 확인하세요',
            style: AppTypography.serifBody(size: 13, color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          PillButton(
            label: '광고 보고 열어보기',
            leadingIcon: Icons.play_circle_outline,
            onTap: widget.onUnlock,
          ),
        ],
      ),
    );
  }

  // ================================================================
  // ACTION ITEM — today's small thing to do
  // ================================================================

  Widget _actionItem(FortuneActionItem item) {
    return GlassCard(
      accent: AppColors.sage,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MonoLabel('· 오늘의 한 가지 ·', color: AppColors.sage),
          const SizedBox(height: 8),
          Text(item.title, style: AppTypography.serifTitle(size: 18)),
          const SizedBox(height: 4),
          Text(
            item.description,
            style: AppTypography.serifBody(size: 14, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // SHARE FOOTER — text/image share buttons
  // ================================================================

  Widget _shareFooter() {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Text(
          l10n?.sharePromptTitle ?? 'Share your reading',
          style: AppTypography.serifBody(size: 13, color: AppColors.textSecondary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: PillButton(
                label: l10n?.shareAsImage ?? 'Image',
                leadingIcon: Icons.image_outlined,
                ghost: true,
                small: true,
                onTap: widget.onShare,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: PillButton(
                label: l10n?.shareAsText ?? 'Text',
                leadingIcon: Icons.notes,
                ghost: true,
                small: true,
                onTap: () {
                  Share.share(widget.result.toShareText());
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================================================================
  // RAW TEXT FALLBACK
  // ================================================================

  Widget _rawTextFallback(String text) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Text(
        text,
        style: AppTypography.serifBody(size: 15, color: AppColors.textPrimary, italic: false),
      ),
    );
  }

  // ================================================================
  // HELPERS — score → label + color
  // ================================================================

  String _scoreLabel(int score) {
    if (score >= 85) return 'luminous';
    if (score >= 70) return 'a soft day';
    if (score >= 55) return 'steady';
    if (score >= 40) return 'reflective';
    return 'a slow day';
  }

  Color _scoreColor(int score) {
    if (score >= 85) return AppColors.gold;
    if (score >= 70) return AppColors.sage;
    if (score >= 55) return AppColors.azure;
    if (score >= 40) return AppColors.lavender;
    return AppColors.rose;
  }

  List<Color> _scoreColors(int score) {
    if (score >= 85) return AppColors.goldGradient;
    if (score >= 70) return [AppColors.sage, AppColors.sageDp, AppColors.gold];
    if (score >= 55) return [AppColors.azure, AppColors.azureDp, AppColors.lavender];
    if (score >= 40) return [AppColors.lavender, AppColors.lavenderDp, AppColors.gold];
    return [AppColors.rose, AppColors.roseDp, AppColors.gold];
  }
}

// =============================================================================
// SECTION TILE — collapsed/expanded
// =============================================================================

class _SectionTile extends StatelessWidget {
  final FortuneSection section;
  final int index;
  final bool expanded;
  final VoidCallback onToggle;

  const _SectionTile({
    required this.section,
    required this.index,
    required this.expanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final accent = _sectionAccent(index, section.icon);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: AppRadius.lgAll,
        border: Border.all(
          color: expanded ? accent.withValues(alpha: 0.3) : AppColors.hair,
          width: 1,
        ),
        color: AppColors.textPrimary.withValues(alpha: expanded ? 0.03 : 0.015),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onToggle,
          borderRadius: AppRadius.lgAll,
          splashColor: accent.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // header row
                Row(
                  children: [
                    Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accent.withValues(alpha: 0.12),
                        border: Border.all(color: accent.withValues(alpha: 0.25)),
                      ),
                      child: Icon(_iconFor(section.icon), size: 14, color: accent),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            section.title,
                            style: AppTypography.serifTitle(size: 17),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            section.summary,
                            style: AppTypography.serifBody(size: 12, color: AppColors.textTertiary),
                            maxLines: expanded ? null : 2,
                            overflow: expanded ? null : TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (section.score != null) ...[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${section.score}',
                            style: AppTypography.serifDisplay(
                              size: 20,
                              color: accent,
                            ).copyWith(height: 1, letterSpacing: -0.5),
                          ),
                          Text(
                            '/100',
                            style: AppTypography.mono(
                              size: 8,
                              color: AppColors.textMuted,
                              letterSpacing: 1.8,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                    ],
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: AppDurations.fast,
                      child: Icon(Icons.keyboard_arrow_down,
                          color: AppColors.textTertiary, size: 18),
                    ),
                  ],
                ),
                // expanded body
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (section.tags.isNotEmpty) ...[
                          Wrap(
                            spacing: 5, runSpacing: 5,
                            children: section.tags.map((t) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                borderRadius: AppRadius.smAll,
                                color: accent.withValues(alpha: 0.08),
                              ),
                              child: Text(
                                t,
                                style: AppTypography.mono(size: 9, color: accent, letterSpacing: 1.5),
                              ),
                            )).toList(),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Text(
                          section.detail,
                          style: AppTypography.sans(
                            size: 14,
                            color: AppColors.textPrimarySoft,
                            height: 1.6,
                          ),
                        ),
                        if (section.subDetails.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          ...section.subDetails.map((sd) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 4, height: 4,
                                  margin: const EdgeInsets.only(top: 7, right: 10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: accent.withValues(alpha: 0.6),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        sd.label,
                                        style: AppTypography.mono(
                                          size: 9, color: accent, letterSpacing: 2.0,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        sd.value,
                                        style: AppTypography.sans(
                                          size: 13,
                                          color: AppColors.textPrimarySoft,
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )),
                        ],
                        if (section.advice != null && section.advice!.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: AppRadius.mdAll,
                              color: accent.withValues(alpha: 0.06),
                              border: Border(
                                left: BorderSide(color: accent, width: 2),
                              ),
                            ),
                            child: Text(
                              section.advice!,
                              style: AppTypography.serifBody(
                                size: 13,
                                color: AppColors.textPrimary,
                                italic: true,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  crossFadeState: expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                  duration: AppDurations.normal,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _sectionAccent(int index, String iconName) {
    // map icon keywords to semantic colors, with fallback rotation
    final key = iconName.toLowerCase();
    if (key.contains('heart') || key.contains('love') || key.contains('relation')) return AppColors.coral;
    if (key.contains('work') || key.contains('career') || key.contains('money') || key.contains('coin')) return AppColors.gold;
    if (key.contains('health') || key.contains('leaf') || key.contains('body')) return AppColors.sage;
    if (key.contains('mood') || key.contains('mind') || key.contains('emotion')) return AppColors.rose;
    if (key.contains('social') || key.contains('people') || key.contains('people_outline')) return AppColors.lavender;
    // rotation fallback
    const palette = [AppColors.gold, AppColors.lavender, AppColors.coral, AppColors.sage, AppColors.rose, AppColors.azure];
    return palette[index % palette.length];
  }

  IconData _iconFor(String name) {
    switch (name) {
      case 'heart':
      case 'love': return Icons.favorite_outline;
      case 'mood': return Icons.sentiment_satisfied;
      case 'people':
      case 'social': return Icons.people_outline;
      case 'work':
      case 'briefcase': return Icons.work_outline;
      case 'money':
      case 'coins':
      case 'wallet': return Icons.attach_money;
      case 'health':
      case 'leaf': return Icons.spa_outlined;
      case 'star': return Icons.star_outline;
      case 'moon': return Icons.nightlight_round;
      case 'sun':
      case 'sunrise': return Icons.wb_sunny_outlined;
      case 'hand':
      case 'palm': return Icons.back_hand_outlined;
      case 'eye':
      case 'face': return Icons.visibility_outlined;
      case 'sparkle':
      case 'auto_awesome': return Icons.auto_awesome;
      case 'compass': return Icons.explore_outlined;
      case 'clock':
      case 'time': return Icons.schedule;
      case 'calendar': return Icons.calendar_today_outlined;
      case 'family': return Icons.family_restroom;
      case 'journey':
      case 'path': return Icons.timeline;
      default: return Icons.auto_awesome;
    }
  }
}
