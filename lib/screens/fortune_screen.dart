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
import '../l10n/app_localizations.dart';

enum FortuneType { palm, face }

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
  final ScrollController _scrollController = ScrollController();
  final AdService _adService = AdService();
  // late final BannerAd _bannerAd;

  String _getTitle(AppLocalizations localizations) => 
      widget.type == FortuneType.palm ? localizations.palmReading : localizations.faceReading;
  
  String _getInstruction(AppLocalizations localizations) => 
      widget.type == FortuneType.palm 
          ? localizations.palmInstruction 
          : localizations.faceInstruction;

  String _getResultTitle(AppLocalizations localizations) {
    if (widget.type == FortuneType.face) {
      return localizations.faceReadingResult;
    }
    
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
    // 광고가 준비되었으면 표시하고, 아니면 바로 분석 진행
    if (_adService.isInterstitialAdReady) {
      await _adService.showInterstitialAd(
        onAdClosed: () async {
          await analysisFunction();
        },
      );
    } else {
      // 광고가 준비되지 않았으면 바로 분석 진행
      await analysisFunction();
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        title: Text(
          _getTitle(localizations),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF16213E),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                if (widget.type == FortuneType.palm) ...[
                  // 손금 보기 모드 - 왼손, 오른손 각각 촬영
                  _buildInstructionCard(),
                  const SizedBox(height: 20),
                  _buildHandImageSection(),
                  const SizedBox(height: 20),
                  if (_leftHandImage != null || _rightHandImage != null)
                    _buildPalmAnalyzeButton(),
                  if (_isLoading) _buildLoadingWidget(localizations),
                  if (_fortuneResult != null) _buildFortuneResult(),
                ] else ...[
                  // 관상 보기 모드 - 기존 로직 유지
                  if (_selectedImage == null) ...[
                    _buildInstructionCard(),
                    const SizedBox(height: 30),
                    _buildImagePickerButtons(),
                  ] else ...[
                    _buildImagePreview(),
                    const SizedBox(height: 20),
                    _buildAnalyzeButton(),
                    const SizedBox(height: 20),
                    if (_isLoading) _buildLoadingWidget(localizations),
                    if (_fortuneResult != null) _buildFortuneResult(),
                  ],
                ],
              ],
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
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(
            widget.type == FortuneType.palm ? Icons.pan_tool : Icons.face,
            size: 60,
            color: const Color(0xFFE94560),
          ),
          const SizedBox(height: 15),
          Text(
            _getInstruction(AppLocalizations.of(context)!),
            style: const TextStyle(
              color: Colors.white,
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
              color: Colors.white70,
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
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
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
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (image != null)
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFFE94560),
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
          colors: [Color(0xFFE94560), Color(0xFFF16E74)],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE94560).withOpacity(0.3),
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
              const Icon(Icons.auto_awesome, color: Colors.white, size: 24),
              const SizedBox(width: 10),
              Text(
                buttonText,
                style: const TextStyle(
                  color: Colors.white,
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
          colors: [Color(0xFFE94560), Color(0xFFF16E74)],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE94560).withOpacity(0.3),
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
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 10),
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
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
        border: Border.all(color: Colors.white.withOpacity(0.2)),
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
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFE94560)),
          ),
          const SizedBox(height: 20),
          Text(
            localizations.analysisInProgress,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFortuneResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                color: Color(0xFFE94560),
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _getResultTitle(AppLocalizations.of(context)!),
                  style: const TextStyle(
                    color: Colors.white,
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
                  color: Colors.white70,
                  size: 20,
                ),
                tooltip: AppLocalizations.of(context)!.copyResult,
              ),
              // 공유 버튼
              IconButton(
                onPressed: () => _shareResult(),
                icon: const Icon(
                  Icons.share,
                  color: Colors.white70,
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
              color: Colors.white,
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
                    backgroundColor: const Color(0xFF0F3460),
                    foregroundColor: Colors.white,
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
                    backgroundColor: const Color(0xFFE94560),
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
        ],
      ),
    );
  }

  Future<void> _pickHandImage(bool isLeftHand) async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        final image = File(pickedFile.path);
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
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
    }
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
    setState(() {
      _isLoading = true;
    });

    // 스크롤을 아래로 이동
    _scrollToBottom();

    try {
      final languageService = Provider.of<LanguageService>(context, listen: false);
      final currentLanguage = languageService.currentLocale.languageCode;
      
      final leftHandBase64 = _leftHandImage != null ? ImageService.convertToBase64(_leftHandImage!) : null;
      final rightHandBase64 = _rightHandImage != null ? ImageService.convertToBase64(_rightHandImage!) : null;
      
      final result = await ChatGPTService.analyzePalmReading(
        leftHandImage: leftHandBase64,
        rightHandImage: rightHandBase64,
        language: currentLanguage,
      );

      setState(() {
        _fortuneResult = result;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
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
      
      final result = await ChatGPTService.analyzeFaceReading(base64Image, language: currentLanguage);

      setState(() {
        _fortuneResult = result;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog('${AppLocalizations.of(context)!.error}: $e');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF16213E),
        title: Text(
          AppLocalizations.of(context)!.error,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              AppLocalizations.of(context)!.ok,
              style: const TextStyle(color: Color(0xFFE94560)),
            ),
          ),
        ],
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
              backgroundColor: const Color(0xFF0F3460),
              duration: const Duration(seconds: 2),
              action: SnackBarAction(
                label: AppLocalizations.of(context)!.ok,
                textColor: const Color(0xFFE94560),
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
          _showErrorDialog('공유 실패: $e');
        }
      }
    }
  }
}