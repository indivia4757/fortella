# Fortella 개선 계획: 인앱결제 + 웹 지원

## 현재 상태 요약

| 항목 | 현황 |
|------|------|
| 수익모델 | AdMob 리워드 광고만 (6개 화면에서 광고 시청 후 기능 해금) |
| 플랫폼 | iOS, Android만 지원 |
| 인증 | Supabase 익명 인증 |
| 결제 | 없음 |
| API 키 | 소스코드에 하드코딩 (보안 이슈) |
| 웹 차단 요소 | google_mobile_ads, camera, dart:io, path_provider, MethodChannel |

---

## Phase 1: 수익모델 재설계 + 인앱결제 (2~3주)

### 1-1. 프리미엄 티어 설계

**Free 사용자:**
- 오늘의 운세: 1일 1회 무료 (이후 광고 시청 또는 결제)
- 손금 분석: 광고 시청 후 이용
- 사주 운세: 광고 시청 후 이용
- 바이오리듬: 무료 (유입 유지용)
- 매칭: 3명까지 무료
- 채팅: 무료

**Premium 사용자 (구독):**
- 모든 분석 무제한
- 광고 완전 제거
- 이달의 운세 독점 기능
- 커플 호환성 상세 분석
- 매칭 무제한
- 우선 매칭 노출

**크레딧(소모형) 옵션:**
- 1회 분석권: ₩1,100 (또는 $0.99)
- 5회 분석권: ₩4,400 (또는 $3.99)
- 구독과 병행 가능 (구독 안 하는 유저용)

### 1-2. 구독 상품 설계

| 상품 | 가격(안) | 기간 |
|------|---------|------|
| 주간 프리미엄 | ₩2,500 / $1.99 | 7일 |
| 월간 프리미엄 | ₩6,500 / $4.99 | 30일 |
| 연간 프리미엄 | ₩49,000 / $39.99 | 365일 |

### 1-3. 구현 작업

#### 새로 만들 파일:

```
lib/
  services/
    purchase_service.dart        # 인앱결제 핵심 로직
    entitlement_service.dart     # 구독/크레딧 상태 관리
  models/
    subscription_models.dart     # UserTier, CreditBalance, SubscriptionStatus
  screens/
    paywall_screen.dart          # 결제 유도 화면 (구독 + 크레딧)
    subscription_manage_screen.dart  # 구독 관리 화면
  widgets/
    premium_badge.dart           # 프리미엄 사용자 뱃지
    usage_limit_banner.dart      # "오늘 N회 남음" 배너
```

#### 수정할 파일:

| 파일 | 변경 내용 |
|------|----------|
| `pubspec.yaml` | `in_app_purchase: ^3.1.0` 또는 `purchases_flutter` (RevenueCat) 추가 |
| `lib/main.dart` | PurchaseService, EntitlementService Provider 등록 |
| `lib/services/ad_service.dart` | Premium 유저일 때 광고 스킵 로직 추가 |
| `lib/screens/today_fortune_screen.dart` | 광고 게이트 → EntitlementService 체크로 교체 |
| `lib/screens/monthly_fortune_screen.dart` | 동일 |
| `lib/screens/fortune_screen.dart` | 동일 |
| `lib/screens/couple_compatibility_screen.dart` | 동일 |
| `lib/screens/saju_fortune_screen.dart` | 동일 |
| `lib/screens/biorhythm_screen.dart` | 동일 |
| `lib/screens/matching/matching_screen.dart` | 무료 매칭 제한 로직 추가 |
| `lib/screens/profile_screen.dart` | 구독 상태 표시, 구독 관리 링크 |

#### Supabase 테이블 추가:

```sql
-- 구독 상태 관리
CREATE TABLE user_subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id),
  tier TEXT NOT NULL DEFAULT 'free',           -- free / premium
  platform TEXT,                                -- ios / android / web
  store_product_id TEXT,                        -- 스토어 상품 ID
  store_transaction_id TEXT,                    -- 스토어 거래 ID
  expires_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

-- 크레딧 (소모형 결제)
CREATE TABLE user_credits (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id),
  balance INT NOT NULL DEFAULT 0,
  updated_at TIMESTAMPTZ DEFAULT now()
);

-- 사용 기록 (무료 유저 일일 제한 추적)
CREATE TABLE usage_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id),
  feature TEXT NOT NULL,                        -- today_fortune, palm, saju...
  used_at TIMESTAMPTZ DEFAULT now()
);
```

#### EntitlementService 핵심 로직:

```dart
class EntitlementService extends ChangeNotifier {
  UserTier get currentTier;              // free / premium
  int get remainingCredits;              // 소모형 크레딧 잔액

  /// 기능 사용 가능 여부 체크
  Future<AccessResult> checkAccess(String feature) async {
    if (currentTier == UserTier.premium) return AccessResult.granted;
    if (remainingCredits > 0) return AccessResult.useCredit;
    if (await _hasFreeTierQuota(feature)) return AccessResult.freeQuota;
    return AccessResult.blocked;  // → Paywall 또는 광고 표시
  }
}
```

#### 기존 광고 게이트 교체 패턴:

```dart
// Before (현재):
await AdService.showRewardedAd(onRewarded: () => _generateFortune());

// After (변경):
final access = await entitlementService.checkAccess('today_fortune');
switch (access) {
  case AccessResult.granted:
  case AccessResult.freeQuota:
    await _generateFortune();
    break;
  case AccessResult.useCredit:
    await entitlementService.consumeCredit();
    await _generateFortune();
    break;
  case AccessResult.blocked:
    final result = await Navigator.push(context,
      MaterialPageRoute(builder: (_) => const PaywallScreen()));
    if (result == true) await _generateFortune();
    break;
}
```

---

## Phase 2: 웹 지원 기반 작업 (2~3주)

### 2-1. 플랫폼 추상화 레이어

`dart:io`를 직접 사용하는 6개 서비스/화면을 플랫폼 독립적으로 리팩토링.

#### 새로 만들 파일:

```
lib/
  services/
    platform/
      platform_service.dart          # 추상 인터페이스
      platform_service_mobile.dart   # dart:io 기반 (iOS/Android)
      platform_service_web.dart      # dart:html 기반 (Web)
    storage/
      image_storage_service.dart     # 추상 인터페이스
      image_storage_mobile.dart      # File 기반 로컬 저장
      image_storage_web.dart         # Supabase Storage 사용
    ads/
      ad_service_interface.dart      # 추상 인터페이스
      ad_service_mobile.dart         # 기존 AdMob 로직
      ad_service_web.dart            # 웹 광고 (빈 구현 또는 자체 광고)
```

#### 핵심 변경:

| 현재 문제 | 해결 방법 |
|-----------|----------|
| `dart:io` File 직접 사용 | `ImageStorageService` 추상화, 조건부 import |
| `Platform.isAndroid/isIOS` | `kIsWeb` + `defaultTargetPlatform` 사용 |
| 로컬 파일 경로로 이미지 저장 | 웹: Supabase Storage에 업로드, URL 참조 |
| `google_mobile_ads` 웹 미지원 | 인터페이스 추상화, 웹에서는 no-op 또는 자체 광고 |
| `camera` 패키지 웹 미지원 | 웹: `image_picker` (파일 선택)만 지원, 카메라는 모바일 전용 |
| `MethodChannel` (HandLandmark) | 웹: JavaScript interop 또는 TensorFlow.js 연동 |

#### 조건부 Import 패턴:

```dart
// lib/services/storage/image_storage_service.dart
import 'image_storage_mobile.dart'
    if (dart.library.html) 'image_storage_web.dart';
```

### 2-2. 이미지 처리 웹 대응

```
현재: 카메라 촬영 → File 저장 → base64 변환 → API 전송
웹:   파일 업로드 → Uint8List → base64 변환 → API 전송
                  → Supabase Storage 백업
```

- `image_picker_for_web`은 자동 포함됨 (federated plugin)
- 카메라 직접 촬영은 웹에서 지원 불가 → 갤러리 업로드만 허용
- `XFile` 통일 인터페이스 사용 (File 대신)

### 2-3. API 키 보안 (웹 필수)

웹 배포 시 소스코드에 API 키가 노출되므로 반드시 서버사이드로 이동.

```
현재: Flutter앱 → OpenAI API 직접 호출 (키 노출)
변경: Flutter앱 → Supabase Edge Function → OpenAI API
```

#### 새로 만들 파일:

```
supabase/
  functions/
    generate-fortune/
      index.ts                  # OpenAI API 프록시
    verify-purchase/
      index.ts                  # 결제 검증 (서버사이드)
```

#### Supabase Edge Function 예시:

```typescript
// supabase/functions/generate-fortune/index.ts
Deno.serve(async (req) => {
  const { prompt, images, maxTokens } = await req.json();
  const authHeader = req.headers.get('Authorization');
  // Supabase JWT 검증 → 구독/크레딧 확인 → OpenAI 호출
  // API 키는 Supabase 환경변수에만 저장
});
```

### 2-4. 웹 빌드 설정

```yaml
# pubspec.yaml 변경
dependencies:
  # 조건부 의존성 (웹 호환)
  image_picker: ^1.0.4         # 웹 지원됨
  # camera: ^0.10.5+5          # 웹 미지원 → 조건부 사용
  universal_html: ^2.2.4       # dart:html 대체
```

```bash
# 웹 빌드 명령
flutter build web --release --web-renderer canvaskit
```

---

## Phase 3: UI/UX 개선 (1~2주)

### 3-1. 반응형 레이아웃

웹에서 넓은 화면을 활용하기 위한 레이아웃 개선.

```
lib/
  widgets/
    responsive/
      responsive_layout.dart     # 화면 크기별 분기
      desktop_shell.dart         # 데스크탑: 사이드바 네비게이션
      mobile_shell.dart          # 모바일: 하단 탭바 (기존)
```

#### 반응형 기준:

| 화면 너비 | 레이아웃 |
|-----------|----------|
| < 600px | 모바일 (현재 그대로) |
| 600~1200px | 태블릿 (2-column grid) |
| > 1200px | 데스크탑 (사이드바 + 넓은 콘텐츠) |

#### MainShell 변경:

```dart
// lib/screens/main_shell.dart
@override
Widget build(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width > 1200) return DesktopShell(pages: _pages);
  if (width > 600) return TabletShell(pages: _pages);
  return MobileShell(pages: _pages);  // 현재 BottomNavigationBar
}
```

### 3-2. Paywall 화면 디자인

```
+------------------------------------------+
|          Fortella Premium                 |
|                                           |
|    [현재 사용 중인 기능의 미리보기]         |
|                                           |
|  +---------+  +---------+  +---------+   |
|  | 주간    |  | 월간    |  | 연간    |   |
|  | ₩2,500  |  | ₩6,500  |  | ₩49,000 |   |
|  |         |  | 인기!   |  | 65%할인 |   |
|  +---------+  +---------+  +---------+   |
|                                           |
|  또는 1회 분석권 ₩1,100                   |
|                                           |
|  [ 구독 시작하기 ]                        |
|  무료로 계속하기 (광고 시청)               |
+------------------------------------------+
```

### 3-3. 큰 화면 파일 리팩토링

| 파일 | 현재 | 조치 |
|------|------|------|
| `fortune_screen.dart` (1,380줄) | 단일 파일 | 위젯 분리 |
| `matching_screen.dart` (1,307줄) | 단일 파일 | 위젯 분리 |
| `couple_compatibility_screen.dart` (1,119줄) | 단일 파일 | 위젯 분리 |

---

## Phase 4: 인증 강화 (1주)

웹 지원 + 결제를 위해 익명 인증에서 실제 인증으로 전환.

### 변경 사항:

```
현재: Supabase 익명 인증 → 기기별 익명 유저
변경: Supabase Auth (소셜 로그인) + 익명 유저 마이그레이션
```

#### 지원 로그인 방식:

| 방식 | 모바일 | 웹 |
|------|--------|-----|
| Apple 로그인 | iOS 필수 | 지원 |
| Google 로그인 | Android/iOS | 지원 |
| 카카오 로그인 | 모바일 | 지원 |
| 이메일/비밀번호 | 선택 | 선택 |
| 익명 (기존) | 유지 (마이그레이션) | 유지 |

#### 새로 만들 파일:

```
lib/
  screens/
    auth/
      login_screen.dart          # 로그인 선택 화면
      onboarding_screen.dart     # 최초 진입 온보딩
  services/
    auth_service.dart            # 인증 통합 서비스
```

#### 마이그레이션 전략:
- 기존 익명 유저가 로그인하면 기존 데이터를 새 계정에 연결
- 결제는 로그인 유저만 가능 (익명 유저에게 로그인 유도)

---

## 구현 순서 (권장)

```
Phase 1-3 (인앱결제 기초)
  ├─ 1. Supabase 테이블 생성 (subscriptions, credits, usage_logs)
  ├─ 2. EntitlementService 구현
  ├─ 3. PaywallScreen UI 구현
  └─ 4. 6개 화면의 광고 게이트 → Entitlement 체크로 교체

Phase 1-2 (결제 연동)
  ├─ 5. PurchaseService 구현 (RevenueCat 또는 in_app_purchase)
  ├─ 6. Supabase Edge Function: 결제 검증
  └─ 7. 구독 관리 화면

Phase 2 (웹 지원)
  ├─ 8. 플랫폼 추상화 레이어 구축
  ├─ 9. dart:io 의존성 제거 / 조건부 import
  ├─ 10. API 키 → Supabase Edge Function 이전
  ├─ 11. 이미지 저장소 Supabase Storage 연동
  └─ 12. flutter build web 성공 확인

Phase 3 (UI/UX)
  ├─ 13. 반응형 레이아웃 (Desktop/Tablet Shell)
  ├─ 14. 큰 화면 위젯 분리 리팩토링
  └─ 15. 웹용 결제 (Stripe 또는 Paddle)

Phase 4 (인증)
  ├─ 16. 소셜 로그인 구현
  ├─ 17. 익명 → 실명 계정 마이그레이션
  └─ 18. 결제와 계정 연동
```

---

## 패키지 변경 요약

### 추가할 패키지:

| 패키지 | 용도 |
|--------|------|
| `purchases_flutter` (RevenueCat) 또는 `in_app_purchase` | 인앱결제 (모바일) |
| `url_strategy` | 웹 URL에서 # 제거 |
| `universal_html` | 웹 호환 HTML 접근 |
| `supabase_functions_dart` | Edge Function 호출 |

### 선택적 패키지:

| 패키지 | 용도 | 조건 |
|--------|------|------|
| `stripe_checkout` | 웹 결제 | 웹 결제 시 |
| `google_sign_in` | Google 로그인 | 인증 강화 시 |
| `sign_in_with_apple` | Apple 로그인 | iOS + 웹 |

### 제거/조건부 사용:

| 패키지 | 조치 |
|--------|------|
| `camera` | 모바일 전용 조건부 import |
| `google_mobile_ads` | 모바일 전용 조건부 import, Premium 유저 비활성화 |

---

## 예상 수익 모델 비교

```
현재 (광고만):
  리워드 광고 eCPM ≈ $5~15 (한국)
  DAU 1,000명 × 3회 시청 = 3,000 노출/일
  예상 월 수익: $450~1,350

개선 후 (광고 + IAP):
  구독 전환율 3~5% 가정
  DAU 1,000명 × 4% × ₩6,500/월 = ₩260,000/월
  + 크레딧 구매 (비구독자)
  + 광고 수익 (무료 유저)
  예상 월 수익: ₩500,000~1,500,000+

  웹 유입 추가 시:
  SEO/SNS → 웹 트래픽 → 앱 전환
  웹 전용 구독 (Stripe): 수수료 3% vs 앱스토어 15~30%
```

---

## 리스크 & 주의사항

1. **Apple 심사**: 인앱결제는 반드시 Apple IAP 사용 (외부 결제 유도 금지)
2. **웹 결제**: 앱스토어 우회가 아닌 웹 독립 서비스로 운영
3. **API 비용**: GPT-4 Vision 호출당 약 $0.01~0.03 → 구독 가격이 API 비용 커버하는지 확인
4. **기존 유저 전환**: 무료 → 유료 전환 시 기존 유저 이탈 최소화 (그레이스 기간)
5. **환불 처리**: 각 스토어의 환불 정책 + Supabase 구독 상태 동기화
