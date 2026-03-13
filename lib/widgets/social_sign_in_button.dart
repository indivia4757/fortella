import 'package:flutter/material.dart';
import '../config/app_theme.dart';

/// Apple/Google 스타일 로그인 버튼 재사용 위젯
class SocialSignInButton extends StatelessWidget {
  final SocialProvider provider;
  final VoidCallback onPressed;
  final bool isLoading;

  const SocialSignInButton({
    super.key,
    required this.provider,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isApple = provider == SocialProvider.apple;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isApple ? Colors.black : Colors.white,
          foregroundColor: isApple ? Colors.white : Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.lgAll,
            side: isApple
                ? BorderSide.none
                : const BorderSide(color: Color(0xFFDADCE0)),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: isApple ? Colors.white : Colors.black54,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIcon(isApple),
                  const SizedBox(width: 12),
                  Text(
                    provider.label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isApple ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildIcon(bool isApple) {
    if (isApple) {
      return const Icon(Icons.apple, size: 24, color: Colors.white);
    }
    // Google "G" logo
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

enum SocialProvider {
  apple,
  google;

  String get label {
    switch (this) {
      case SocialProvider.apple:
        return 'Sign in with Apple';
      case SocialProvider.google:
        return 'Sign in with Google';
    }
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Simplified Google "G" - draw colored arcs
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.35
      ..strokeCap = StrokeCap.butt;

    final rect = Rect.fromCircle(center: center, radius: radius * 0.65);

    // Blue arc (top-right)
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, -0.5, 1.8, false, paint);

    // Green arc (bottom-right)
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, 1.3, 1.0, false, paint);

    // Yellow arc (bottom-left)
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, 2.3, 0.8, false, paint);

    // Red arc (top-left)
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, 3.1, 0.9, false, paint);

    // Horizontal line for "G"
    final linePaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..strokeWidth = radius * 0.35
      ..strokeCap = StrokeCap.butt;
    canvas.drawLine(
      Offset(center.dx, center.dy),
      Offset(center.dx + radius * 0.6, center.dy),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
