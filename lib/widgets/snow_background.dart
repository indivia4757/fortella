import 'dart:math';
import 'package:flutter/material.dart';

class SnowBackground extends StatefulWidget {
  final Widget? child;
  final int snowCount;
  final Color snowColor;

  const SnowBackground({
    super.key,
    this.child,
    this.snowCount = 100,
    this.snowColor = const Color(0xFFFFFFFF),
  });

  @override
  State<SnowBackground> createState() => _SnowBackgroundState();
}

class _SnowBackgroundState extends State<SnowBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Snowflake> _snowflakes;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    _snowflakes = List.generate(widget.snowCount, (index) => _createSnowflake());
  }

  _Snowflake _createSnowflake({bool startAtTop = false}) {
    final double size = _random.nextDouble() * 3 + 2; // Size between 2 and 5
    final double speed = _random.nextDouble() * 1.5 + 0.5; // Speed factor
    return _Snowflake(
      x: _random.nextDouble(), // 0.0 to 1.0
      y: startAtTop ? -0.1 : _random.nextDouble(), // Start above or random
      size: size,
      speed: speed,
      opacity: _random.nextDouble() * 0.5 + 0.3, // 0.3 to 0.8
      swayOffset: _random.nextDouble() * 2 * pi, // Random start phase
      swaySpeed: _random.nextDouble() * 2 + 1,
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
                painter: _SnowPainter(
                  snowflakes: _snowflakes,
                  controllerValue: _controller.value,
                  random: _random,
                  snowColor: widget.snowColor,
                  onSnowflakeOffScreen: (index) {
                    // Reset snowflake when it goes off screen
                    _snowflakes[index] = _createSnowflake(startAtTop: true);
                  },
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

class _Snowflake {
  double x;
  double y;
  final double size;
  final double speed;
  final double opacity;
  final double swayOffset;
  final double swaySpeed;

  _Snowflake({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.opacity,
    required this.swayOffset,
    required this.swaySpeed,
  });
}

class _SnowPainter extends CustomPainter {
  final List<_Snowflake> snowflakes;
  final double controllerValue;
  final Random random;
  final Color snowColor;
  final Function(int) onSnowflakeOffScreen;

  // We need a time delta to move smoothly. 
  // Since we don't have exact delta time from AnimationController easily without Ticker,
  // we'll approximate or just move based on frame calls. 
  // Better approach for smooth animation independent of frame rate is using Ticker directly,
  // but for simple background, moving per paint call with small fixed step is often acceptable 
  // or using the controller's value change if we weren't repeating 0-1.
  // However, `repeat` gives us 0->1. We can just update positions in the painter? 
  // No, painter should be stateless ideally. 
  // Let's update positions in the painter for simplicity of this snippet, 
  // knowing it's tied to refresh rate.
  
  _SnowPainter({
    required this.snowflakes,
    required this.controllerValue,
    required this.random,
    required this.snowColor,
    required this.onSnowflakeOffScreen,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < snowflakes.length; i++) {
      var flake = snowflakes[i];

      // Update position
      // Move down
      flake.y += 0.002 * flake.speed;
      
      // Sway horizontally
      // We use a sine wave based on Y position or a time factor to simulate wind/sway
      // Here we just modify X slightly based on a sine function of Y and sway params
      double sway = sin(flake.y * 10 + flake.swayOffset) * 0.001 * flake.swaySpeed;
      flake.x += sway;

      // Draw
      paint.color = snowColor.withValues(alpha: flake.opacity);
      
      // Convert normalized coordinates to screen coordinates
      double dx = flake.x * size.width;
      double dy = flake.y * size.height;

      canvas.drawCircle(Offset(dx, dy), flake.size, paint);

      // Check bounds
      if (flake.y > 1.1) {
        onSnowflakeOffScreen(i);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SnowPainter oldDelegate) {
    return true; // Always repaint for animation
  }
}
