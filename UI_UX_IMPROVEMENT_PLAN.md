# Fortella UI/UX 종합 개선 플랜

> 사용자 심리, 리텐션, 수익 전환을 고려한 심층 UX 재설계

---

## 1. 현재 상태 진단

### 구조적 문제
- `HomeScreen`과 `ReadingsScreen`이 동일한 6개 기능 네비게이션 제공 → **100% 중복**
- `ReadingsScreen`은 홈의 열화 복제판 (Hero 카드 없음, 사주 누락)
- 3탭 중 2탭이 같은 역할 → 탭 존재 의미 소실

### 사용자 경험 문제
- 프로필 미완성 시 데일리 인사이트가 **완전히 숨겨짐** (존재 자체를 모름)
- 프로필 필요 기능 진입 후에야 "프로필이 필요합니다" 오류
- Hero 카드가 항상 손금만 프로모션 → 나머지 5개 기능 발견성 저하
- AI 리포트 결과를 **저장/재열람할 방법 전무** → 화면 닫으면 사라짐
- 광고를 결과 보기 전에 강제 시청 → "가치를 모른 채 대가 지불"

### 데이터 흐름 문제
- `FortuneResult`가 화면 내부 State에만 존재, 영속성 없음
- 결과 캐시/히스토리 서비스 미구현
- 각 화면이 독립적으로 `AdService`, `ChatGPTService` 호출, 공통 흐름 없음

---

## 2. 정보 구조(IA) 재설계

### 3탭 유지, 역할 완전 분리

```
MainShell (BottomNavigationBar 3탭)
├── [탭1] 홈 (Today)          → 개인화된 오늘의 대시보드
│   ├── 동적 Hero 카드 (상황별 로테이션)
│   ├── 오늘의 운세 미니 카드 (프로필 있을 때)
│   ├── 바이오리듬 스냅샷 (프로필 있을 때)
│   ├── 추천 리딩 섹션
│   ├── 프로필 완성 유도 배너 (프로필 없을 때)
│   └── 최근 리포트 미리보기 (1~2개)
│
├── [탭2] 탐색 (Explore)      → 모든 분석 기능의 진입점
│   ├── 카테고리: AI 분석 (손금, 궁합, 사주)
│   ├── 카테고리: 데일리 (오늘운세, 월간운세, 바이오리듬)
│   └── 각 카드에 "NEW" / "프로필 필요" 배지
│
└── [탭3] 내 리포트 (My Reports) → 결과 아카이브 + 프로필
    ├── 프로필 카드 (요약 + 편집 버튼)
    ├── 저장된 리포트 목록 (날짜순)
    ├── 잠금된 프리미엄 리포트
    └── 설정 (언어, 앱 정보)
```

### 탭별 차별화 원칙

| 구분 | 탭1 홈(Today) | 탭2 탐색(Explore) | 탭3 내 리포트 |
|------|-------------|-----------------|-------------|
| 핵심 질문 | "오늘 나에게 어떤 인사이트가?" | "어떤 분석을 해볼까?" | "지금까지 받은 결과는?" |
| 콘텐츠 성격 | 개인화/시간 민감 | 기능 카탈로그 | 영속적 결과물 |
| 변경 빈도 | 매일 변함 | 거의 고정 | 사용할수록 증가 |
| 프로필 의존도 | 높음 (개인화 핵심) | 낮음 (목록은 항상 표시) | 중간 |

### 왜 이 구조인가

1. **역할 명확성**: 각 탭이 서로 다른 사용자 의도에 응답
2. **리텐션 메커닉**: 홈의 시간 민감 콘텐츠가 매일 앱을 열게 만듦
3. **수익화 자연스러움**: 내 리포트에 "잠금된 프리미엄 리포트" 노출 가능
4. **성장 가시화**: 리포트가 쌓이는 게 보이면 앱에 대한 투자 감각 형성

---

## 3. 홈 화면 재설계

### 레이아웃 구조

```
┌─────────────────────────────┐
│  인사말 (이름/시간대별)  [🌐] │  ← 언어 선택만
├─────────────────────────────┤
│                              │
│  [동적 Hero 카드]             │  ← 상황별 로테이션
│  (손금/궁합/사주 중 하나)      │
│                              │
├─────────────────────────────┤
│  [프로필 완성 배너]            │  ← 미완성 시만 표시
│  "프로필을 완성하면 매일        │
│   맞춤 운세를 받을 수 있어요"   │
│  [60% 진행바] [지금 완성하기]  │
├─────────────────────────────┤
│  📊 오늘의 인사이트             │  ← 프로필 있을 때
│  ┌──────────┬──────────┐     │
│  │ 오늘 운세 │ 바이오리듬 │     │  ← 미니 카드 (점수만)
│  │  78점 ☀️  │ ▲▼━     │     │
│  │ [더보기]  │ [더보기]  │     │
│  └──────────┴──────────┘     │
├─────────────────────────────┤
│  ✨ 추천 리딩                  │  ← 항상 표시
│  ┌─────────────────────┐     │
│  │ 시도해보지 않은 분석:  │     │
│  │ 🤚 손금 분석          │     │
│  └─────────────────────┘     │
├─────────────────────────────┤
│  📋 최근 리포트                │  ← 리포트 있을 때만
│  ┌─────────────────────┐     │
│  │ 사주 분석 · 3월 8일   │     │
│  │ 점수: 82 · 더보기 →  │     │
│  └─────────────────────┘     │
└─────────────────────────────┘
```

### 동적 Hero 카드 로직

현재는 항상 손금 분석만 프로모션. 상황별 로테이션으로 변경:

```
우선순위:
1. 신규 사용자 (프로필 없음) → "프로필 설정하고 맞춤 운세 받기"
2. 프로필 있지만 손금 이미지 없음 → "손금 분석 시작하기"
3. 오늘 운세 미확인 → "오늘의 운세 확인하기"
4. 월초 (1~3일) → "이번 달 월간 운세"
5. 궁합 미사용 → "관계 분석해보기"
6. 기본값 → 손금 분석
```

### 오늘의 인사이트 미니 카드

프로필 완성 사용자에게 **자동으로** 바이오리듬 스냅샷 표시.
바이오리듬은 AI 호출 없이 로컬 계산 가능 → 비용 0.
오늘의 운세는 캐시 있으면 점수+1줄 요약, 없으면 CTA 버튼 표시.

### 화면 공간 배분

| 영역 | 화면 비율 | 이유 |
|------|----------|------|
| 헤더 (인사말 + 언어) | 8% | 최소한의 맥락 설정 |
| 동적 Hero 카드 | 22% | 가장 중요한 CTA |
| 프로필 배너 / 오늘 인사이트 | 20% | 리텐션 핵심 영역 |
| 추천 리딩 | 25% | 기능 발견과 전환 유도 |
| 최근 리포트 | 15% | 앱 가치 인식 |
| 여백 | 10% | 시각적 여유 |

---

## 4. 탐색(Explore) 탭 — ReadingsScreen 대체

### 레이아웃

```
┌─────────────────────────────┐
│  탐색                        │
│  "당신의 운명을 읽어보세요"    │
├─────────────────────────────┤
│  🔮 AI 분석                  │
│  ┌─────────┬─────────┐      │
│  │ 🤚 손금  │ ❤️ 궁합  │      │  ← 2열 그리드
│  ├─────────┼─────────┤      │
│  │ ✨ 사주  │         │      │
│  └─────────┴─────────┘      │
├─────────────────────────────┤
│  📊 데일리 인사이트            │
│  ┌─────────┬─────────┐      │
│  │ ☀️ 오늘  │ 📅 월간  │      │
│  │ 🔒프로필 │ 🔒프로필 │      │  ← 프로필 미완성 시 배지
│  ├─────────┼─────────┤      │
│  │ 📈바이오 │         │      │
│  │ 리듬    │         │      │
│  └─────────┴─────────┘      │
└─────────────────────────────┘
```

핵심 차별점:
- 프로필 미완성 시 기능을 **숨기지 않고** 잠금 배지와 함께 표시
- 탭하면 바텀시트로 "프로필 완성하면 사용 가능" + [프로필 설정] 버튼
- 사주 분석 누락 버그 수정
- 각 카드에 "NEW" / 사용 횟수 배지

---

## 5. 내 리포트(My Reports) 탭 — 신규 화면

```
┌─────────────────────────────┐
│  ┌─────────────────────┐    │
│  │ 👤 [이름]            │    │  ← 프로필 요약 카드
│  │ 생년월일 · 별자리     │    │
│  │ 프로필 60% 완성      │    │
│  │ [프로필 편집]         │    │
│  └─────────────────────┘    │
├─────────────────────────────┤
│  📋 내 리포트 (3)            │
│  ┌─────────────────────┐    │
│  │ ✨ 사주 정밀 분석      │    │
│  │ 2026.03.08 · 82점    │    │
│  │ [다시 보기]           │    │
│  ├─────────────────────┤    │
│  │ 🤚 손금 분석          │    │
│  │ 2026.03.07 · 75점    │    │
│  ├─────────────────────┤    │
│  │ 🔒 손금 프리미엄 리포트│    │  ← Phase 3 인앱결제
│  │ ₩7,900으로 전체 해제  │    │
│  └─────────────────────┘    │
├─────────────────────────────┤
│  ⚙️ 설정                     │
│  언어 선택                    │
│  앱 정보 · 개인정보 처리방침   │
└─────────────────────────────┘
```

---

## 6. 온보딩 플로우

### 최초 실행 플로우

```
SplashScreen (2.5초)
└── 최초 실행 체크 (SharedPreferences 'onboarding_complete')
    ├── false → OnboardingScreen (3 페이지)
    │   ├── Page 1: "AI가 당신의 운명을 읽어드립니다"
    │   ├── Page 2: "프로필을 설정하면 매일 맞춤 운세를 받아요"
    │   └── Page 3: "지금 바로 시작해보세요"
    │       ├── [프로필 설정하기] → ProfileScreen → MainShell
    │       └── [나중에 할게요] → MainShell
    └── true → MainShell
```

### 첫 번째 리딩 가이드

온보딩 후 홈 진입 시 코치 마크로 Hero 카드 가리킴:
"여기를 눌러 첫 번째 분석을 시작해보세요!"

---

## 7. 기능 발견(Feature Discovery)

### 사용 이력 추적

```dart
// lib/services/feature_usage_service.dart
class FeatureUsageService {
  // SharedPreferences 기반
  // feature_palm_count, feature_compatibility_count, ...
  // feature_palm_last_used: DateTime, ...
}
```

### 추천 로직 (홈 "추천 리딩" 섹션)

1. **미사용 기능 우선**: 한 번도 사용하지 않은 기능에 "NEW" 배지
2. **시간 기반**: 월초에 월간 운세, 아침에 오늘 운세
3. **프로필 기반**: 프로필 완성 후 사주 분석 추천
4. **최근 미사용**: 7일 이상 미사용 기능 "다시 해보기"

---

## 8. 결과 히스토리 시스템

### 데이터 모델

```dart
class ReportHistory {
  final String id;
  final ReportType type;     // palm, compatibility, saju, todayFortune, ...
  final DateTime createdAt;
  final FortuneResult result;
  final bool isPremium;
  final bool isLocked;
  final Map<String, dynamic>? metadata;
}
```

### 저장 서비스

```dart
class ReportHistoryService extends ChangeNotifier {
  Future<void> saveReport(ReportHistory report);
  List<ReportHistory> getReports({ReportType? type, int limit = 20});
  ReportHistory? getLatestReport(ReportType type);
  Future<void> deleteReport(String id);
  int get totalReportCount;
}
```

### 기존 화면 통합

각 분석 화면에서 AI 결과를 받으면 자동으로 저장:

```dart
// 예: saju_fortune_screen.dart
setState(() {
  _fortuneResult = result;
  _isLoading = false;
});
// 히스토리 저장 추가 (1줄)
ReportHistoryService().saveReport(ReportHistory(
  type: ReportType.saju, createdAt: DateTime.now(), result: result,
));
```

---

## 9. 수익화 UX 개선

### 현재 문제

```
현재: 광고 시청 → AI 분석 → 결과 표시
문제: 가치를 모른 채 30초 광고 강제 시청 → 높은 이탈률
```

### 개선된 흐름 (PLAN_v2.md Phase 3 연동)

```
분석 요청 → AI 호출 (Free 프롬프트, 3~4k 토큰)
    ↓
부분 결과 표시 (상위 2섹션 + 총점)     ← 가치를 먼저 보여줌
    ↓
잠금 섹션 표시
  ├── "광고 보고 1섹션 더 열기" (하루 3~5회)
  └── "전체 리포트 구매" (₩3,900~)
```

**핵심 원칙: 가치 우선, 결제 후순**

### FortuneResultView 변경

```dart
enum AccessLevel { free, adUnlocked, premium }

class FortuneResultView extends StatefulWidget {
  final FortuneResult result;
  final AccessLevel accessLevel;       // 추가
  final int freeVisibleSections;       // 기본 2
  final int adUnlockedSections;        // 광고로 추가 해제된 수
  final VoidCallback? onWatchAd;       // 광고 해제 콜백
  final VoidCallback? onPurchase;      // 구매 콜백
  final VoidCallback? onShare;
}
```

### 잠금 해제 UI

```
┌─────────────────────────────┐
│  🔒 재물운                    │
│  이 섹션은 잠겨 있습니다       │
│                              │
│  [▶ 광고로 열기 (2/3)]  [💎 구매] │
│                              │
│  * 하루 3회까지 광고로 해제 가능│
└─────────────────────────────┘
```

### 광고 시점 변경

```
현재: 분석 시작 전 강제 리워드 광고
변경: 분석 완료 후 선택적 리워드 광고 (추가 섹션 해제 시에만)
```

→ PLAN_v2.md 광고 정책 "분석 시작 전 강제 광고 금지"와 일치

---

## 10. 프로필 완성 유도

### 프로필 완성도 계산

```dart
double get profileCompletionPercent {
  int filled = 0;
  int total = 6; // name, birthDate, birthTime, gender, country, palmImage
  if (name != null && name!.isNotEmpty) filled++;
  if (birthDate != null) filled++;
  if (birthTime != null) filled++;
  if (gender != null) filled++;
  if (country != null) filled++;
  if (hasPalmImages) filled++;
  return filled / total;
}
```

### 유도 터치포인트 (5곳)

1. **홈 화면 배너**: 프로필 미완성 시 "완성하면 매일 운세 받기" + 진행바 + CTA
2. **탐색 탭 배지**: 데일리 기능에 "🔒 프로필 필요" 표시
3. **분석 화면 내**: 바텀시트로 **간편 프로필 입력** (전체 ProfileScreen 대신)
4. **내 리포트 탭**: 상단 프로필 카드에 완성도 표시
5. **결과 후 넛지**: "프로필 추가하면 사주 분석도 가능해요" 배너

### 점진적 프로필 수집

기능별 **최소 요구 정보**만 수집하는 인라인 바텀시트:

| 기능 | 최소 필요 정보 |
|------|-------------|
| 손금 분석 | 없음 (사진만) |
| 궁합 분석 | 없음 (사진만) |
| 사주 분석 | 이름, 생년월일, 출생시간, 성별 |
| 오늘 운세 | 위 + 손금 이미지 |
| 바이오리듬 | 생년월일 |

```
기존: ProfileScreen으로 이동 → 전체 입력 → 돌아와야 함
개선: 바텀시트에서 필요한 필드만 → 바로 분석 시작
```

---

## 11. 네비게이션 효율

### 시나리오별 탭 수 비교

| 시나리오 | 현재 | 개선 후 |
|---------|------|--------|
| 손금 분석 시작 | 1탭 | 1탭 (동일) |
| 오늘 운세 보기 (프로필 有) | 1탭 | **0탭** (홈 미니카드) |
| 이전 결과 다시 보기 | **불가능** | 1탭 (내 리포트) |
| 프로필 수정 | 2탭 | 1탭 |

### 뒤로가기 흐름 개선

분석 결과가 자동 저장되므로 뒤로 가도 "내 리포트"에서 재열람 가능.
나가기 시: "결과가 저장되었습니다. 내 리포트에서 다시 볼 수 있어요."

---

## 12. 구현 순서

### Phase A: 기반 서비스 (1주)
1. `ReportHistoryService` 구현 (결과 저장/조회)
2. `FeatureUsageService` 구현 (사용 이력 추적)
3. `FortuneResult.toJson()` 추가
4. `ReportHistory` 모델 생성

### Phase B: 네비게이션 구조 변경 (3일)
1. `MainShell` 탭 구조 변경 (Home/Explore/MyReports)
2. `ReadingsScreen` → `ExploreScreen` 전환
3. `MyReportsScreen` 신규 생성
4. `ProfileScreen`은 서브 화면으로 변경

### Phase C: 홈 화면 개편 (3일)
1. 동적 Hero 카드 로직
2. 오늘의 인사이트 미니 카드
3. 프로필 완성 배너
4. 추천 리딩 섹션
5. 최근 리포트 미리보기

### Phase D: 결과 저장 연동 (2일)
1. 각 분석 화면에 저장 호출 추가 (6개 화면)
2. `ReportDetailScreen` 생성
3. `MyReportsScreen` 리포트 목록 연동

### Phase E: 온보딩 + 프로필 유도 (3일)
1. `OnboardingScreen` 생성
2. `QuickProfileSheet` 위젯
3. 프로필 필요 화면에 바텀시트 연동

### Phase F: 수익화 UX 개선 (PLAN_v2 Phase 3과 병행)
1. 광고 시점 변경 (결과 후 선택적)
2. `FortuneResultView` 잠금 섹션 로직
3. `LockedSectionCard` 위젯

---

## 13. 파일 변경 목록

### 신규 생성

| 파일 | 목적 |
|------|------|
| `lib/screens/explore_screen.dart` | 탐색 탭 (ReadingsScreen 대체) |
| `lib/screens/my_reports_screen.dart` | 내 리포트 탭 |
| `lib/screens/report_detail_screen.dart` | 리포트 상세 보기 |
| `lib/screens/onboarding_screen.dart` | 최초 실행 온보딩 |
| `lib/models/report_history.dart` | 리포트 히스토리 모델 |
| `lib/services/report_history_service.dart` | 리포트 저장/조회 |
| `lib/services/feature_usage_service.dart` | 기능 사용 이력 추적 |
| `lib/services/hero_card_service.dart` | 동적 Hero 카드 로직 |
| `lib/widgets/quick_profile_sheet.dart` | 간편 프로필 바텀시트 |
| `lib/widgets/locked_section_card.dart` | 잠금 섹션 카드 |
| `lib/widgets/profile_completion_banner.dart` | 프로필 유도 배너 |
| `lib/widgets/mini_insight_card.dart` | 홈 미니 인사이트 카드 |

### 주요 수정

| 파일 | 변경 내용 |
|------|---------|
| `main_shell.dart` | 3탭 재구성 (Home/Explore/MyReports) |
| `home_screen.dart` | 전면 재설계 |
| `splash_screen.dart` | 온보딩 분기 추가 |
| `fortune_result.dart` | `toJson()` 추가 |
| `user_profile_service.dart` | `profileCompletionPercent` 추가 |
| `fortune_result_view.dart` | `accessLevel` + 잠금 섹션 |
| `main.dart` | 새 서비스 Provider 등록 |
| 6개 분석 화면 | 결과 저장 + 광고 시점 변경 |
| `app_ko/en/zh.arb` | 온보딩, 탐색, 리포트 관련 키 추가 |

### 삭제

| 파일 | 이유 |
|------|------|
| `readings_screen.dart` | `explore_screen.dart`로 대체 |
