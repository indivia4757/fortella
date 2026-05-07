// Fortella Observatory — shared visual language.
//
// One import brings in: starfield background, glass card, arc gauge,
// mono label, serif headline, whisper card, pill button, nav icon button.
// Every screen reuses these so the redesign stays coherent.

import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';

// =============================================================================
// STARFIELD — subtle constellation texture behind every screen
// =============================================================================

class StarfieldBackground extends StatelessWidget {
  final Widget child;
  final bool withGlow;
  const StarfieldBackground({super.key, required this.child, this.withGlow = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.backgroundGradient,
        ),
      ),
      child: Stack(
        children: [
          if (withGlow) ...[
            Positioned(
              top: -120, left: -80,
              child: _GlowBlob(color: AppColors.lavender.withValues(alpha: 0.08), size: 360),
            ),
            Positioned(
              top: 200, right: -100,
              child: _GlowBlob(color: AppColors.gold.withValues(alpha: 0.06), size: 320),
            ),
          ],
          Positioned.fill(
            child: CustomPaint(painter: _StarfieldPainter()),
            ),
          child,
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}

class _StarfieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rand = math.Random(42);
    final paint = Paint();
    for (int i = 0; i < 42; i++) {
      final x = rand.nextDouble() * size.width;
      final y = rand.nextDouble() * size.height;
      final r = rand.nextDouble() * 1.2 + 0.3;
      final kind = rand.nextInt(3);
      Color c;
      if (kind == 0) {
        c = AppColors.gold.withValues(alpha: rand.nextDouble() * 0.5 + 0.2);
      } else if (kind == 1) {
        c = AppColors.textPrimary.withValues(alpha: rand.nextDouble() * 0.35 + 0.1);
      } else {
        c = AppColors.lavender.withValues(alpha: rand.nextDouble() * 0.35 + 0.15);
      }
      paint.color = c;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarfieldPainter oldDelegate) => false;
}

// =============================================================================
// MONO LABEL — editorial section marker
// e.g.  "· TODAY · THE WANING MOON ·"
// =============================================================================

class MonoLabel extends StatelessWidget {
  final String text;
  final Color? color;
  final double size;
  final double letterSpacing;
  final bool centered;
  const MonoLabel(
    this.text, {
    super.key,
    this.color,
    this.size = 10,
    this.letterSpacing = 3.0,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: centered ? TextAlign.center : null,
      style: AppTypography.monoLabel(
        size: size,
        color: color ?? AppColors.gold,
        letterSpacing: letterSpacing,
      ),
    );
  }
}

// =============================================================================
// SERIF HEADLINE — with optional italic accent span
// =============================================================================

class SerifHeadline extends StatelessWidget {
  final String text;
  final String? italicAccent;
  final double size;
  final Color? color;
  final Color? accentColor;
  final TextAlign? align;

  /// Optional text that comes BEFORE the italicAccent on a separate line.
  const SerifHeadline({
    super.key,
    required this.text,
    this.italicAccent,
    this.size = 28,
    this.color,
    this.accentColor,
    this.align,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppTypography.serifHeadline(size: size, color: color ?? AppColors.textPrimary);
    final accStyle = AppTypography.serifHeadline(
      size: size,
      color: accentColor ?? AppColors.gold,
      italic: true,
    );
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: text, style: baseStyle),
          if (italicAccent != null) TextSpan(text: italicAccent, style: accStyle),
        ],
      ),
      textAlign: align,
    );
  }
}

// =============================================================================
// GLASS CARD — glassmorphism container with optional gold edge / glow
// =============================================================================

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool gold;
  final Color? accent;
  final VoidCallback? onTap;
  final Alignment glowAlign;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 20,
    this.gold = false,
    this.accent,
    this.onTap,
    this.glowAlign = Alignment.topLeft,
  });

  @override
  Widget build(BuildContext context) {
    final edge = gold ? AppColors.goldLine : AppColors.hair;
    final glow = accent ?? (gold ? AppColors.gold : AppColors.lavender);

    final inner = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: glowAlign,
          end: Alignment.bottomRight,
          colors: [
            glow.withValues(alpha: gold ? 0.07 : 0.03),
            Colors.transparent,
          ],
        ),
        color: AppColors.textPrimary.withValues(alpha: 0.02),
        border: Border.all(color: edge, width: 1),
      ),
      child: child,
    );

    if (onTap == null) return inner;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        splashColor: AppColors.goldSoft,
        highlightColor: Colors.transparent,
        child: inner,
      ),
    );
  }
}

// =============================================================================
// NAV ICON BUTTON — small 34px round icon button (top-bar style)
// =============================================================================

class NavIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? iconColor;
  final double size;
  const NavIconButton({super.key, required this.icon, this.onTap, this.iconColor, this.size = 34});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.minTapTarget,
      height: AppSizes.minTapTarget,
      child: Center(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.textPrimary.withValues(alpha: 0.04),
                border: Border.all(color: AppColors.hair, width: 1),
              ),
              child: Icon(icon, color: iconColor ?? AppColors.textPrimary, size: 16),
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// OBSERVATORY APP BAR — cinematic header bar
// =============================================================================

class ObservatoryAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;
  final IconData? trailingIcon;
  final VoidCallback? onTrailingTap;
  final bool showBack;

  const ObservatoryAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
    this.trailingIcon,
    this.onTrailingTap,
    this.showBack = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              SizedBox(
                width: AppSizes.minTapTarget,
                child: showBack
                    ? NavIconButton(icon: Icons.arrow_back, onTap: onBack ?? () => Navigator.maybePop(context))
                    : null,
              ),
              Expanded(
                child: Center(child: MonoLabel(title, color: AppColors.textTertiary)),
              ),
              SizedBox(
                width: AppSizes.minTapTarget,
                child: trailing ??
                    (trailingIcon != null
                        ? NavIconButton(icon: trailingIcon!, onTap: onTrailingTap)
                        : null),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// PILL BUTTON — gold-gradient primary button with inner highlight + glow
// =============================================================================

class PillButton extends StatefulWidget {
  final String label;
  final IconData? trailingIcon;
  final IconData? leadingIcon;
  final VoidCallback? onTap;
  final bool ghost;
  final bool small;
  final Color? ghostBorder;
  final Color? ghostText;

  const PillButton({
    super.key,
    required this.label,
    this.trailingIcon,
    this.leadingIcon,
    this.onTap,
    this.ghost = false,
    this.small = false,
    this.ghostBorder,
    this.ghostText,
  });

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final height = widget.small ? 44.0 : 52.0;
    final label = Text(
      widget.label,
      style: AppTypography.sans(
        size: widget.small ? 13 : 14,
        weight: FontWeight.w600,
        color: widget.ghost ? (widget.ghostText ?? AppColors.textPrimary) : AppColors.textOnPrimary,
        height: 1.0,
        letterSpacing: 0.2,
      ),
    );

    final content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.leadingIcon != null) ...[
          Icon(widget.leadingIcon, size: 16, color: widget.ghost ? AppColors.gold : AppColors.textOnPrimary),
          const SizedBox(width: 8),
        ],
        label,
        if (widget.trailingIcon != null) ...[
          const SizedBox(width: 8),
          Icon(widget.trailingIcon, size: 16, color: widget.ghost ? AppColors.gold : AppColors.textOnPrimary),
        ],
      ],
    );

    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(height / 2),
          gradient: widget.ghost
              ? null
              : const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: AppColors.goldGradient,
                ),
          color: widget.ghost ? Colors.transparent : null,
          border: Border.all(
            color: widget.ghost
                ? (widget.ghostBorder ?? AppColors.hairGold)
                : AppColors.goldDeep,
            width: 1,
          ),
          boxShadow: widget.ghost
              ? null
              : [
                  BoxShadow(
                    color: AppColors.goldGlow,
                    blurRadius: _down ? 10 : 24,
                    offset: Offset(0, _down ? 4 : 10),
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: content,
      ),
    );
  }
}

// =============================================================================
// ARC GAUGE — elegant score arc (0-100), gold gradient
// =============================================================================

class ArcGauge extends StatelessWidget {
  final double value; // 0..100
  final String? label; // small mono under number
  final double size;
  final List<Color>? colors;
  final Color? numberColor;
  final String? centerText; // overrides number

  const ArcGauge({
    super.key,
    required this.value,
    this.label,
    this.size = 180,
    this.colors,
    this.numberColor,
    this.centerText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.78,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _ArcPainter(
                value: value.clamp(0, 100),
                colors: colors ?? AppColors.goldGradient,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: size * 0.1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  centerText ?? value.toStringAsFixed(0),
                  style: AppTypography.serifDisplay(
                    size: size * 0.3,
                    color: numberColor ?? AppColors.gold,
                  ).copyWith(height: 1),
                ),
                if (label != null) ...[
                  const SizedBox(height: 6),
                  MonoLabel(label!, color: AppColors.textTertiary),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double value;
  final List<Color> colors;
  _ArcPainter({required this.value, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.86);
    final radius = math.min(size.width, size.height) * 0.42;

    const startAngle = math.pi;
    const sweepTotal = math.pi;

    final bg = Paint()
      ..color = AppColors.textPrimary.withValues(alpha: 0.08)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, startAngle, sweepTotal, false, bg);

    final grad = SweepGradient(
      center: Alignment.center,
      startAngle: 0,
      endAngle: math.pi * 2,
      colors: [colors.last, colors.first, colors.first],
      stops: const [0.0, 0.5, 1.0],
    );
    final arc = Paint()
      ..shader = grad.createShader(rect)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final sweep = sweepTotal * (value / 100);
    canvas.drawArc(rect, startAngle, sweep, false, arc);

    // end dot
    final endAngle = startAngle + sweep;
    final endPt = Offset(
      center.dx + radius * math.cos(endAngle),
      center.dy + radius * math.sin(endAngle),
    );
    final dot = Paint()..color = colors.first;
    canvas.drawCircle(endPt, 4, dot);
    canvas.drawCircle(endPt, 6, Paint()
      ..color = colors.first.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter oldDelegate) =>
      oldDelegate.value != value || oldDelegate.colors != colors;
}

// =============================================================================
// WHISPER CARD — the signature today's-whisper hero
// =============================================================================

class WhisperCard extends StatelessWidget {
  final String quote;
  final String signature;
  final String labelText;
  final VoidCallback? onExpand;
  final String? expandText;

  const WhisperCard({
    super.key,
    required this.quote,
    this.signature = '— the moon, waxing',
    this.labelText = '· 오늘의 속삭임 ·',
    this.onExpand,
    this.expandText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: BoxDecoration(
        borderRadius: AppRadius.xxlAll,
        gradient: RadialGradient(
          center: const Alignment(-0.4, -0.6),
          radius: 1.2,
          colors: [
            AppColors.gold.withValues(alpha: 0.12),
            AppColors.ink.withValues(alpha: 0.8),
          ],
        ),
        border: Border.all(color: AppColors.goldLine, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withValues(alpha: 0.10),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MonoLabel(labelText),
              Icon(Icons.nightlight_round, size: 14, color: AppColors.gold.withValues(alpha: 0.6)),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            quote,
            style: AppTypography.serifHeadline(
              size: 20,
              italic: true,
              color: AppColors.textPrimary,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 1,
            color: AppColors.hairGold,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                signature,
                style: AppTypography.serifBody(size: 12, color: AppColors.gold),
              ),
              if (onExpand != null)
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onExpand,
                    borderRadius: AppRadius.smAll,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          MonoLabel(expandText ?? '더 읽기', size: 9, letterSpacing: 2.4),
                          const SizedBox(width: 4),
                          const Icon(Icons.north_east, size: 11, color: AppColors.gold),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// ACTION ROW — the list item used on Home ("손을 읽다")
// =============================================================================

class ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback? onTap;

  const ActionRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: AppRadius.lgAll,
        onTap: onTap,
        splashColor: accent.withValues(alpha: 0.08),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          decoration: BoxDecoration(
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.hair, width: 1),
            color: AppColors.textPrimary.withValues(alpha: 0.02),
          ),
          child: Row(
            children: [
              _AccentIcon(icon: icon, accent: accent),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTypography.serifTitle(size: 18)),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTypography.serifBody(size: 11, color: AppColors.textTertiary),
                    ),
                  ],
                ),
              ),
              Icon(Icons.north_east, size: 14, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccentIcon extends StatelessWidget {
  final IconData icon;
  final Color accent;
  const _AccentIcon({required this.icon, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent.withValues(alpha: 0.15),
        border: Border.all(color: accent.withValues(alpha: 0.3), width: 1),
      ),
      child: Icon(icon, color: accent, size: 17),
    );
  }
}

// =============================================================================
// FEATURE ROW — used on Readings Hub. Icon · name · description · credit chip
// =============================================================================

class FeatureRow extends StatelessWidget {
  final IconData icon;
  final String name;
  final String description;
  final Color accent;
  final int? credits; // null = free
  final VoidCallback? onTap;

  const FeatureRow({
    super.key,
    required this.icon,
    required this.name,
    required this.description,
    required this.accent,
    required this.credits,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final chip = credits == null
        ? CreditChip.free()
        : CreditChip(credits: credits!);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.hair, width: 1)),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: 0.12),
                  border: Border.all(color: accent.withValues(alpha: 0.25), width: 1),
                ),
                child: Icon(icon, color: accent, size: 15),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTypography.serifTitle(size: 17)),
                    const SizedBox(height: 2),
                    Text(description, style: AppTypography.serifBody(size: 11, color: AppColors.textTertiary)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              chip,
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// CREDIT CHIP — mono chip showing cost ("1", "2", "free")
// =============================================================================

class CreditChip extends StatelessWidget {
  final int credits;
  final bool freeLabel;
  const CreditChip({super.key, required this.credits}) : freeLabel = false;
  const CreditChip.free({super.key}) : credits = 0, freeLabel = true;

  @override
  Widget build(BuildContext context) {
    final color = freeLabel ? AppColors.sage : AppColors.gold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: AppRadius.smAll,
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        color: color.withValues(alpha: 0.05),
      ),
      child: Text(
        freeLabel ? 'free' : '$credits',
        style: AppTypography.mono(size: 9, color: color, letterSpacing: 1.5),
      ),
    );
  }
}

// =============================================================================
// DOTTED DIVIDER
// =============================================================================

class DottedDivider extends StatelessWidget {
  final Color? color;
  final double height;
  const DottedDivider({super.key, this.color, this.height = 1});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const dashWidth = 3.0;
        const dashGap = 3.0;
        final count = (constraints.maxWidth / (dashWidth + dashGap)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            count,
            (_) => SizedBox(
              width: dashWidth,
              height: height,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color ?? AppColors.hairGold),
              ),
            ),
          ),
        );
      },
    );
  }
}

// =============================================================================
// GOLD HAIRLINE — thin gold horizontal rule
// =============================================================================

class GoldHairline extends StatelessWidget {
  final double height;
  final double? width;
  const GoldHairline({super.key, this.height = 1, this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.gold.withValues(alpha: 0),
            AppColors.gold.withValues(alpha: 0.3),
            AppColors.gold.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// CREST — small circular "seal" used for logo/welcome
// =============================================================================

class Crest extends StatelessWidget {
  final double size;
  final IconData icon;
  const Crest({super.key, this.size = 54, this.icon = Icons.star});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.goldLine, width: 1),
              gradient: RadialGradient(
                center: const Alignment(-0.5, -0.5),
                radius: 1.0,
                colors: [
                  AppColors.gold.withValues(alpha: 0.25),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.3),
                    width: 1,
                    style: BorderStyle.solid,
                  ),
                ),
              ),
            ),
          ),
          Center(child: Icon(icon, size: size * 0.4, color: AppColors.gold)),
        ],
      ),
    );
  }
}
