import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';

/// 시머 효과 래퍼 — 자식 위젯 위에 빛나는 그라디언트 효과
class ShimmerWrapper extends StatefulWidget {
  final Widget child;

  const ShimmerWrapper({super.key, required this.child});

  @override
  State<ShimmerWrapper> createState() => _ShimmerWrapperState();
}

class _ShimmerWrapperState extends State<ShimmerWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: const [
                Color(0x00FFFFFF),
                Color(0x33FFFFFF),
                Color(0x00FFFFFF),
              ],
              stops: [
                _animation.value - 0.3,
                _animation.value,
                _animation.value + 0.3,
              ].map((s) => s.clamp(0.0, 1.0)).toList(),
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: child!,
        );
      },
      child: widget.child,
    );
  }
}

/// 스켈레톤 라인 (텍스트 placeholder)
class SkeletonLine extends StatelessWidget {
  final double width;
  final double height;

  const SkeletonLine({
    super.key,
    this.width = double.infinity,
    this.height = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );
  }
}

/// 스켈레톤 서클 (아이콘/아바타 placeholder)
class SkeletonCircle extends StatelessWidget {
  final double size;

  const SkeletonCircle({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        shape: BoxShape.circle,
      ),
    );
  }
}

/// 운세 결과 스켈레톤 로딩 뷰
/// 실제 FortuneResultView 레이아웃을 모방
class SkeletonResultView extends StatelessWidget {
  const SkeletonResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerWrapper(
      child: Column(
        children: [
          // 점수 게이지 카드
          _buildScoreCardSkeleton(),
          const SizedBox(height: 16),
          // 요약 카드
          _buildSummaryCardSkeleton(),
          const SizedBox(height: 16),
          // 키워드 칩
          _buildKeywordsSkeleton(),
          const SizedBox(height: 16),
          // 섹션 카드 3개
          ...List.generate(3, (index) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildSectionCardSkeleton(),
          )),
        ],
      ),
    );
  }

  Widget _buildScoreCardSkeleton() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: AppRadius.xlAll,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          // 게이지 원형
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.surfaceLight, width: 8),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SkeletonLine(width: 140, height: 18),
                const SizedBox(height: 10),
                const SkeletonLine(width: 80, height: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCardSkeleton() {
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
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: AppRadius.mdAll,
                ),
              ),
              const SizedBox(width: 12),
              const SkeletonLine(width: 80, height: 16),
            ],
          ),
          const SizedBox(height: 14),
          const SkeletonLine(height: 13),
          const SizedBox(height: 8),
          const SkeletonLine(height: 13),
          const SizedBox(height: 8),
          const SkeletonLine(width: 200, height: 13),
        ],
      ),
    );
  }

  Widget _buildKeywordsSkeleton() {
    return SizedBox(
      height: 34,
      child: Row(
        children: List.generate(4, (index) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Container(
            width: 70 + (index * 10).toDouble(),
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        )),
      ),
    );
  }

  Widget _buildSectionCardSkeleton() {
    return Container(
      padding: const EdgeInsets.all(16),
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
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: AppRadius.mdAll,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(child: SkeletonLine(height: 15)),
              const SizedBox(width: 12),
              const SkeletonLine(width: 40, height: 20),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 10),
          const SkeletonLine(height: 13),
          const SizedBox(height: 6),
          const SkeletonLine(width: 220, height: 13),
        ],
      ),
    );
  }
}
