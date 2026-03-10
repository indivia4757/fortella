import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../services/image_service.dart';
import '../services/chatgpt_service.dart';
import '../services/language_service.dart';
import '../services/ad_service.dart';
import '../services/report_service.dart';
import '../services/user_profile_service.dart';
import '../config/app_colors.dart';
import '../config/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/common_states.dart';
import '../models/fortune_result.dart';
import '../models/report_history.dart';
import '../services/report_history_service.dart';
import '../services/feature_usage_service.dart';
import '../widgets/fortune_result_view.dart';

class CoupleCompatibilityScreen extends StatefulWidget {
  const CoupleCompatibilityScreen({super.key});

  @override
  State<CoupleCompatibilityScreen> createState() => _CoupleCompatibilityScreenState();
}

class _CoupleCompatibilityScreenState extends State<CoupleCompatibilityScreen> {
  // 손금 분석용 - 각 사람별 양손
  File? _person1LeftHand;
  File? _person1RightHand;
  File? _person2LeftHand;
  File? _person2RightHand;

  FortuneResult? _compatibilityResult;
  bool _isLoading = false;
  final ScrollController _scrollController = ScrollController();
  final AdService _adService = AdService();

  @override
  void initState() {
    super.initState();
    _adService.loadRewardedAd();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: AppDurations.slow,
          curve: Curves.easeInOut,
        );
      }
    });
  }


  Widget _buildHandCard(String title, File? image, VoidCallback onCamera, VoidCallback onGallery, AppLocalizations localizations) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (image == null) ...[
              Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: AppRadius.smAll,
                  border: Border.all(
                    color: AppColors.cardBorder,
                    style: BorderStyle.solid,
                  ),
                ),
                child: const Icon(
                  Icons.pan_tool,
                  size: 30,
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: 8),
              _buildSmallButton(localizations.camera, Icons.camera_alt, onCamera),
              const SizedBox(height: 4),
              _buildSmallButton(localizations.gallery, Icons.photo_library, onGallery),
            ] else ...[
              Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: AppRadius.smAll,
                ),
                child: Semantics(
                  label: title,
                  image: true,
                  child: ClipRRect(
                    borderRadius: AppRadius.smAll,
                    child: Image.file(
                      image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _buildSmallButton(localizations.retakePhoto, Icons.refresh, onCamera),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _pickHandImage(int person, bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;

    // 이미지 선택 방법을 묻는 다이얼로그 표시
    final imageSource = await _showImageSourceDialog(person, isLeftHand);
    if (imageSource == null) return;

    try {
      File? image;

      if (imageSource == 'profile') {
        // 프로필에서 이미지 가져오기
        final profileService = UserProfileService();
        final profile = profileService.currentProfile;

        if (profile != null) {
          final profileImage = isLeftHand ? profile.leftHandImage : profile.rightHandImage;

          if (profileImage != null && profileImage.existsSync()) {
            image = profileImage;
          } else {
            _showErrorDialog(localizations.noProfileImage(
              isLeftHand ? localizations.leftHand : localizations.rightHand
            ));
            return;
          }
        } else {
          _showErrorDialog(localizations.noProfileImage(
            isLeftHand ? localizations.leftHand : localizations.rightHand
          ));
          return;
        }
      } else {
        // 카메라 또는 갤러리에서 이미지 가져오기
        final picker = ImagePicker();
        final source = imageSource == 'camera' ? ImageSource.camera : ImageSource.gallery;
        final pickedFile = await picker.pickImage(
          source: source,
          imageQuality: 80,
        );

        if (pickedFile != null) {
          image = File(pickedFile.path);
        }
      }

      if (image != null) {
        setState(() {
          if (person == 1) {
            if (isLeftHand) {
              _person1LeftHand = image;
            } else {
              _person1RightHand = image;
            }
          } else {
            if (isLeftHand) {
              _person2LeftHand = image;
            } else {
              _person2RightHand = image;
            }
          }
          _compatibilityResult = null;
        });
      }
    } catch (e) {
      _showErrorDialog('${localizations.error}: $e');
    }
  }

  Future<String?> _showImageSourceDialog(int person, bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;
    final profileService = UserProfileService();
    final profile = profileService.currentProfile;

    // person == 1인 경우에만 프로필 이미지 옵션 표시
    final hasProfileImage = person == 1 && profile != null &&
      (isLeftHand ? profile.leftHandImage?.existsSync() : profile.rightHandImage?.existsSync()) == true;

    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.xlAll,
          ),
          titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
          title: Text(
            localizations.selectImageMethod,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          contentPadding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasProfileImage)
                _buildDialogOption(
                  icon: Icons.person,
                  title: localizations.useProfileImage,
                  onTap: () => Navigator.pop(context, 'profile'),
                ),
              _buildDialogOption(
                icon: Icons.camera_alt,
                title: localizations.takeFromCamera,
                onTap: () => Navigator.pop(context, 'camera'),
              ),
              _buildDialogOption(
                icon: Icons.photo_library,
                title: localizations.selectFromGallery,
                onTap: () => Navigator.pop(context, 'gallery'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDialogOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: AppColors.divider,
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.1),
                  borderRadius: AppRadius.smAll,
                ),
                child: Icon(
                  icon,
                  color: AppColors.accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textTertiary,
                size: 14,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickHandFromGallery(int person, bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;
    try {
      File? image = await ImageService.pickImageFromGallery();

      if (image != null) {
        setState(() {
          if (person == 1) {
            if (isLeftHand) {
              _person1LeftHand = image;
            } else {
              _person1RightHand = image;
            }
          } else {
            if (isLeftHand) {
              _person2LeftHand = image;
            } else {
              _person2RightHand = image;
            }
          }
          _compatibilityResult = null;
        });
      }
    } catch (e) {
      _showErrorDialog(localizations.imageSelectionError(e.toString()));
    }
  }


  Future<void> _analyzeCompatibility() async {
    if (!_canAnalyze()) return;

    await _showAdAndAnalyze(_performCompatibilityAnalysis);
  }

  Future<void> _showAdAndAnalyze(Function analysisFunction) async {
    final localizations = AppLocalizations.of(context)!;
    _adService.resetAdWatchedStatus();
    
    if (_adService.isRewardedAdReady) {
      await _adService.showRewardedAd(
        onAdWatched: () async {
          print(localizations.adWatchedAutoAnalysis);
          await analysisFunction();
        },
        onAdClosed: () {
          if (!_adService.wasAdWatched) {
            print(localizations.adNotWatchedMessage);
            _showAdSkippedMessage();
          }
        },
      );
    } else {
      print(localizations.adLoadingWaitMessage);
      _showAdLoadingMessage();
      // 광고 다시 로드 시도
      _adService.loadRewardedAd();
    }
  }

  void _showAdSkippedMessage() {
    if (!mounted) return;
    final localizations = AppLocalizations.of(context)!;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizations.adSkippedCompatibilityMessage,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.surfaceLight,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _showAdLoadingMessage() {
    if (!mounted) return;
    final localizations = AppLocalizations.of(context)!;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          localizations.adLoadingCompatibilityMessage,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.surfaceLight,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  bool _canAnalyze() {
    // 손금 분석의 경우 - 각 사람별로 최소 한 손은 있어야 함
    final person1HasHand = _person1LeftHand != null || _person1RightHand != null;
    final person2HasHand = _person2LeftHand != null || _person2RightHand != null;
    return person1HasHand && person2HasHand;
  }

  Future<void> _performCompatibilityAnalysis() async {
    setState(() {
      _isLoading = true;
    });

    _scrollToBottom();

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final currentLanguage = languageService.currentLocale.languageCode;

      // 손금 분석 - 각자 양손 종합 분석
      final person1LeftBase64 = _person1LeftHand != null ? await ImageService.convertToBase64(_person1LeftHand!) : null;
      final person1RightBase64 = _person1RightHand != null ? await ImageService.convertToBase64(_person1RightHand!) : null;
      final person2LeftBase64 = _person2LeftHand != null ? await ImageService.convertToBase64(_person2LeftHand!) : null;
      final person2RightBase64 = _person2RightHand != null ? await ImageService.convertToBase64(_person2RightHand!) : null;

      final result = await ChatGPTService.analyzeCoupleFullHandCompatibility(
        person1LeftHand: person1LeftBase64,
        person1RightHand: person1RightBase64,
        person2LeftHand: person2LeftBase64,
        person2RightHand: person2RightBase64,
        language: currentLanguage,
      );

      setState(() {
        _compatibilityResult = result;
        _isLoading = false;
      });
      _saveReport(result);
      // 분석 완료 후 즉시 새로운 광고 로드
      _adService.loadRewardedAd();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      final localizations = AppLocalizations.of(context)!;
      _showErrorDialog(localizations.compatibilityAnalysisError(e.toString()));
      
      // 오류 발생 시에도 새로운 광고 로드
      _adService.loadRewardedAd();
    }
  }

  void _saveReport(FortuneResult result) {
    context.read<ReportHistoryService>().save(
          type: ReportType.coupleCompatibility,
          result: result,
        );
    context.read<FeatureUsageService>().recordUsage(ReportType.coupleCompatibility);
  }

  void _showErrorDialog(String message) {
    final l10n = AppLocalizations.of(context)!;
    showAppErrorDialog(context, title: l10n.error, message: message, buttonText: l10n.ok);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.coupleCompatibilityAnalysis,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.surface,
              AppColors.surfaceLight,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildInstructionCard(),
                const SizedBox(height: 20),
                _buildPersonImageSection(),
                const SizedBox(height: 20),
                if (_canAnalyze())
                  _buildAnalyzeButton(),
                if (_isLoading) _buildLoadingWidget(),
                if (_compatibilityResult != null) _buildCompatibilityResult(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInstructionCard() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.pan_tool,
            size: 60,
            color: AppColors.accent,
          ),
          const SizedBox(height: 15),
          Text(
            localizations.couplePalmCompatibilityAnalysis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Consumer<LanguageService>(
            builder: (context, languageService, child) {
              final localizations = AppLocalizations.of(context)!;
              return Text(
                localizations.palmCompatibilityDescription,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              );
            },
          ),
        ],
      ),
    );
  }


  Widget _buildPersonImageSection() {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        final localizations = AppLocalizations.of(context)!;

        // 손금 분석 모드 - 각 사람별 양손
        return Column(
          children: [
            // 첫 번째 사람
            Container(
              width: double.infinity,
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
                    localizations.firstPerson,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: _buildHandCard(
                          localizations.leftHand,
                          _person1LeftHand,
                          () => _pickHandImage(1, true),
                          () => _pickHandFromGallery(1, true),
                          localizations,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildHandCard(
                          localizations.rightHand,
                          _person1RightHand,
                          () => _pickHandImage(1, false),
                          () => _pickHandFromGallery(1, false),
                          localizations,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // 두 번째 사람
            Container(
              width: double.infinity,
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
                    localizations.secondPerson,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: _buildHandCard(
                          localizations.leftHand,
                          _person2LeftHand,
                          () => _pickHandImage(2, true),
                          () => _pickHandFromGallery(2, true),
                          localizations,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildHandCard(
                          localizations.rightHand,
                          _person2RightHand,
                          () => _pickHandImage(2, false),
                          () => _pickHandFromGallery(2, false),
                          localizations,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }


  Widget _buildSmallButton(String text, IconData icon, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.minTapTarget,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 16),
        label: Text(text, style: const TextStyle(fontSize: 12)),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.textOnPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.smAll,
          ),
        ),
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xFFE74C3C)],
        ),
        borderRadius: AppRadius.lgAll,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.lgAll,
          onTap: _analyzeCompatibility,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.pan_tool,
                   color: AppColors.textOnPrimary, size: 24),
              const SizedBox(width: 10),
              Consumer<LanguageService>(
                builder: (context, languageService, child) {
                  final localizations = AppLocalizations.of(context)!;
                  return Text(
                    localizations.analyzePalmCompatibility,
                    style: const TextStyle(
                      color: AppColors.textOnPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    final localizations = AppLocalizations.of(context)!;
    return AppLoadingWidget(message: localizations.analyzingPalmCompatibility);
  }

  Widget _buildCompatibilityResult() {
    return Column(
      children: [
        FortuneResultView(
          result: _compatibilityResult!,
          onShare: _shareResult,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _copyResult(),
                icon: const Icon(Icons.copy, size: 18),
                label: Consumer<LanguageService>(
                  builder: (context, languageService, child) {
                    return Text(AppLocalizations.of(context)!.copyResult);
                  },
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.surfaceLight,
                  foregroundColor: AppColors.textOnPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.smAll,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _shareResult(),
                icon: const Icon(Icons.share, size: 18),
                label: Consumer<LanguageService>(
                  builder: (context, languageService, child) {
                    return Text(AppLocalizations.of(context)!.shareResult);
                  },
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.textOnPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.smAll,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => _showReportDialog(),
            icon: const Icon(Icons.report, size: 18),
            label: Consumer<LanguageService>(
              builder: (context, languageService, child) {
                return Text(AppLocalizations.of(context)!.reportContent);
              },
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade700,
              foregroundColor: AppColors.textOnPrimary,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.smAll,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // 결과 복사 기능
  Future<void> _copyResult() async {
    if (_compatibilityResult != null) {
      try {
        final localizations = AppLocalizations.of(context)!;
        final title = localizations.palmCompatibilityAnalysisResult;
        final fullResult = '$title\n\n${_compatibilityResult!.toShareText()}';
        
        await Clipboard.setData(ClipboardData(text: fullResult));
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                localizations.copiedToClipboard,
                style: const TextStyle(color: AppColors.textPrimary),
              ),
              backgroundColor: AppColors.surfaceLight,
              duration: const Duration(seconds: 2),
              action: SnackBarAction(
                label: localizations.ok,
                textColor: AppColors.accent,
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                },
              ),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          _showErrorDialog('복사 실패: $e');
        }
      }
    }
  }

  // 결과 공유 기능
  Future<void> _shareResult() async {
    if (_compatibilityResult != null) {
      try {
        final localizations = AppLocalizations.of(context)!;
        final title = localizations.palmCompatibilityAnalysisResult;
        final shareTitle = localizations.shareTitle;
        final fullResult = '$shareTitle\n\n$title\n\n${_compatibilityResult!.toShareText()}\n\n--- Fortella ---';
        
        await Share.share(
          fullResult,
          subject: shareTitle,
        );
      } catch (e) {
        if (mounted) {
          _showErrorDialog('공유 실패: $e');
        }
      }
    }
  }

  // 신고 다이얼로그 표시
  void _showReportDialog() {
    final TextEditingController reasonController = TextEditingController();
    final localizations = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          localizations.reportTitle,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.reportDescription,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 4,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: localizations.reportReasonHint,
                hintStyle: const TextStyle(color: AppColors.textTertiary),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius: AppRadius.smAll,
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppRadius.smAll,
                  borderSide: const BorderSide(color: AppColors.accent),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              localizations.cancel,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () async {
              final reason = reasonController.text.trim();
              if (reason.isNotEmpty) {
                Navigator.pop(context);
                await _submitReport(reason);
              }
            },
            child: Text(
              localizations.submit,
              style: const TextStyle(color: AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }

  // 신고 제출 처리
  Future<void> _submitReport(String reason) async {
    try {
      // 로딩 표시
      final localizations = AppLocalizations.of(context)!;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          backgroundColor: AppColors.surface,
          content: Row(
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
              ),
              const SizedBox(width: 16),
              Text(
                localizations.reportProcessing,
                style: const TextStyle(color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
      );

      // 신고 내용과 함께 제출
      final success = await ReportService.submitReport(reason, _compatibilityResult?.toShareText() ?? '');
      
      // 로딩 다이얼로그 닫기
      if (mounted) {
        Navigator.pop(context);
      }

      // 결과 표시
      if (success) {
        if (mounted) {
          final localizations = AppLocalizations.of(context)!;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                localizations.reportSubmitted,
                style: const TextStyle(color: AppColors.textPrimary),
              ),
              backgroundColor: AppColors.surfaceLight,
              duration: const Duration(seconds: 3),
              action: SnackBarAction(
                label: localizations.ok,
                textColor: AppColors.accent,
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                },
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          final localizations = AppLocalizations.of(context)!;
          _showErrorDialog(localizations.reportError('{error}')
              .replaceFirst('{error}', '알 수 없는 오류가 발생했습니다.'));
        }
      }
    } catch (e) {
      // 로딩 다이얼로그 닫기
      if (mounted) {
        Navigator.pop(context);
        final localizations = AppLocalizations.of(context)!;
        _showErrorDialog(localizations.reportError('{error}')
            .replaceFirst('{error}', e.toString()));
      }
    }
  }
}
