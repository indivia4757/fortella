# Fortella v1 구현 플랜

> 최종 구현 문서 기반 실행 계획
> 한 줄 요약: 구독/매칭/채팅 없이, 손금·사주·궁합·운세 리포트를 무료 미리보기 + 리워드 광고 + 단건 결제로 판매하는 AI 운세 앱

---

## 완료된 작업

### Phase 1-1: 매칭/채팅 제거 ✅

**삭제 완료:**
- `lib/screens/matching/matching_screen.dart` ✅
- `lib/screens/matching/match_requests_screen.dart` ✅
- `lib/screens/matching/user_profile_detail_screen.dart` ✅
- `lib/screens/chat/chat_list_screen.dart` ✅
- `lib/screens/chat/chat_screen.dart` ✅
- `lib/services/compatibility_service.dart` ✅

**수정 완료:**
- `lib/screens/main_shell.dart` → 3탭 (홈/리딩/프로필) ✅
- `lib/screens/home_screen.dart` → 매칭/채팅 섹션 제거, 궁합+사주 추가 ✅
- `lib/services/supabase_service.dart` → 매칭/메시지 메서드 전체 제거 ✅
- `lib/main.dart` → 미사용 import 제거 ✅
- flutter analyze 에러 0개 확인 ✅

---

## Phase 1-2: API 보안 + 코드 정리 (다음 작업)

### API 키 보안

```
현재: Flutter → OpenAI API 직접 호출 (api_keys.dart에 키 하드코딩)
변경: Flutter → Supabase Edge Function → OpenAI API
```

**작업:**
1. Supabase Edge Function 생성 (`generate-fortune`)
2. `lib/services/chatgpt_service.dart` → Edge Function 호출로 교체
3. `lib/config/api_keys.dart` 삭제

**Edge Function 구현:**
```typescript
// supabase/functions/generate-fortune/index.ts
Deno.serve(async (req) => {
  // JWT 검증
  const authHeader = req.headers.get('Authorization')
  if (!authHeader) return new Response('Unauthorized', { status: 401 })

  const { messages, maxTokens, isPaid } = await req.json()

  // 토큰 제한 강제
  const tokenLimit = isPaid ? 12000 : 4000
  const effectiveTokens = Math.min(maxTokens || tokenLimit, tokenLimit)

  const response = await fetch('https://api.openai.com/v1/chat/completions', {
    method: 'POST',
    headers: {
      'Authorization': `Bearer ${Deno.env.get('OPENAI_API_KEY')}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      model: 'gpt-5.2',
      messages,
      max_tokens: effectiveTokens,
      temperature: 0.4,
      response_format: { type: 'json_object' },
    }),
  })

  return new Response(JSON.stringify(await response.json()), {
    headers: { 'Content-Type': 'application/json' },
  })
})
```

### 코드 정리

| 작업 | 대상 |
|------|------|
| 미사용 메서드 제거 | `fortune_screen.dart` (_buildImagePickerButtons, _buildImagePreview, _buildAnalyzeButton) |
| 미사용 변수 제거 | `fortune_screen.dart` (localizations), `profile_screen.dart` (profile) |
| deprecated 교체 | `fortune_screen.dart` (onPopInvoked → onPopInvokedWithResult) |

---

## Phase 2: 캐싱 + Free/Paid 토큰 분리 (1주)

### 2-1. AI 캐싱 서비스

**새로 만들 파일:** `lib/services/fortune_cache_service.dart`

**캐시 정책:**

| 기능 | 캐시 키 | TTL |
|------|---------|-----|
| 오늘의 운세 | `user_id + date` | 24시간 |
| 월간 운세 | `user_id + target_month` | 해당 월 종료까지 |
| 사주 | `user_profile_hash` | 영구 (프로필 변경 전까지) |
| 손금 | `image_hash + hand_type` | 영구 |
| 궁합 | `personA_hash + personB_hash + mode` | 영구 |

**예상 비용 절감: ~78%**

### 2-2. Free/Paid 프롬프트 분리

**ChatGPTService 변경:**

| 구분 | 토큰 | 섹션 수 | detail | sub_details | advice |
|------|------|---------|--------|-------------|--------|
| Free | 3,000~4,000 | 2개 | 최대 3문장 | 비활성 | 1문장 |
| Paid | 8,000~12,000 | 6~9개 | 5~8문장 | 2~4개 | 구체적 |

**공통 시스템 프롬프트 (토큰 절감용):**
```
You are a fortune analysis engine that must output only compact valid JSON.
Do not include markdown. Do not include code fences.
Do not include any explanation outside JSON.
Avoid repetitive language. Prefer short, concrete Korean sentences.
Keep the response information-dense.
For free mode, be concise and limit sections.
For paid mode, be detailed but avoid filler.
```

**아이콘 enum 제한 (10개):**
```
mood, people, work, money, health, love, growth, energy, timing, balance
```

### 2-3. 프롬프트 템플릿 (기능별)

**손금 무료:**
- sections 정확히 2개, summary 1~2문장, detail 최대 3문장
- 과장된 단정 표현 금지, 성향/흐름/주의점 위주

**손금 유료:**
- sections 6~8개, summary 2~3문장, detail 5~8문장
- sub_details 2~3개, tags 2~4개
- 성격/감정선/관계/재물/강점/주의점 다양한 관점

**오늘 운세 무료:**
- sections 2개, 감정/인간관계/행운 키워드 중심
- overall_summary 3~4문장

**사주 유료:**
- sections 7~9개, 성격/감정/관계/직업/재물/균형/인생흐름
- 사주 해석을 생활 언어로 풀어서 설명

**궁합 무료:**
- sections 2개, 감정궁합/소통궁합 중심
- 점수와 짧은 설명 위주

---

## Phase 3: 인앱결제 + 광고 게이팅 (2~3주)

### 3-1. 상품

| 상품 ID | 상품명 | 가격 |
|---------|--------|------|
| `palm_deep_reading` | 손금 심층 분석 | ₩3,900 |
| `monthly_fortune` | 월간 운세 | ₩4,900 |
| `compatibility_report` | 궁합 분석 | ₩4,900 |
| `saju_detailed` | 사주 정밀 분석 | ₩6,900 |
| `palm_premium` | 손금 프리미엄 리포트 | ₩7,900 |
| `couple_premium` | 커플 프리미엄 궁합 | ₩9,900 |

**가격 원칙:**
- 입문 상품: 3,900~4,900원
- 깊은 해석: 6,900원 이상
- 이미지 2장 이상/2인/프리미엄: 7,900~9,900원

### 3-2. 구매 흐름

```
분석 요청 → AI 호출 (Free 프롬프트, 3~4k 토큰)
  ↓
부분 결과 표시 (상위 2섹션 + 점수)
  ↓
잠금 섹션 표시 ("🔒 더 자세한 분석 보기")
  ↓
해제 옵션:
  ├─ 광고 시청 → 섹션 1개 추가 (하루 3~5회)
  └─ 구매 → 전체 리포트 (AI 재호출 with Paid 프롬프트)
```

### 3-3. 새로 만들 파일

```
lib/
  services/
    purchase_service.dart          # in_app_purchase 래퍼
    entitlement_service.dart       # 구매/광고 상태 관리 (ChangeNotifier)
    fortune_cache_service.dart     # AI 결과 캐싱 (Phase 2에서 생성)
  models/
    purchase_models.dart           # ProductInfo, PurchaseResult, AccessResult
  screens/
    report_purchase_sheet.dart     # 구매 바텀시트
  widgets/
    locked_section_card.dart       # 잠금 섹션 UI
    ad_unlock_button.dart          # "광고로 열기" 버튼
```

### 3-4. 수정 대상 (6개 화면)

| 화면 | Free 제공 | 광고 해제 | 유료 구매 |
|------|-----------|-----------|-----------|
| 손금 분석 | 미리보기 2섹션 | 추가 섹션 1개 | 전체 리포트 ₩3,900 / 프리미엄 ₩7,900 |
| 오늘의 운세 | 요약 2섹션 | 전체 결과 | - |
| 월간 운세 | - | - | ₩4,900 |
| 사주 분석 | 기본 요약 2섹션 | - | 정밀 분석 ₩6,900 |
| 궁합 분석 | 점수+짧은 요약 | 상세 1개 | 리포트 ₩4,900 / 프리미엄 ₩9,900 |
| 바이오리듬 | 완전 무료 | - | - |

### 3-5. 광고 정책

| 규칙 | 내용 |
|------|------|
| 유형 | 리워드 광고만 |
| 위치 | 잠금 해제 버튼 (사용자 선택) |
| 하루 제한 | 3~5회 |
| 해제 범위 | 섹션 1개씩 |
| 금지 | 분석 시작 전 강제 광고, 결과 전면 광고 |
| 반복 금지 | 광고 시청 후 동일 영역 재노출 금지 |

### 3-6. FortuneResultView 변경

```dart
Widget _buildSectionCard(FortuneSection section, int index) {
  final isLocked = !_isPaid && index >= 2;

  if (isLocked) {
    return LockedSectionCard(
      title: section.title,
      onWatchAd: canWatchAd ? () => _unlockByAd(index) : null,
      onPurchase: () => _purchaseFullReport(),
    );
  }
  return _buildOpenSectionCard(section);
}
```

---

## Phase 4: 공유 카드 + UX 마무리 (1주)

### 4-1. 결과 공유 카드

**새로 만들 파일:**
- `lib/services/share_card_service.dart`
- `lib/widgets/share_card_template.dart`

**카드 내용:**
```
┌─────────────────────────┐
│  ✨ Fortella             │
│  내 손금 재물운 82점     │
│  "금전적 행운이..."      │
│  fortella.app에서 확인   │
└─────────────────────────┘
```

**공유 대상:** Instagram, KakaoTalk, Twitter/X, WhatsApp

### 4-2. 리딩 화면 → 리포트 저장함

```
기존: 기능 허브 (각 분석 바로가기)
변경: 내가 구매/생성한 리포트 목록 + 잠금된 리포트 + 최근 본 리포트
```

### 4-3. 홈 화면 최종 구조

```
┌─────────────────────────┐
│  인사 + 언어 + 프로필    │
├─────────────────────────┤
│  [오늘의 운세 Hero 카드]  │
├─────────────────────────┤
│  📖 리딩                │
│  손금 | 궁합 | 사주      │
├─────────────────────────┤
│  📊 데일리 (프로필 있을때)│
│  바이오리듬 | 오늘운세    │
│  월간 운세               │
└─────────────────────────┘
```

---

## 전체 타임라인

```
Phase 1-1: 매칭/채팅 제거 ───── [완료 ✅]
Phase 1-2: API 보안 + 정리 ──── [다음]
Phase 2: 캐싱 + Free/Paid ───── [1주]
Phase 3: 인앱결제 + 광고 ────── [2~3주]
Phase 4: 공유 카드 + UX ─────── [1주]

총: 4~5주 (Phase 1-1 완료 기준)
```

---

## Phase 2 예정 (이후)

- 결과 공유 카드
- 리포트 저장함
- PDF export
- 푸시 알림

## Phase 3 예정 (장기)

- 테마별 리포트
- AI 질문형 해석
- 고급 패키지 상품

---

## 비용 관리

### AI 호출 비용

| 유형 | 토큰 | 비용/건 |
|------|------|---------|
| Free | 3~4k | ~$0.01 |
| Paid | 8~12k | ~$0.03 |

### 캐싱 효과

```
캐싱 없이: DAU 1,000 × 3회 × $0.03 = $2,700/월
캐싱 후:   실제 ~1,000회/일 × $0.02 = $600/월
절감: ~78%
```

### 수익 예측 (MAU 10,000)

```
인앱결제: 10,000 × 2% × ₩5,000 = ₩1,000,000/월
광고: ₩300,000~1,000,000/월
AI 비용: ~₩800,000/월
순이익: ₩500,000~1,200,000/월
```

---

## 패키지 변경

### 추가 예정
| 패키지 | 용도 | Phase |
|--------|------|-------|
| `in_app_purchase` | 단건 결제 | 3 |
| `crypto` | 캐시 키 해시 | 2 |
| `screenshot` | 공유 카드 이미지 | 4 |

### 유지
| 패키지 | 용도 |
|--------|------|
| `google_mobile_ads` | 리워드 광고 |
| `supabase_flutter` | Auth + DB + Edge Function |
| `share_plus` | 결과 공유 |
| `image_picker` | 손금 이미지 |

---

## 즉시 실행 체크리스트 (Phase 1-2)

- [ ] Supabase Edge Function 프로젝트 초기화
- [ ] `generate-fortune` Edge Function 구현 + 배포
- [ ] `chatgpt_service.dart` → Edge Function 호출로 교체
- [ ] `api_keys.dart` 삭제
- [ ] `fortune_screen.dart` 미사용 메서드 3개 제거
- [ ] deprecated `onPopInvoked` 교체
- [ ] flutter analyze 경고 최소화
- [ ] 기기 테스트
