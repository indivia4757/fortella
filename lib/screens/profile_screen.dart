import 'package:flutter/material.dart' hide TimeOfDay;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/user_profile_service.dart';
import '../config/app_colors.dart';
import '../l10n/app_localizations.dart';
import 'package:flutter/material.dart' as material;
import '../utils/date_formatter.dart';
import '../services/language_service.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _chineseNameController = TextEditingController();
  final _profileService = UserProfileService();
  final _imagePicker = ImagePicker();
  DateTime? _selectedBirthDate;
  TimeOfDay? _selectedBirthTime;
  String? _selectedGender;
  String? _selectedCountry;

  @override
  void initState() {
    super.initState();
    _loadCurrentProfile();
  }

  void _loadCurrentProfile() {
    final profile = _profileService.currentProfile;
    if (profile != null) {
      _nameController.text = profile.name ?? '';
      _chineseNameController.text = profile.chineseName ?? '';
      _selectedBirthDate = profile.birthDate;
      _selectedBirthTime = profile.birthTime;
      _selectedGender = profile.gender;
      _selectedCountry = profile.country;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _chineseNameController.dispose();
    super.dispose();
  }

  Future<void> _selectBirthDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedBirthDate ?? DateTime(1990, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.accent,
              onPrimary: Colors.white,
              surface: AppColors.surface,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedBirthDate = picked;
      });
    }
  }

  Future<void> _selectBirthTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedBirthTime != null
          ? material.TimeOfDay(hour: _selectedBirthTime!.hour, minute: _selectedBirthTime!.minute)
          : const material.TimeOfDay(hour: 12, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.accent,
              onPrimary: Colors.white,
              surface: AppColors.surface,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedBirthTime = TimeOfDay(hour: picked.hour, minute: picked.minute);
      });
    }
  }

  Future<void> _saveProfile() async {
    final localizations = AppLocalizations.of(context)!;

    if (_nameController.text.trim().isEmpty) {
      _showErrorDialog(localizations.enterName);
      return;
    }

    if (_selectedBirthDate == null) {
      _showErrorDialog(localizations.selectBirthDate);
      return;
    }

    if (_selectedBirthTime == null) {
      _showErrorDialog(localizations.selectBirthTime);
      return;
    }

    if (_selectedGender == null) {
      _showErrorDialog(localizations.selectGender);
      return;
    }

    final currentProfile = _profileService.currentProfile;
    final profile = UserProfile(
      name: _nameController.text.trim(),
      chineseName: _chineseNameController.text.trim().isEmpty ? null : _chineseNameController.text.trim(),
      birthDate: _selectedBirthDate,
      birthTime: _selectedBirthTime,
      gender: _selectedGender,
      country: _selectedCountry,
      leftHandImage: currentProfile?.leftHandImage,
      rightHandImage: currentProfile?.rightHandImage,
    );

    await _profileService.saveProfile(profile);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            localizations.profileSaved,
            style: const TextStyle(color: AppColors.textPrimary),
          ),
          backgroundColor: AppColors.surfaceLight,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _showErrorDialog(String message) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          localizations.notification,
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
              localizations.ok,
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

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          localizations.profileSettings,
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
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInputCard(),
                const SizedBox(height: 20),
                if (profile?.hasCompleteProfile == true) ...[
                  _buildProfileSummaryCard(),
                  const SizedBox(height: 20),
                  _buildAstrologyCard(),
                  const SizedBox(height: 20),
                ],
                _buildPalmImageCard(),
                const SizedBox(height: 30),
                _buildSaveButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputCard() {
    final localizations = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.profileInfo,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // 이름 입력
          TextField(
            controller: _nameController,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: InputDecoration(
              labelText: localizations.name,
              labelStyle: const TextStyle(color: AppColors.textSecondary),
              hintText: localizations.nameHint,
              hintStyle: const TextStyle(color: AppColors.textTertiary),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.cardBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.accent),
              ),
            ),
          ),
          const SizedBox(height: 15),

          // 한자 이름 입력
          TextField(
            controller: _chineseNameController,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: InputDecoration(
              labelText: localizations.chineseNameOptional,
              labelStyle: const TextStyle(color: AppColors.textSecondary),
              hintText: localizations.chineseNameHint,
              hintStyle: const TextStyle(color: AppColors.textTertiary),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.cardBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.accent),
              ),
              helperText: localizations.chineseNameHelper,
              helperStyle: const TextStyle(color: AppColors.textTertiary, fontSize: 12),
            ),
          ),
          const SizedBox(height: 15),

          // 생년월일 선택
          Consumer<LanguageService>(
            builder: (context, languageService, child) {
              return _buildDateTimeSelector(
                localizations.birthDate,
                _selectedBirthDate != null
                    ? DateFormatter.formatYearMonthDay(_selectedBirthDate!, languageService.currentLocale.languageCode)
                    : localizations.birthDateHint,
                () => _selectBirthDate(),
              );
            },
          ),
          const SizedBox(height: 15),

          // 출생 시간 선택
          Consumer<LanguageService>(
            builder: (context, languageService, child) {
              return _buildDateTimeSelector(
                localizations.birthTime,
                _selectedBirthTime != null
                    ? _selectedBirthTime!.format(locale: languageService.currentLocale.languageCode)
                    : localizations.birthTimeHint,
                () => _selectBirthTime(),
              );
            },
          ),
          const SizedBox(height: 15),

          // 성별 선택
          Text(
            localizations.gender,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildGenderButton(localizations.male, localizations.male),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildGenderButton(localizations.female, localizations.female),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // 국가 선택
          const Text(
            '국가',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          _buildCountryDropdown(),
        ],
      ),
    );
  }

  Widget _buildCountryDropdown() {
    final localizations = AppLocalizations.of(context)!;
    
    // 국가 목록 (한국어)
    final countries = [
      '대한민국',
      '미국',
      '중국',
      '일본',
      '영국',
      '프랑스',
      '독일',
      '캐나다',
      '호주',
      '대만',
      '홍콩',
      '싱가포르',
      '태국',
      '베트남',
      '기타',
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCountry,
          hint: Text(
            '국가를 선택하세요',
            style: const TextStyle(color: AppColors.textTertiary),
          ),
          isExpanded: true,
          dropdownColor: AppColors.surface,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
          ),
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.accent),
          items: countries.map((String country) {
            return DropdownMenuItem<String>(
              value: country,
              child: Text(country),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedCountry = newValue;
            });
          },
        ),
      ),
    );
  }

  Widget _buildDateTimeSelector(String label, String text, VoidCallback onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderButton(String text, String value) {
    final isSelected = _selectedGender == value;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedGender = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.cardBorder,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? AppColors.textOnPrimary : AppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSummaryCard() {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.profileInfo,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          _buildInfoRow(localizations.name, profile.name ?? ''),
          _buildInfoRow(localizations.age, profile.age != null ? localizations.ageYears(profile.age!) : ''),
          _buildInfoRow(localizations.gender, profile.gender ?? ''),
          _buildInfoRow(localizations.birthTimeLabel, profile.birthTime?.format() ?? ''),
        ],
      ),
    );
  }

  Widget _buildAstrologyCard() {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.fortuneInfo,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          _buildInfoRow(localizations.zodiacSign, profile.zodiacSign ?? ''),
          _buildInfoRow(localizations.chineseZodiac, profile.chineseZodiac ?? ''),
          if (profile.fourPillars.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              localizations.fourPillars,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${profile.fourPillars['year']} ${profile.fourPillars['month']} ${profile.fourPillars['day']} ${profile.fourPillars['hour']}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPalmImageCard() {
    final localizations = AppLocalizations.of(context)!;
    final profile = _profileService.currentProfile;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.palmImages,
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
                child: _buildPalmImagePreview(localizations.leftHand, profile?.leftHandImage, true),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: _buildPalmImagePreview(localizations.rightHand, profile?.rightHandImage, false),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPalmImagePreview(String title, File? image, bool isLeftHand) {
    final localizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: image != null && image.existsSync()
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                )
              : const Center(
                  child: Icon(
                    Icons.camera_alt,
                    color: AppColors.textTertiary,
                    size: 40,
                  ),
                ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton(
              onPressed: () => _addPalmImage(isLeftHand),
              child: Text(
                image == null ? localizations.addImage : localizations.changeImage,
                style: const TextStyle(color: AppColors.accent),
              ),
            ),
            if (image != null)
              TextButton(
                onPressed: () => _deletePalmImage(isLeftHand),
                child: Text(
                  localizations.deleteImage,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _addPalmImage(bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;
    final ImageSource? source = await _showImageSourceDialog();
    if (source == null) return;

    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        final imageFile = File(pickedFile.path);
        final savedImage = await _profileService.savePalmImage(imageFile, isLeftHand);

        if (savedImage != null) {
          setState(() {});

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isLeftHand ? localizations.leftHandImageSaved : localizations.rightHandImageSaved,
                  style: const TextStyle(color: AppColors.textPrimary),
                ),
                backgroundColor: AppColors.surfaceLight,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  localizations.imageSaveFailed,
                  style: const TextStyle(color: AppColors.textPrimary),
                ),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.imageSelectionFailed(e.toString()),
              style: const TextStyle(color: AppColors.textPrimary),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<ImageSource?> _showImageSourceDialog() async {
    final localizations = AppLocalizations.of(context)!;
    return showDialog<ImageSource>(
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
            localizations.selectImageSource,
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
              _buildDialogOption(
                icon: Icons.camera_alt,
                title: localizations.takeFromCamera,
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              _buildDialogOption(
                icon: Icons.photo_library,
                title: localizations.selectFromGallery,
                onTap: () => Navigator.pop(context, ImageSource.gallery),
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

  Future<void> _deletePalmImage(bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;
    final confirmed = await _showDeleteConfirmDialog(isLeftHand);
    if (confirmed == true) {
      await _profileService.deletePalmImage(isLeftHand);
      setState(() {});

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isLeftHand ? localizations.leftHandImageDeleted : localizations.rightHandImageDeleted,
              style: const TextStyle(color: AppColors.textPrimary),
            ),
            backgroundColor: AppColors.surfaceLight,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<bool?> _showDeleteConfirmDialog(bool isLeftHand) async {
    final localizations = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            localizations.deleteImageTitle,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            isLeftHand ? localizations.deleteLeftHandConfirm : localizations.deleteRightHandConfirm,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                side: BorderSide(color: AppColors.divider, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                localizations.cancel,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                backgroundColor: Colors.red.withValues(alpha: 0.1),
                side: const BorderSide(color: Colors.red, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                localizations.deleteImage,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    final localizations = AppLocalizations.of(context)!;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveProfile,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.textOnPrimary,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          localizations.saveProfile,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}