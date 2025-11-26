import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/image_service.dart';
import '../services/chatgpt_service.dart';
import '../services/language_service.dart';
import '../services/ad_service.dart';
import '../services/report_service.dart';
import '../services/user_profile_service.dart';
import '../config/app_colors.dart';
import '../l10n/app_localizations.dart';

enum FortuneType { palm }

class FortuneScreen extends StatefulWidget {
  final FortuneType type;

  const FortuneScreen({super.key, required this.type});

  @override
  State<FortuneScreen> createState() => _FortuneScreenState();
}

class _FortuneScreenState extends State<FortuneScreen> {
  File? _selectedImage; // 관상 보기용
  File? _leftHandImage; // 왼손 이미지
  File? _rightHandImage; // 오른손 이미지
  String? _fortuneResult;
  bool _isLoading = false;
  DateTime? _analysisStartTime;
  int _estimatedSeconds = 0;
  final ScrollController _scrollController = ScrollController();
  final AdService _adService = AdService();
  // late final BannerAd _bannerAd;

  String _getTitle(AppLocalizations localizations) => localizations.palmReading;
  
  String _getInstruction(AppLocalizations localizations) => localizations.palmInstruction;

  String _getResultTitle(AppLocalizations localizations) {
    if (_leftHandImage != null && _rightHandImage != null) {
      return localizations.comprehensivePalmResult;
    } else if (_leftHandImage != null) {
      return localizations.leftHandResult;
    } else {
      return localizations.rightHandResult;
    }
  }

  @override
  void initState() {
    super.initState();
    // 전면 광고 미리 로드
    _adService.loadInterstitialAd();
    // 배너 광고 생성 및 로드 (임시 주석 처리)
    // _bannerAd = _adService.createBannerAd()..load();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    // _bannerAd.dispose();
    _adService.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  Future<void> _showAdAndAnalyze(Function analysisFunction) async {
    // 현재 광고 시청 상태 초기화
    _adService.resetAdWatchedStatus();
    
    // 광고가 준비되었으면 표시
    if (_adService.isInterstitialAdReady) {
      await _adService.showInterstitialAd(
        onAdWatched: () async {
          // 광고를 실제로 시청한 경우에만 자동으로 분석 시작
          final localizations = AppLocalizations.of(context)!;
          print(localizations.adWatchedAutoAnalysis);
          await analysisFunction();
        },
        onAdClosed: () {
          // 광고가 닫혔지만 시청하지 않은 경우 사용자가 직접 분석 버튼을 눌러야 함
          if (!_adService.wasAdWatched) {
            final localizations = AppLocalizations.of(context)!;
            print(localizations.adNotWatchedMessage);
            _showAdSkippedMessage();
          }
        },
      );
    } else {
      // 광고가 준비되지 않았으면 광고 로딩을 기다리고 다시 시도하도록 안내
      final localizations = AppLocalizations.of(context)!;
      print(localizations.adLoadingWaitMessage);
      _showAdLoadingMessage();
      // 광고 다시 로드 시도
      _adService.loadInterstitialAd();
    }
  }

  Future<bool> _onWillPop() async {
    if (!_isLoading) {
      return true; // 분석 중이 아니면 바로 뒤로가기
    }
    final localizations = AppLocalizations.of(context)!;

    // 분석 중이면 확인 팝업 표시
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          localizations.analysisInterrupted,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          localizations.analysisInterruptedMessage,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text(
              localizations.continueAnalysis,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: AppColors.accent.withValues(alpha: 0.1),
              side: const BorderSide(color: AppColors.accent, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              localizations.stopAndExit,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return PopScope(
      canPop: !_isLoading,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(
            _getTitle(localizations),
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: AppColors.surface,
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
                // 손금 보기 모드 - 왼손, 오른손 각각 촬영
                _buildInstructionCard(),
                const SizedBox(height: 20),
                _buildHandImageSection(),
                const SizedBox(height: 20),
                if (_leftHandImage != null || _rightHandImage != null)
                  _buildPalmAnalyzeButton(),
                if (_isLoading) ...[
                  const SizedBox(height: 12),
                  _buildLoadingWidget(localizations),
                ],
                if (_fortuneResult != null) ...[
                  const SizedBox(height: 12),
                  _buildFortuneResult(),
                ],
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildInstructionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(
            Icons.pan_tool,
            size: 60,
            color: AppColors.accent,
          ),
          const SizedBox(height: 15),
          Text(
            _getInstruction(AppLocalizations.of(context)!),
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            widget.type == FortuneType.palm
                ? AppLocalizations.of(context)!.palmAnalysisDescription
                : AppLocalizations.of(context)!.aiAnalysisDescription,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildHandImageSection() {
    return Column(
      children: [
        // 왼손 섹션
        _buildHandImageCard(
          AppLocalizations.of(context)!.leftHandLabel,
          AppLocalizations.of(context)!.leftHandDetail,
          _leftHandImage,
          () => _pickHandImage(true),
        ),
        const SizedBox(height: 15),
        // 오른손 섹션
        _buildHandImageCard(
          AppLocalizations.of(context)!.rightHandLabel,
          AppLocalizations.of(context)!.rightHandDetail,
          _rightHandImage,
          () => _pickHandImage(false),
        ),
      ],
    );
  }

  Widget _buildHandImageCard(String title, String subtitle, File? image, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (image != null)
                const Icon(
                  Icons.check_circle,
                  color: AppColors.accent,
                  size: 24,
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (image == null) ...[
            _buildPickerButton(
              AppLocalizations.of(context)!.takePhoto,
              Icons.camera_alt,
              onTap,
            ),
          ] else ...[
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 10),
            _buildPickerButton(
              AppLocalizations.of(context)!.retakePhoto,
              Icons.refresh,
              onTap,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPalmAnalyzeButton() {
    final localizations = AppLocalizations.of(context)!;
    String buttonText;
    if (_leftHandImage != null && _rightHandImage != null) {
      buttonText = localizations.analyzeComprehensivePalm;
    } else if (_leftHandImage != null) {
      buttonText = localizations.analyzeLeftHand;
    } else {
      buttonText = localizations.analyzeRightHand;
    }

    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.accent, AppColors.accentLight],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: _analyzePalmFortune,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.textOnPrimary, size: 24),
              const SizedBox(width: 10),
              Text(
                buttonText,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePickerButtons() {
    return Column(
      children: [
        _buildPickerButton(
          AppLocalizations.of(context)!.takeFromCamera,
          Icons.camera_alt,
          () => _pickImage(ImageSource.camera),
        ),
        const SizedBox(height: 15),
        _buildPickerButton(
          AppLocalizations.of(context)!.selectFromGallery,
          Icons.photo_library,
          () => _pickImage(ImageSource.gallery),
        ),
      ],
    );
  }

  Widget _buildPickerButton(String text, IconData icon, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.accent, AppColors.accentLight],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.textOnPrimary, size: 24),
              const SizedBox(width: 10),
              Text(
                text,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.file(
          _selectedImage!,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    return Row(
      children: [
        Expanded(
          child: _buildPickerButton(
            AppLocalizations.of(context)!.selectAgain,
            Icons.refresh,
            () {
              setState(() {
                _selectedImage = null;
                _fortuneResult = null;
              });
            },
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _buildPickerButton(
            AppLocalizations.of(context)!.analyzeFortune,
            Icons.auto_awesome,
            _analyzeFortune,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingWidget(AppLocalizations localizations) {
    return StreamBuilder(
      stream: Stream.periodic(const Duration(seconds: 1)),
      builder: (context, snapshot) {
        final elapsed = _analysisStartTime != null
            ? DateTime.now().difference(_analysisStartTime!).inSeconds
            : 0;
        final remaining = (_estimatedSeconds - elapsed).clamp(0, _estimatedSeconds);
        final progress = elapsed / _estimatedSeconds;

        return Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: CircularProgressIndicator(
                      value: progress > 1.0 ? null : progress,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
                      backgroundColor: AppColors.divider,
                      strokeWidth: 6,
                    ),
                  ),
                  Text(
                    remaining > 0 ? '${remaining}s' : '...',
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                localizations.analysisInProgress,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                localizations.estimatedTime(_estimatedSeconds.toString()),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
              if (elapsed > _estimatedSeconds) ...[
                const SizedBox(height: 8),
                Text(
                  localizations.almostDone,
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildFortuneResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                color: AppColors.accent,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _getResultTitle(AppLocalizations.of(context)!),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // 복사 버튼
              IconButton(
                onPressed: () => _copyResult(),
                icon: const Icon(
                  Icons.copy,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                tooltip: AppLocalizations.of(context)!.copyResult,
              ),
              // 공유 버튼
              IconButton(
                onPressed: () => _shareResult(),
                icon: const Icon(
                  Icons.share,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                tooltip: AppLocalizations.of(context)!.shareResult,
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            _fortuneResult!,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          // 복사/공유 버튼 행
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _copyResult(),
                  icon: const Icon(Icons.copy, size: 18),
                  label: Text(AppLocalizations.of(context)!.copyResult),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surfaceLight,
                    foregroundColor: AppColors.textOnPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _shareResult(),
                  icon: const Icon(Icons.share, size: 18),
                  label: Text(AppLocalizations.of(context)!.shareResult),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.textOnPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // 신고 버튼 추가
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _showReportDialog(),
              icon: const Icon(Icons.report, size: 18),
              label: Text(AppLocalizations.of(context)!.reportContent),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickHandImage(bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;

    // 이미지 선택 방법을 묻는 다이얼로그 표시
    final imageSource = await _showImageSourceDialog(isLeftHand);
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
          if (isLeftHand) {
            _leftHandImage = image;
          } else {
            _rightHandImage = image;
          }
          _fortuneResult = null; // 새 이미지 선택 시 기존 결과 초기화
        });
      }
    } catch (e) {
      _showErrorDialog('${localizations.error}: $e');
    }
  }

  Future<String?> _showImageSourceDialog(bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;
    final profileService = UserProfileService();
    final profile = profileService.currentProfile;
    final hasProfileImage = profile != null &&
      (isLeftHand ? profile.leftHandImage?.existsSync() : profile.rightHandImage?.existsSync()) == true;

    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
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
                  borderRadius: BorderRadius.circular(8),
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

  Future<void> _pickImage(ImageSource source) async {
    try {
      File? image;
      if (source == ImageSource.camera) {
        image = await ImageService.pickImageFromCamera();
      } else {
        image = await ImageService.pickImageFromGallery();
      }

      if (image != null) {
        setState(() {
          _selectedImage = image;
          _fortuneResult = null;
        });
      }
    } catch (e) {
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
    }
  }

  Future<void> _analyzePalmFortune() async {
    if (_leftHandImage == null && _rightHandImage == null) return;

    // 광고 표시 후 분석 진행
    await _showAdAndAnalyze(_performPalmAnalysis);
  }

  Future<void> _performPalmAnalysis() async {
    // 예상 시간 계산
    // - 양손 분석: 이미지 2개 + 복잡한 프롬프트 = 약 40-50초
    // - 한손 분석: 이미지 1개 + 중간 프롬프트 = 약 25-35초
    // - 프로필 정보 포함 시 추가 5초
    final hasLeftHand = _leftHandImage != null;
    final hasRightHand = _rightHandImage != null;
    final userProfile = UserProfileService().currentProfile;
    final hasProfile = userProfile?.hasCompleteProfile ?? false;

    int estimatedTime;
    if (hasLeftHand && hasRightHand) {
      estimatedTime = hasProfile ? 48 : 43; // 양손 + 프로필
    } else {
      estimatedTime = hasProfile ? 33 : 28; // 한손 + 프로필
    }

    setState(() {
      _isLoading = true;
      _analysisStartTime = DateTime.now();
      _estimatedSeconds = estimatedTime;
    });

    // 스크롤을 아래로 이동
    _scrollToBottom();

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final currentLanguage = languageService.currentLocale.languageCode;

      final leftHandBase64 = _leftHandImage != null ? ImageService.convertToBase64(_leftHandImage!) : null;
      final rightHandBase64 = _rightHandImage != null ? ImageService.convertToBase64(_rightHandImage!) : null;

      // 프로필 기반 개선된 분석 사용
      final result = await ChatGPTService.analyzeFortuneWithProfile(
        leftHandImage: leftHandBase64,
        rightHandImage: rightHandBase64,
        fortuneType: 'palm',
        language: currentLanguage,
      );

      setState(() {
        _fortuneResult = result;
        _isLoading = false;
        _analysisStartTime = null;
      });

      // 분석 완료 후 즉시 새로운 광고 로드
      _adService.loadInterstitialAd();
    } catch (e) {
      setState(() {
        _isLoading = false;
        _analysisStartTime = null;
      });
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');

      // 오류 발생 시에도 새로운 광고 로드
      _adService.loadInterstitialAd();
    }
  }

  Future<void> _analyzeFortune() async {
    if (_selectedImage == null) return;

    // 광고 표시 후 분석 진행
    await _showAdAndAnalyze(_performFaceAnalysis);
  }

  Future<void> _performFaceAnalysis() async {
    setState(() {
      _isLoading = true;
    });

    // 스크롤을 아래로 이동
    _scrollToBottom();

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final currentLanguage = languageService.currentLocale.languageCode;
      
      final base64Image = ImageService.convertToBase64(_selectedImage!);
      
      // 프로필 기반 개선된 분석 사용
      final result = await ChatGPTService.analyzeFortuneWithProfile(
        faceImage: base64Image,
        fortuneType: 'face',
        language: currentLanguage,
      );

      setState(() {
        _fortuneResult = result;
        _isLoading = false;
      });
      
      // 분석 완료 후 즉시 새로운 광고 로드
      _adService.loadInterstitialAd();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
      
      // 오류 발생 시에도 새로운 광고 로드
      _adService.loadInterstitialAd();
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          AppLocalizations.of(context)!.error,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: AppColors.accent.withValues(alpha: 0.1),
              side: BorderSide(color: AppColors.accent, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              AppLocalizations.of(context)!.ok,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAdSkippedMessage() {
    if (!mounted) return;

    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.accent, size: 28),
            SizedBox(width: 10),
            Text(
              '광고 시청 필요',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: const Text(
          '광고를 끝까지 시청하지 않았습니다.\n\n손금 분석을 이용하려면 광고를 끝까지 시청해야 합니다.\n다시 시도해주세요.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 15,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              backgroundColor: AppColors.accent.withValues(alpha: 0.1),
              side: const BorderSide(color: AppColors.accent, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              '확인',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAdLoadingMessage() {
    if (!mounted) return;

    final localizations = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.type == FortuneType.palm
            ? localizations.adLoadingPalmMessage
            : localizations.adLoadingFaceMessage,
          style: const TextStyle(color: Colors.white),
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

  // 결과 복사 기능
  Future<void> _copyResult() async {
    if (_fortuneResult != null) {
      try {
        final title = _getResultTitle(AppLocalizations.of(context)!);
        final fullResult = '$title\n\n$_fortuneResult';
        
        await Clipboard.setData(ClipboardData(text: fullResult));
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.copiedToClipboard,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: AppColors.surfaceLight,
              duration: const Duration(seconds: 2),
              action: SnackBarAction(
                label: AppLocalizations.of(context)!.ok,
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
          final localizations = AppLocalizations.of(context)!;
          _showErrorDialog(localizations.copyFailed(e.toString()));
        }
      }
    }
  }

  // 결과 공유 기능
  Future<void> _shareResult() async {
    if (_fortuneResult != null) {
      try {
        final title = _getResultTitle(AppLocalizations.of(context)!);
        final shareTitle = AppLocalizations.of(context)!.shareTitle;
        final fullResult = '$shareTitle\n\n$title\n\n$_fortuneResult\n\n--- Fortella ---';

        await Share.share(
          fullResult,
          subject: shareTitle,
        );
      } catch (e) {
        if (mounted) {
          final localizations = AppLocalizations.of(context)!;
          _showErrorDialog(localizations.shareFailed(e.toString()));
        }
      }
    }
  }

  // 신고 다이얼로그 표시
  void _showReportDialog() {
    final TextEditingController reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          AppLocalizations.of(context)!.reportTitle,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.reportDescription,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 4,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.reportReasonHint,
                hintStyle: const TextStyle(color: AppColors.textTertiary),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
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
              AppLocalizations.of(context)!.cancel,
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
              AppLocalizations.of(context)!.submit,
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
      final success = await ReportService.submitReport(reason, _fortuneResult ?? '');
      
      // 로딩 다이얼로그 닫기
      if (mounted) {
        Navigator.pop(context);
      }

      // 결과 표시
      if (success) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.reportSubmitted,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: AppColors.surfaceLight,
              duration: const Duration(seconds: 3),
              action: SnackBarAction(
                label: AppLocalizations.of(context)!.ok,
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
          _showErrorDialog(localizations.reportError(localizations.unknownError));
        }
      }
    } catch (e) {
      // 로딩 다이얼로그 닫기
      if (mounted) {
        Navigator.pop(context);
        final localizations = AppLocalizations.of(context)!;
        _showErrorDialog(localizations.reportError(e.toString()));
      }
    }
  }
}