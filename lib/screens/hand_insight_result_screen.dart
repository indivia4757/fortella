import 'dart:io';

import 'package:flutter/material.dart';

import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/hand_insight_models.dart';

class HandInsightResultScreen extends StatefulWidget {
  final File image;
  final HandSide side;

  const HandInsightResultScreen({
    super.key,
    required this.image,
    required this.side,
  });

  @override
  State<HandInsightResultScreen> createState() => _HandInsightResultScreenState();
}

class _HandInsightResultScreenState extends State<HandInsightResultScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final summaryCards = _buildSummaryCards(l10n);
    final lineContents = _buildLineContents(l10n);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          l10n.handInsightResultTitle,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.backgroundGradient,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.handInsightEducationNote,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.handInsightSummaryTitle,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => _buildSummaryCard(summaryCards[index]),
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemCount: summaryCards.length,
              ),
            ),
            const SizedBox(height: 20),
            // 손 이미지 표시
            ClipRRect(
              borderRadius: AppRadius.lgAll,
              child: Image.file(
                widget.image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.handInsightDetailTitle,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 12),
            ...lineContents.map((line) => _buildLineDetailCard(line)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(HandSummaryCard card) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            card.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            card.body,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLineDetailCard(HandLineContent line) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            line.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            line.summary,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          ...line.cards.map((card) => _buildInfoCard(card)),
        ],
      ),
    );
  }

  Widget _buildInfoCard(HandLineCard card) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            card.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            card.body,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  List<HandSummaryCard> _buildSummaryCards(AppLocalizations l10n) {
    return [
      HandSummaryCard(title: l10n.summaryCard1Title, body: l10n.summaryCard1Body),
      HandSummaryCard(title: l10n.summaryCard2Title, body: l10n.summaryCard2Body),
      HandSummaryCard(title: l10n.summaryCard3Title, body: l10n.summaryCard3Body),
      HandSummaryCard(title: l10n.summaryCard4Title, body: l10n.summaryCard4Body),
      HandSummaryCard(title: l10n.summaryCard5Title, body: l10n.summaryCard5Body),
    ];
  }

  List<HandLineContent> _buildLineContents(AppLocalizations l10n) {
    return [
      HandLineContent(
        type: HandLineType.life,
        title: l10n.lineLifeTitle,
        summary: l10n.lineLifeSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.lifeAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.lifeHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.lifePracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.head,
        title: l10n.lineHeadTitle,
        summary: l10n.lineHeadSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.headAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.headHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.headPracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.heart,
        title: l10n.lineHeartTitle,
        summary: l10n.lineHeartSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.heartAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.heartHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.heartPracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.fate,
        title: l10n.lineFateTitle,
        summary: l10n.lineFateSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.fateAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.fateHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.fatePracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.sun,
        title: l10n.lineSunTitle,
        summary: l10n.lineSunSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.sunAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.sunHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.sunPracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.health,
        title: l10n.lineHealthTitle,
        summary: l10n.lineHealthSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.healthAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.healthHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.healthPracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.marriage,
        title: l10n.lineMarriageTitle,
        summary: l10n.lineMarriageSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.marriageAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.marriageHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.marriagePracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.travel,
        title: l10n.lineTravelTitle,
        summary: l10n.lineTravelSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.travelAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.travelHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.travelPracticeBody),
        ],
      ),
      HandLineContent(
        type: HandLineType.intuition,
        title: l10n.lineIntuitionTitle,
        summary: l10n.lineIntuitionSummary,
        cards: [
          HandLineCard(title: l10n.lineCardAnatomyTitle, body: l10n.intuitionAnatomyBody),
          HandLineCard(title: l10n.lineCardHistoryTitle, body: l10n.intuitionHistoryBody),
          HandLineCard(title: l10n.lineCardPracticeTitle, body: l10n.intuitionPracticeBody),
        ],
      ),
    ];
  }
}
