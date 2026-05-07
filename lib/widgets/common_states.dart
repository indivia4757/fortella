import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import 'observatory.dart';

/// Observatory loading — cream pulse ring with Fraunces serif caption
class AppLoadingWidget extends StatefulWidget {
  final String message;
  final String? subMessage;

  const AppLoadingWidget({
    super.key,
    required this.message,
    this.subMessage,
  });

  @override
  State<AppLoadingWidget> createState() => _AppLoadingWidgetState();
}

class _AppLoadingWidgetState extends State<AppLoadingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      gold: true,
      padding: const EdgeInsets.all(36),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _ctrl,
            builder: (_, __) {
              return SizedBox(
                width: 56, height: 56,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // outer ring
                    SizedBox(
                      width: 56, height: 56,
                      child: CircularProgressIndicator(
                        value: null,
                        strokeWidth: 1,
                        valueColor: AlwaysStoppedAnimation(AppColors.goldLine),
                      ),
                    ),
                    // inner glow dot
                    Container(
                      width: 12, height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.gold,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.goldGlow,
                            blurRadius: 16 + 8 * _ctrl.value,
                            spreadRadius: 2 * _ctrl.value,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            widget.message,
            style: AppTypography.serifTitle(size: 18),
            textAlign: TextAlign.center,
          ),
          if (widget.subMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              widget.subMessage!,
              style: AppTypography.serifBody(
                size: 12, color: AppColors.gold, italic: true,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// Step-by-step loading — editorial style with mono step numbers
class StepLoadingWidget extends StatefulWidget {
  final List<String> steps;
  final String? subMessage;

  const StepLoadingWidget({super.key, required this.steps, this.subMessage});

  @override
  State<StepLoadingWidget> createState() => _StepLoadingWidgetState();
}

class _StepLoadingWidgetState extends State<StepLoadingWidget>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _startStepCycle();
  }

  void _startStepCycle() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _currentStep < widget.steps.length - 1) {
        setState(() => _currentStep++);
        _startStepCycle();
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      gold: true,
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          // pulsing crest
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Transform.scale(
                scale: 1.0 + (_pulseController.value * 0.06),
                child: child,
              );
            },
            child: const Crest(size: 64, icon: Icons.auto_awesome),
          ),
          const SizedBox(height: 28),
          // steps
          ...List.generate(widget.steps.length, (index) {
            final isActive = index == _currentStep;
            final isDone = index < _currentStep;
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: AppDurations.normal,
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      color: isDone
                          ? AppColors.gold
                          : isActive
                              ? AppColors.goldSoft
                              : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDone
                            ? AppColors.gold
                            : isActive
                                ? AppColors.goldLine
                                : AppColors.hair,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: isDone
                          ? const Icon(Icons.check, color: AppColors.midnight, size: 14)
                          : isActive
                              ? const SizedBox(
                                  width: 10, height: 10,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1,
                                    valueColor: AlwaysStoppedAnimation(AppColors.gold),
                                  ),
                                )
                              : Text(
                                  '${index + 1}',
                                  style: AppTypography.mono(
                                    size: 10,
                                    color: AppColors.textTertiary,
                                    letterSpacing: 0,
                                  ),
                                ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: AnimatedDefaultTextStyle(
                      duration: AppDurations.normal,
                      style: AppTypography.serifTitle(
                        size: 15,
                        color: isDone
                            ? AppColors.textTertiary
                            : isActive
                                ? AppColors.textPrimary
                                : AppColors.textMuted,
                        italic: isActive,
                      ),
                      child: Text(widget.steps[index]),
                    ),
                  ),
                ],
              ),
            );
          }),
          if (widget.subMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              widget.subMessage!,
              style: AppTypography.serifBody(
                size: 12, color: AppColors.gold, italic: true,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// Profile-required screen — when a feature needs the user's profile
class AppProfileRequiredScreen extends StatelessWidget {
  final String appBarTitle;
  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  const AppProfileRequiredScreen({
    super.key,
    required this.appBarTitle,
    this.icon = Icons.auto_awesome,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: ObservatoryAppBar(title: '· ${appBarTitle.toLowerCase()} ·'),
      body: StarfieldBackground(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: GlassCard(
                gold: true,
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Crest(size: 64, icon: icon),
                    const SizedBox(height: 20),
                    Text(
                      title,
                      style: AppTypography.serifHeadline(size: 22),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      message,
                      style: AppTypography.serifBody(size: 14, color: AppColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 22),
                    PillButton(
                      label: actionLabel,
                      trailingIcon: Icons.arrow_forward,
                      onTap: onAction,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Error dialog — gold-edged, serif title
Future<void> showAppErrorDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String buttonText,
}) {
  return showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.ink,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.xlAll,
        side: BorderSide(color: AppColors.hairGold, width: 1),
      ),
      titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      title: Text(title, style: AppTypography.serifTitle(size: 20)),
      content: Text(
        message,
        style: AppTypography.serifBody(size: 14, color: AppColors.textSecondary),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.gold,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
          child: Text(
            buttonText,
            style: AppTypography.mono(
              size: 11,
              color: AppColors.gold,
              letterSpacing: 2.4,
            ),
          ),
        ),
      ],
    ),
  );
}
