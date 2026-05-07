import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/observatory.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: ObservatoryAppBar(
        title: '· ${l10n.privacyPolicy.toLowerCase()} ·',
      ),
      body: StarfieldBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppResponsive.horizontalPadding(context),
              16,
              AppResponsive.horizontalPadding(context),
              48,
            ),
            child: Text(
              l10n.privacyPolicyContent,
              style: AppTypography.sans(
                size: 14,
                color: AppColors.textSecondary,
                height: 1.75,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
