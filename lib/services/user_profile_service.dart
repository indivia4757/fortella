import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'supabase_service.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class TimeOfDay {
  final int hour;
  final int minute;

  const TimeOfDay({required this.hour, required this.minute});

  Map<String, dynamic> toJson() => {
    'hour': hour,
    'minute': minute,
  };

  factory TimeOfDay.fromJson(Map<String, dynamic> json) => TimeOfDay(
    hour: json['hour'] as int,
    minute: json['minute'] as int,
  );

  String format({String locale = 'ko'}) {
    // Import is not available here, so we'll use manual formatting
    switch (locale) {
      case 'ko':
        return '$hour시 $minute분';
      case 'zh':
        return '$hour时$minute分';
      case 'en':
      default:
        // Convert to 12-hour format
        final period = hour >= 12 ? 'PM' : 'AM';
        final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        final hourStr = hour12.toString();
        final minStr = minute.toString().padLeft(2, '0');
        return '$hourStr:$minStr $period';
    }
  }
}

class UserProfile {
  final String? name;
  final String? chineseName; // 한자 이름
  final DateTime? birthDate;
  final TimeOfDay? birthTime;
  final String? gender;
  final String? country; // 국가
  final File? leftHandImage;
  final File? rightHandImage;

  UserProfile({
    this.name,
    this.chineseName,
    this.birthDate,
    this.birthTime,
    this.gender,
    this.country,
    this.leftHandImage,
    this.rightHandImage,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'chineseName': chineseName,
      'birthDate': birthDate?.millisecondsSinceEpoch,
      'birthHour': birthTime?.hour,
      'birthMinute': birthTime?.minute,
      'gender': gender,
      'country': country,
      'leftHandImagePath': leftHandImage?.path,
      'rightHandImagePath': rightHandImage?.path,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'],
      chineseName: json['chineseName'],
      birthDate: json['birthDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['birthDate'])
          : null,
      birthTime: (json['birthHour'] != null && json['birthMinute'] != null)
          ? TimeOfDay(hour: json['birthHour'], minute: json['birthMinute'])
          : null,
      gender: json['gender'],
      country: json['country'],
      leftHandImage: json['leftHandImagePath'] != null
          ? File(json['leftHandImagePath'])
          : null,
      rightHandImage: json['rightHandImagePath'] != null
          ? File(json['rightHandImagePath'])
          : null,
    );
  }

  int? get age {
    if (birthDate == null) return null;
    final now = DateTime.now();
    int age = now.year - birthDate!.year;
    if (now.month < birthDate!.month || 
        (now.month == birthDate!.month && now.day < birthDate!.day)) {
      age--;
    }
    return age;
  }

  String? get zodiacSign {
    if (birthDate == null) return null;
    final month = birthDate!.month;
    final day = birthDate!.day;
    
    if ((month == 3 && day >= 21) || (month == 4 && day <= 19)) return '양자리';
    if ((month == 4 && day >= 20) || (month == 5 && day <= 20)) return '황소자리';
    if ((month == 5 && day >= 21) || (month == 6 && day <= 20)) return '쌍둥이자리';
    if ((month == 6 && day >= 21) || (month == 7 && day <= 22)) return '게자리';
    if ((month == 7 && day >= 23) || (month == 8 && day <= 22)) return '사자자리';
    if ((month == 8 && day >= 23) || (month == 9 && day <= 22)) return '처녀자리';
    if ((month == 9 && day >= 23) || (month == 10 && day <= 22)) return '천칭자리';
    if ((month == 10 && day >= 23) || (month == 11 && day <= 21)) return '전갈자리';
    if ((month == 11 && day >= 22) || (month == 12 && day <= 21)) return '사수자리';
    if ((month == 12 && day >= 22) || (month == 1 && day <= 19)) return '염소자리';
    if ((month == 1 && day >= 20) || (month == 2 && day <= 18)) return '물병자리';
    if ((month == 2 && day >= 19) || (month == 3 && day <= 20)) return '물고기자리';
    
    return null;
  }

  String? get zodiacSignEnglish {
    if (birthDate == null) return null;
    final month = birthDate!.month;
    final day = birthDate!.day;
    
    if ((month == 3 && day >= 21) || (month == 4 && day <= 19)) return 'Aries';
    if ((month == 4 && day >= 20) || (month == 5 && day <= 20)) return 'Taurus';
    if ((month == 5 && day >= 21) || (month == 6 && day <= 20)) return 'Gemini';
    if ((month == 6 && day >= 21) || (month == 7 && day <= 22)) return 'Cancer';
    if ((month == 7 && day >= 23) || (month == 8 && day <= 22)) return 'Leo';
    if ((month == 8 && day >= 23) || (month == 9 && day <= 22)) return 'Virgo';
    if ((month == 9 && day >= 23) || (month == 10 && day <= 22)) return 'Libra';
    if ((month == 10 && day >= 23) || (month == 11 && day <= 21)) return 'Scorpio';
    if ((month == 11 && day >= 22) || (month == 12 && day <= 21)) return 'Sagittarius';
    if ((month == 12 && day >= 22) || (month == 1 && day <= 19)) return 'Capricorn';
    if ((month == 1 && day >= 20) || (month == 2 && day <= 18)) return 'Aquarius';
    if ((month == 2 && day >= 19) || (month == 3 && day <= 20)) return 'Pisces';
    
    return null;
  }

  String? get chineseZodiac {
    if (birthDate == null) return null;
    final year = birthDate!.year;
    final animals = ['원숭이', '닭', '개', '돼지', '쥐', '소', '호랑이', '토끼', '용', '뱀', '말', '양'];
    return animals[year % 12];
  }

  String? get chineseZodiacEnglish {
    if (birthDate == null) return null;
    final year = birthDate!.year;
    final animals = ['Monkey', 'Rooster', 'Dog', 'Pig', 'Rat', 'Ox', 'Tiger', 'Rabbit', 'Dragon', 'Snake', 'Horse', 'Goat'];
    return animals[year % 12];
  }

  // 사주 팔자 계산 (간단한 버전)
  Map<String, String> get fourPillars {
    return getFourPillarsByLocale('ko');
  }

  // 로케일에 따른 사주 팔자 반환
  Map<String, String> getFourPillarsByLocale(String locale) {
    if (birthDate == null) return {};

    // 천간 (10개) - 한국어, 영어(Pinyin), 중국어
    final heavenlyStemsKo = ['갑', '을', '병', '정', '무', '기', '경', '신', '임', '계'];
    final heavenlyStemsEn = ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui'];
    final heavenlyStemsZh = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];

    // 지지 (12개) - 한국어, 영어(Pinyin), 중국어
    final earthlyBranchesKo = ['자', '축', '인', '묘', '진', '사', '오', '미', '신', '유', '술', '해'];
    final earthlyBranchesEn = ['Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si', 'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai'];
    final earthlyBranchesZh = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'];

    // 로케일에 따라 사용할 배열 선택
    List<String> heavenlyStems;
    List<String> earthlyBranches;

    switch (locale) {
      case 'en':
        heavenlyStems = heavenlyStemsEn;
        earthlyBranches = earthlyBranchesEn;
        break;
      case 'zh':
        heavenlyStems = heavenlyStemsZh;
        earthlyBranches = earthlyBranchesZh;
        break;
      case 'ko':
      default:
        heavenlyStems = heavenlyStemsKo;
        earthlyBranches = earthlyBranchesKo;
        break;
    }

    final year = birthDate!.year;
    final month = birthDate!.month;
    final day = birthDate!.day;
    final hour = birthTime?.hour ?? 12;

    // 간단한 계산 (실제 사주는 더 복잡한 계산이 필요)
    final yearStem = heavenlyStems[(year - 4) % 10];
    final yearBranch = earthlyBranches[(year - 4) % 12];

    final monthStem = heavenlyStems[(year * 12 + month - 1) % 10];
    final monthBranch = earthlyBranches[(month - 1) % 12];

    final dayStem = heavenlyStems[(year * 365 + month * 30 + day) % 10];
    final dayBranch = earthlyBranches[(day - 1) % 12];

    final hourStem = heavenlyStems[(hour) % 10];
    final hourBranch = earthlyBranches[(((hour + 1) ~/ 2) % 12)];

    // 영어는 하이픈으로 연결
    final separator = locale == 'en' ? '-' : '';

    return {
      'year': '$yearStem$separator$yearBranch',
      'month': '$monthStem$separator$monthBranch',
      'day': '$dayStem$separator$dayBranch',
      'hour': '$hourStem$separator$hourBranch',
    };
  }

  // 바이오리듬 계산
  Map<String, double> getBiorhythm(DateTime targetDate) {
    if (birthDate == null) return {};
    
    final daysSinceBirth = targetDate.difference(birthDate!).inDays;
    
    // 바이오리듬 주기
    const physicalCycle = 23;
    const emotionalCycle = 28;
    const intellectualCycle = 33;
    
    final physical = (daysSinceBirth % physicalCycle) / physicalCycle * 2 * 3.14159;
    final emotional = (daysSinceBirth % emotionalCycle) / emotionalCycle * 2 * 3.14159;
    final intellectual = (daysSinceBirth % intellectualCycle) / intellectualCycle * 2 * 3.14159;
    
    return {
      'physical': (physical.isNaN ? 0 : physical * 100).roundToDouble() / 100,
      'emotional': (emotional.isNaN ? 0 : emotional * 100).roundToDouble() / 100,
      'intellectual': (intellectual.isNaN ? 0 : intellectual * 100).roundToDouble() / 100,
    };
  }

  bool get hasCompleteProfile {
    return name != null && 
           birthDate != null && 
           birthTime != null && 
           gender != null;
  }

  bool get hasPalmImages {
    return leftHandImage != null || rightHandImage != null;
  }
}

class UserProfileService extends ChangeNotifier {
  static final UserProfileService _instance = UserProfileService._internal();
  factory UserProfileService() => _instance;
  UserProfileService._internal();

  static const String _profileKey = 'user_profile';
  UserProfile? _currentProfile;

  UserProfile? get currentProfile => _currentProfile;

  Future<void> initialize() async {
    await loadProfile();
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    final profileJson = jsonEncode(profile.toJson());

    await prefs.setString(_profileKey, profileJson);
    _currentProfile = profile;
    notifyListeners();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final profileString = prefs.getString(_profileKey);

    if (profileString != null) {
      try {
        final data = jsonDecode(profileString);
        _currentProfile = UserProfile.fromJson(data);
        notifyListeners();
      } catch (e) {
        debugPrint('프로필 로드 실패: $e');
        _currentProfile = null;
      }
    }
  }

  Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
    _currentProfile = null;
    notifyListeners();
  }

  Future<File?> savePalmImage(File sourceImage, bool isLeftHand) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final palmDir = Directory('${directory.path}/palm_images');
      
      if (!await palmDir.exists()) {
        await palmDir.create(recursive: true);
      }
      
      final fileName = isLeftHand ? 'left_hand.jpg' : 'right_hand.jpg';
      final targetPath = '${palmDir.path}/$fileName';
      
      final savedImage = await sourceImage.copy(targetPath);
      
      // 프로필 업데이트
      final updatedProfile = UserProfile(
        name: _currentProfile?.name,
        chineseName: _currentProfile?.chineseName,
        birthDate: _currentProfile?.birthDate,
        birthTime: _currentProfile?.birthTime,
        gender: _currentProfile?.gender,
        country: _currentProfile?.country,
        leftHandImage: isLeftHand ? savedImage : _currentProfile?.leftHandImage,
        rightHandImage: !isLeftHand ? savedImage : _currentProfile?.rightHandImage,
      );
      
      await saveProfile(updatedProfile);
      
      return savedImage;
    } catch (e) {
      print('손금 이미지 저장 실패: $e');
      return null;
    }
  }

  Future<void> deletePalmImage(bool isLeftHand) async {
    try {
      final image = isLeftHand ? _currentProfile?.leftHandImage : _currentProfile?.rightHandImage;
      
      if (image != null && await image.exists()) {
        await image.delete();
      }
      
      final updatedProfile = UserProfile(
        name: _currentProfile?.name,
        chineseName: _currentProfile?.chineseName,
        birthDate: _currentProfile?.birthDate,
        birthTime: _currentProfile?.birthTime,
        gender: _currentProfile?.gender,
        country: _currentProfile?.country,
        leftHandImage: isLeftHand ? null : _currentProfile?.leftHandImage,
        rightHandImage: !isLeftHand ? null : _currentProfile?.rightHandImage,
      );
      
      await saveProfile(updatedProfile);
    } catch (e) {
      print('손금 이미지 삭제 실패: $e');
    }
  }

  // Keep Korean version for backward compatibility (used in ChatGPT prompts)
  String getProfileSummary() {
    if (_currentProfile == null) return '';

    final parts = <String>[];

    if (_currentProfile!.name != null) {
      parts.add('이름: ${_currentProfile!.name}');
    }

    if (_currentProfile!.age != null) {
      parts.add('나이: ${_currentProfile!.age}세');
    }

    if (_currentProfile!.gender != null) {
      parts.add('성별: ${_currentProfile!.gender}');
    }

    if (_currentProfile!.zodiacSign != null) {
      parts.add('별자리: ${_currentProfile!.zodiacSign}');
    }

    if (_currentProfile!.chineseZodiac != null) {
      parts.add('띠: ${_currentProfile!.chineseZodiac}');
    }

    if (_currentProfile!.birthTime != null) {
      parts.add('출생시간: ${_currentProfile!.birthTime!.format()}');
    }

    return parts.join(', ');
  }

  // Localized version for UI display
  String getProfileSummaryLocalized(dynamic localizations, String locale) {
    if (_currentProfile == null) return '';

    final parts = <String>[];

    if (_currentProfile!.name != null) {
      parts.add('${localizations.nameLabel}: ${_currentProfile!.name}');
    }

    if (_currentProfile!.age != null) {
      parts.add('${localizations.ageLabel}: ${_currentProfile!.age}${locale == "ko" ? "세" : (locale == "zh" ? "岁" : " years")}');
    }

    if (_currentProfile!.gender != null) {
      parts.add('${localizations.genderLabel}: ${_currentProfile!.gender}');
    }

    if (_currentProfile!.zodiacSign != null) {
      parts.add('${localizations.zodiacSignLabel}: ${_currentProfile!.zodiacSign}');
    }

    if (_currentProfile!.chineseZodiac != null) {
      parts.add('${localizations.chineseZodiacLabel}: ${_currentProfile!.chineseZodiac}');
    }

    if (_currentProfile!.birthTime != null) {
      parts.add('${localizations.birthTimeLabel}: ${_currentProfile!.birthTime!.format(locale: locale)}');
    }

    return parts.join(', ');
  }
}