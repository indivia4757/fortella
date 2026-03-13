import 'dart:math';
import 'package:flutter/material.dart';

/// 별 파티클 배경 효과
/// 작은 별(1-3px)이 느리게 이동하며 깜빡이는 신비로운 배경
class StarParticleBackground extends StatefulWidget {
  final Widget? child;
  final int starCount;
  final Color starColor;

  const StarParticleBackground({
    super.key,
    this.child,
    this.starCount = 40,
    this.starColor = const Color(0xFFFFFFFF),
  });

  @override
  State<StarParticleBackground> createState() =>
      _StarParticleBackgroundState();
}

class _StarParticleBackgroundState extends State<StarParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Star> _stars;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    _stars = List.generate(widget.starCount, (_) => _createStar());
  }

  _Star _createStar() {
    return _Star(
      x: _random.nextDouble(),
      y: _random.nextDouble(),
      size: _random.nextDouble() * 2 + 1, // 1-3px
      speed: _random.nextDouble() * 0.3 + 0.1, // 느린 이동
      baseOpacity: _random.nextDouble() * 0.4 + 0.2, // 0.2-0.6
      twinklePhase: _random.nextDouble() * 3.14159 * 2, // 랜덤 시작 위상
      twinkleSpeed: _random.nextDouble() * 2 + 1, // 깜빡임 속도
      driftAngle: _random.nextDouble() * 3.14159 * 2, // 이동 방향
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (widget.child != null) widget.child!,
        IgnorePointer(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _StarPainter(
                  stars: _stars,
                  starColor: widget.starColor,
                  time: DateTime.now().millisecondsSinceEpoch / 1000.0,
                ),
                size: Size.infinite,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Star {
  double x;
  double y;
  final double size;
  final double speed;
  final double baseOpacity;
  final double twinklePhase;
  final double twinkleSpeed;
  final double driftAngle;

  _Star({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.baseOpacity,
    required this.twinklePhase,
    required this.twinkleSpeed,
    required this.driftAngle,
  });
}

class _StarPainter extends CustomPainter {
  final List<_Star> stars;
  final Color starColor;
  final double time;

  _StarPainter({
    required this.stars,
    required this.starColor,
    required this.time,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (final star in stars) {
      // 느린 드리프트 이동
      star.x += cos(star.driftAngle) * 0.00005 * star.speed;
      star.y += sin(star.driftAngle) * 0.00005 * star.speed;

      // 화면 밖 나가면 반대편에서 재등장
      if (star.x > 1.05) star.x = -0.05;
      if (star.x < -0.05) star.x = 1.05;
      if (star.y > 1.05) star.y = -0.05;
      if (star.y < -0.05) star.y = 1.05;

      // 깜빡임 효과 (사인파)
      final twinkle = sin(time * star.twinkleSpeed + star.twinklePhase);
      final opacity = (star.baseOpacity + twinkle * 0.2).clamp(0.05, 0.7);

      paint.color = starColor.withValues(alpha: opacity);

      final dx = star.x * size.width;
      final dy = star.y * size.height;

      canvas.drawCircle(Offset(dx, dy), star.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) => true;
}
