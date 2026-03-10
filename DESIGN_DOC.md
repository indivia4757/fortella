# Fortella 앱 설계문서

## 1. 개요

**Fortella**는 Flutter 기반 AI 운세 앱으로, 사용자의 프로필 정보(생년월일, 이름, 성별, 손금 이미지 등)를 기반으로 다양한 운세 분석을 제공합니다.

- **플랫폼:** Android / iOS
- **프레임워크:** Flutter (Dart SDK ^3.4.0)
- **AI 엔진:** OpenAI GPT-5.2 Vision API
- **백엔드:** Supabase (인증, 프로필, 매칭, 채팅)
- **광고:** Google AdMob
- **지원 언어:** 한국어(기본), 영어, 중국어

---

## 2. 핵심 기능

### 2.1 손금 분석 (Palm Reading)
- 카메라/갤러리에서 손 이미지 촬영
- 왼손/오른손 선택
- GPT-5.2 Vision으로 손금 이미지 분석
- 구조화된 결과(8~9개 섹션) 표시

### 2.2 오늘의 운세 (Today Fortune)
- 프로필(생년월일, 이름, 성별) + 바이오리듬 데이터 기반
- GPT가 6~7개 섹션(감정, 인간관계, 직장, 재물, 건강, 성장, 행운요소) 생성
- 프로필 완성 필수 (이름, 생년월일, 시간, 성별)

### 2.3 월간 운세 (Monthly Fortune)
- 프로필 + 선택 월 기반 분석
- 주간별 로드맵, 직장/건강/성장 등 7~8개 섹션

### 2.4 사주팔자 분석 (Saju Fortune)
- 생년월일시 기반 사주팔자(천간지지) 계산
- GPT가 9~10개 섹션(핵심에너지, 균형, 성격, 감정, 연애, 가족, 직업, 인생계절 등) 생성
- 생시(birthTime) 필수

### 2.5 바이오리듬 (Biorhythm)
- 생년월일 기반 수학적 계산 (sin 곡선)
- 3가지 주기: 신체(23일), 감성(28일), 지성(33일)
- 로컬 계산 (API 호출 없음)

### 2.6 궁합 분석 (Couple Compatibility)
- 두 사람의 손 이미지(1~4장) 입력
- GPT Vision으로 손금 기반 궁합 분석
- 7~8개 섹션(에너지, 성격, 감정, 소통, 친밀감, 마찰, 성장)

### 2.7 매칭 (Matching)
- Supabase에 저장된 프로필 기반
- 4차원 궁합 점수 계산 (별자리 25점 + 띠 25점 + 사주 30점 + 나이 20점)
- 상위 3명 후보 추천
- 매칭 요청/수락/거절

### 2.8 채팅 (Chat)
- 매칭 수락 후 실시간 메시징
- Supabase Realtime 기반

---

## 3. 아키텍처

### 3.1 전체 구조

```
┌─────────────────────────────────────────────────┐
│                    UI Layer                      │
│  Screens ←→ Widgets ←→ AppLocalizations          │
├─────────────────────────────────────────────────┤
│                 Service Layer                    │
│  ChatGPT │ UserProfile │ Supabase │ Compatibility│
│  Image   │ Ad          │ Language │ Report       │
├─────────────────────────────────────────────────┤
│                 Data Layer                       │
│  SharedPreferences │ Supabase DB │ File System   │
├─────────────────────────────────────────────────┤
│              External APIs                       │
│  OpenAI GPT-5.2 │ Google AdMob │ Supabase Auth   │
└─────────────────────────────────────────────────┘
```

### 3.2 상태 관리
- **Provider 패턴** (ChangeNotifier)
- `LanguageService` — 앱 전역 언어 상태
- `UserProfileService` — 사용자 프로필 상태

### 3.3 네비게이션

```
SplashScreen (2.5초)
    ↓ FadeRoute
MainShell (BottomNavigationBar - 5탭)
    ├─ 홈 (HomeScreen)
    ├─ 리딩 (ReadingsScreen)
    ├─ 매칭 (MatchingScreen)
    ├─ 채팅 (ChatListScreen)
    └─ 프로필 (ProfileScreen)
```

모든 화면 전환: `SlideUpRoute` (slide+fade, easeOutCubic, 300ms)

---

## 4. 파일 구조

```
lib/
├── main.dart                           # 앱 진입점, Provider 설정
├── config/
│   ├── app_colors.dart                # 색상 팔레트 (퍼플/블루 다크 테마)
│   ├── app_theme.dart                 # 디자인 토큰 (Spacing, Radius, Typography)
│   ├── api_keys.dart                  # OpenAI API 키
│   └── supabase_config.dart           # Supabase 연결 정보
│
├── models/
│   ├── fortune_result.dart            # AI 응답 구조체 (FortuneResult, FortuneSection)
│   └── hand_insight_models.dart       # 손금 관련 enum, 데이터 클래스
│
├── services/
│   ├── chatgpt_service.dart           # GPT-5.2 API 통합 (6가지 분석 유형)
│   ├── user_profile_service.dart      # 프로필 관리 + 바이오리듬 + 사주 계산
│   ├── compatibility_service.dart     # 4차원 궁합 점수 계산
│   ├── supabase_service.dart          # DB 연동 (프로필/매칭/채팅)
│   ├── language_service.dart          # i18n 관리
│   ├── image_service.dart             # 이미지 촬영/선택/Base64 변환
│   ├── ad_service.dart                # AdMob (배너/전면/리워드)
│   └── report_service.dart            # 사용자 피드백 제출
│
├── screens/
│   ├── splash_screen.dart             # 스플래시 (2.5초 페이드인)
│   ├── main_shell.dart                # 하단 탭 네비게이션 (IndexedStack)
│   ├── home_screen.dart               # 홈 허브 (기능 목록)
│   ├── readings_screen.dart           # 리딩 허브
│   ├── profile_screen.dart            # 프로필 편집
│   ├── hand_insight_screen.dart       # 손금 이미지 선택
│   ├── hand_insight_result_screen.dart # 손금 결과 표시
│   ├── today_fortune_screen.dart      # 오늘의 운세
│   ├── monthly_fortune_screen.dart    # 월간 운세
│   ├── biorhythm_screen.dart          # 바이오리듬 차트
│   ├── couple_compatibility_screen.dart # 궁합 분석
│   ├── saju_fortune_screen.dart       # 사주팔자 분석
│   ├── fortune_screen.dart            # 범용 운세 화면 (StreamBuilder 진행률)
│   ├── matching/
│   │   ├── matching_screen.dart       # 매칭 후보 브라우징
│   │   ├── match_requests_screen.dart # 받은 요청/수락 알림
│   │   └── user_profile_detail_screen.dart # 상대 프로필 상세
│   └── chat/
│       ├── chat_list_screen.dart      # 채팅 목록
│       └── chat_screen.dart           # 실시간 메시지
│
├── widgets/
│   ├── fortune_result_view.dart       # 운세 결과 UI (애니메이션 점수, 확장 카드)
│   ├── common_states.dart             # 공통 위젯 (로딩/에러/프로필필요)
│   └── snow_background.dart           # 눈 효과 애니메이션
│
├── utils/
│   └── page_transitions.dart          # 화면 전환 (SlideUpRoute, FadeRoute)
│
└── l10n/
    ├── app_ko.arb / app_en.arb / app_zh.arb  # 번역 파일 (200+ 키)
    └── app_localizations*.dart                 # 생성된 코드
```

---

## 5. 서비스 상세

### 5.1 ChatGPTService

| 메서드 | 입력 | AI 프롬프트 섹션 수 | maxTokens |
|--------|------|-------------------|-----------|
| `analyzePalm()` | 프로필 + 손 이미지 1~2장 | 8~9 | 20,480 |
| `generateTodayFortune()` | 프로필 + 바이오리듬 | 6~7 | 20,480 |
| `generateMonthlyFortune()` | 프로필 + 월 | 7~8 | 20,480 |
| `analyzeSajuFortune()` | 프로필 (생시 필수) | 9~10 | 20,480 |
| `analyzeCoupleCompatibility()` | 손 이미지 2장 | 7~8 | 20,480 |
| `analyzeCoupleFullHandCompatibility()` | 손 이미지 4장 | 7~8 | 20,480 |

**응답 JSON 구조:**
```json
{
  "title": "분석 제목",
  "overall_summary": "5~7문장 종합 요약",
  "overall_score": 0-100,
  "sections": [{
    "icon": "mood|people|work|health|...",
    "title": "섹션 제목",
    "summary": "2~3문장",
    "detail": "5~8문장 전문 분석",
    "score": 0-100,
    "tags": ["키워드"],
    "sub_details": [{"label": "포인트", "value": "설명"}],
    "advice": "맞춤 조언"
  }],
  "action_item": {"title": "종합 조언", "description": "..."},
  "keywords": ["핵심키워드"]
}
```

### 5.2 UserProfileService

**프로필 데이터:**
```dart
String? name, chineseName, gender, country
DateTime? birthDate
TimeOfDay? birthTime
File? leftHandImage, rightHandImage
```

**파생 데이터 (로컬 계산):**
- `age` — 만 나이
- `zodiacSign` — 서양 별자리 (양자리~물고기자리)
- `chineseZodiac` — 12지신 (쥐~양)
- `fourPillars` — 사주팔자 (년/월/일/시 천간지지, 3개 언어)
- `getBiorhythm(date)` — 신체/감성/지성 사인 곡선 값

### 5.3 CompatibilityService

**4차원 궁합 점수 (총 100점):**

| 차원 | 배점 | 계산 방식 |
|------|------|-----------|
| 별자리 (Zodiac) | 25점 | 같은 원소(25) > 상합(20) > 상충(5) > 보통(15) |
| 띠 (Chinese Zodiac) | 25점 | 삼합(25) > 육합(22) > 상충(5) > 보통(15) |
| 사주 (Saju) | 30점 | 일주(12) > 년/월/시주(각 6점) — 천간·지지 조화 기반 |
| 나이 (Age) | 20점 | 0~3세(20) > 3~6세(15) > 6~10세(10) > 10세+(5) |

---

## 6. 데이터 흐름

### 6.1 운세 분석 흐름
```
사용자 → 화면 진입 → 프로필 확인
  ↓ (프로필 없으면 AppProfileRequiredScreen 표시)
프로필 + 이미지(선택) → ChatGPTService
  ↓ (HTTP POST to OpenAI)
JSON 응답 → FortuneResult.parse()
  ↓
FortuneResultView (애니메이션 점수 + 확장 카드)
```

### 6.2 매칭 흐름
```
MatchingScreen 진입
  → SupabaseService.syncLocalProfile()
  → SupabaseService.getPotentialMatches()
    → 이성 프로필 조회 (기존 매칭 제외)
    → CompatibilityService.calculateOverallScore() (각 후보)
    → 점수순 정렬, 상위 3명 반환
  → 카드 표시
  → "요청" 탭 → SupabaseService.requestMatch()
```

### 6.3 채팅 흐름
```
ChatListScreen → SupabaseService.getMyMatches()
  → 수락된 매칭 목록 표시
  → ChatScreen 진입
    → SupabaseService.getMessagesStream() (실시간)
    → 메시지 입력 → SupabaseService.sendMessage()
```

---

## 7. 디자인 시스템

### 7.1 색상
- **Primary:** #6D5CFF (퍼플)
- **Accent:** #5B8DFF (블루)
- **Background:** #0F111A → #1A1F3A (그라데이션)
- **Card:** rgba(255,255,255,0.06)
- **텍스트:** 흰색(primary) / #9CA3AF(secondary) / #6B7280(tertiary)

### 7.2 타이포그래피
| 스타일 | 크기 | 두께 | 행간 |
|--------|------|------|------|
| headingLarge | 22 | bold | 1.3 |
| headingMedium | 18 | bold | 1.3 |
| headingSmall | 16 | bold | 1.3 |
| bodyLarge | 15 | normal | 1.5 |
| bodyMedium | 14 | normal | 1.5 |
| bodySmall | 13 | normal | 1.4 |
| labelLarge | 15 | w600 | 1.3 |
| caption | 12 | normal | 1.3 |

### 7.3 간격 & 반경
- **Spacing:** xs(4) sm(8) md(12) lg(16) xl(20) xxl(24) xxxl(32)
- **Radius:** sm(8) md(12) lg(16) xl(20)
- **최소 터치 영역:** 48px

---

## 8. 외부 의존성

| 패키지 | 용도 | 버전 |
|--------|------|------|
| provider | 상태 관리 | ^6.1.2 |
| image_picker | 이미지 촬영/선택 | ^1.0.4 |
| camera | 카메라 접근 | ^0.10.5+5 |
| http | OpenAI API 호출 | ^1.1.0 |
| dio | HTTP 클라이언트 | ^5.3.2 |
| shared_preferences | 로컬 저장소 | ^2.2.2 |
| supabase_flutter | 백엔드 (DB/Auth/Realtime) | ^2.5.6 |
| google_mobile_ads | 광고 | ^5.1.0 |
| share_plus | 결과 공유 | ^7.2.2 |
| intl | i18n 유틸리티 | any |

---

## 9. Supabase 테이블 구조

### profiles
| 컬럼 | 타입 | 설명 |
|------|------|------|
| id | uuid | PK (Supabase auth ID) |
| name | text | 이름 |
| gender | text | 성별 (남성/여성) |
| birth_date | text | 생년월일 |
| birth_time | text | 생시 |
| country | text | 국가 |
| chinese_name | text | 한자 이름 |
| saju_year_stem/branch | text | 사주 년주 |
| saju_month_stem/branch | text | 사주 월주 |
| saju_day_stem/branch | text | 사주 일주 |
| saju_hour_stem/branch | text | 사주 시주 |
| zodiac_sign | text | 별자리 |
| chinese_zodiac | text | 띠 |

### matches
| 컬럼 | 타입 | 설명 |
|------|------|------|
| id | uuid | PK |
| requester_id | uuid | 요청자 |
| target_id | uuid | 대상자 |
| status | text | pending / accepted / rejected |
| compatibility_score | int | 궁합 점수 |
| created_at | timestamp | 생성 시간 |

### messages
| 컬럼 | 타입 | 설명 |
|------|------|------|
| id | uuid | PK |
| match_id | uuid | FK → matches |
| sender_id | uuid | 발신자 |
| content | text | 메시지 내용 |
| created_at | timestamp | 전송 시간 |

---

## 10. 빌드 & 배포

### Android
```bash
flutter build appbundle --release
# → build/app/outputs/bundle/release/app-release.aab
```

### iOS
```bash
cd ios && pod install
flutter build ios --release --no-codesign
# Xcode에서 서명 후 배포
```

### 로컬라이제이션 갱신
```bash
flutter gen-l10n
```
