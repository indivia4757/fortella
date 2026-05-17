# 📱 Fortella 구글 플레이스토어 업로드 완벽 가이드

이 문서는 Fortella 앱을 Google Play Store에 업로드하기 위한 완성된 자료들과 단계별 가이드를 제공합니다.

## ✅ 준비 완료된 자료들

### 📱 스크린샷 (12개 파일)
다양한 Android 기기 해상도에 맞춘 스크린샷들이 생성되었습니다:

#### 스마트폰용 (1080x1920)
- `play_store_phone_01_home.png` - 홈 화면
- `play_store_phone_02_analysis.png` - 분석 결과 화면
- `play_store_phone_03_features.png` - 기능 소개 화면

#### 긴 화면 스마트폰용 (1080x2340)
- `play_store_phone_tall_01_home.png`
- `play_store_phone_tall_02_analysis.png`
- `play_store_phone_tall_03_features.png`

#### 7인치 태블릿용 (1200x1920)
- `play_store_tablet_7_01_home.png`
- `play_store_tablet_7_02_analysis.png`
- `play_store_tablet_7_03_features.png`

#### 10인치 태블릿용 (1600x2560)
- `play_store_tablet_10_01_home.png`
- `play_store_tablet_10_02_analysis.png`
- `play_store_tablet_10_03_features.png`

### 🎨 그래픽 자료 (4개 파일)
#### 필수 그래픽
- `play_store_app_icon_512.png` - **앱 아이콘 (512x512)** ⭐ 필수
- `play_store_feature_graphic_1024x500.png` - **특성 그래픽 (1024x500)** ⭐ 필수

#### 선택 그래픽
- `play_store_app_icon_512_original.png` - 기존 아이콘 리사이즈 버전 (백업용)
- `play_store_promo_graphic_180x120.png` - 프로모션 그래픽

## 🏗️ Android 빌드 준비

### 1. Android 서명 키 생성 (필수)
현재 디버그 키로 설정되어 있어 릴리즈용 키가 필요합니다.

```bash
# 릴리즈용 키 생성
keytool -genkey -v -keystore fortella-release-key.keystore -alias fortella -keyalg RSA -keysize 2048 -validity 10000

# key.properties 파일 생성 (android/ 폴더에)
echo "storePassword=your_store_password
keyPassword=your_key_password  
keyAlias=fortella
storeFile=../fortella-release-key.keystore" > android/key.properties
```

### 2. build.gradle.kts 수정
`android/app/build.gradle.kts` 파일에서 서명 설정을 업데이트해야 합니다:

```kotlin
// 현재 상태
buildTypes {
    release {
        signingConfig = signingConfigs.getByName("debug")  // ← 이 부분 수정 필요
    }
}

// 수정해야 할 내용
buildTypes {
    release {
        signingConfig = signingConfigs.getByName("release")
        minifyEnabled = true
        proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
    }
}
```

### 3. AAB 빌드 생성
```bash
flutter build appbundle --release
```

## 📋 Google Play Console 업로드 단계

### Step 1: Google Play Console 계정 및 앱 생성
1. **Google Play Console** 접속 (https://play.google.com/console)
2. **앱 만들기** 클릭
3. **앱 정보 입력:**
   - 앱 이름: `Fortella`
   - 기본 언어: `한국어` 또는 `영어`
   - 앱 또는 게임: `앱`
   - 무료 또는 유료: `무료`

### Step 2: 앱 콘텐츠 및 정책
1. **개인정보처리방침**: 이미 준비된 URL 사용
2. **앱 카테고리**: `엔터테인먼트`
3. **콘텐츠 등급**: 앱 내용에 따라 설정
4. **타겟 연령층**: `13세 이상` 권장

### Step 3: AAB 업로드
1. **출시 → 프로덕션** 메뉴로 이동
2. **새 출시 만들기** 클릭
3. 생성된 `build/app/outputs/bundle/release/app-release.aab` 파일 업로드

### Step 4: 스토어 등록정보 작성

#### 앱 세부정보
```
앱 이름: Fortella
간단한 설명: AI로 손금과 관상을 분석하는 운세 앱

자세한 설명:
🔮 Fortella - AI Fortune Analysis

첨단 AI 기술로 당신의 운세를 분석해드립니다!

✨ 주요 기능:
• 🤲 고급 손금 분석 - 양손을 종합적으로 분석하여 상세한 운세 제공
• 👤 관상 분석 - 얼굴 특징을 통한 성격과 운세 분석
• 🤖 AI 기반 분석 - GPT-4 Vision 기술 사용
• 🌍 다국어 지원 - 한국어와 영어 완벽 지원
• 📱 간편한 사용 - 사진만 찍으면 즉시 결과 확인
• 🔐 개인정보 보호 - 사진은 안전하게 처리됩니다

🎯 이런 분께 추천:
• 친구들과 재미있게 즐길 엔터테인먼트를 찾는 분
• 자기 발견과 개인적 통찰을 원하는 분
• 전통 운세 문화를 탐험하고 싶은 분
• 소셜 미디어에 흥미로운 결과를 공유하고 싶은 분

📲 사용법:
1. 손금 보기 또는 관상 보기 선택
2. 사진 촬영 또는 선택
3. AI 분석 받기
4. 친구들과 결과 공유하기

지금 다운로드하고 당신만의 운세 여행을 시작하세요! 🌈
```

#### 그래픽 자료 업로드
1. **앱 아이콘**: `play_store_app_icon_512.png` 업로드
2. **특성 그래픽**: `play_store_feature_graphic_1024x500.png` 업로드
3. **프로모션 그래픽**: `play_store_promo_graphic_180x120.png` 업로드 (선택)

#### 스크린샷 업로드
4. **휴대전화 스크린샷**:
   - `play_store_phone_01_home.png`
   - `play_store_phone_02_analysis.png`
   - `play_store_phone_03_features.png`

5. **7인치 태블릿 스크린샷**:
   - `play_store_tablet_7_01_home.png`
   - `play_store_tablet_7_02_analysis.png`
   - `play_store_tablet_7_03_features.png`

6. **10인치 태블릿 스크린샷**:
   - `play_store_tablet_10_01_home.png`
   - `play_store_tablet_10_02_analysis.png`
   - `play_store_tablet_10_03_features.png`

### Step 5: 앱 정보 설정
```
개발자 이름: Michorang
개발자 이메일: support@fortella.app
웹사이트: (선택사항)
개인정보처리방침: https://your-privacy-policy-url.com
```

### Step 6: 가격 및 배포
```
가격: 무료
국가/지역: 전 세계 (또는 원하는 국가만 선택)
```

## 🎯 추천 키워드 및 카테고리

### 키워드
```
fortune, palm reading, face reading, AI, analysis, future, prediction, entertainment, fun, spiritual, palmistry, physiognomy, Korean, traditional, fortune telling, horoscope, destiny
```

### 카테고리
- **기본 카테고리**: 엔터테인먼트
- **보조 카테고리**: 라이프스타일

## ⚠️ 주의사항 및 체크리스트

### 릴리즈 전 필수 확인사항
- [ ] **서명 키 생성 및 설정** ⭐ 가장 중요
- [ ] **AAB 파일 생성 테스트**
- [ ] **개인정보처리방침 URL 유효성 확인**
- [ ] **AdMob 광고 ID 확인** (실제 ID로 설정됨)
- [ ] **카메라/저장소 권한 설명 준비**
- [ ] **앱 콘텐츠 등급 조사 완료**

### Google Play 정책 준수
- [ ] **사용자 데이터 정책** - 개인정보처리방침 필수
- [ ] **광고 정책** - AdMob 사용 명시
- [ ] **콘텐츠 정책** - 운세 콘텐츠가 엔터테인먼트임을 명확히 표시
- [ ] **권한 정책** - 카메라/저장소 권한 사용 목적 명시

## 🚀 출시 후 관리

### 앱 업데이트
```bash
# 버전 업데이트 (pubspec.yaml)
version: 1.0.1+2

# 새 AAB 빌드
flutter build appbundle --release

# Google Play Console에서 새 버전 업로드
```

### 사용자 피드백 대응
- 별점 및 리뷰 모니터링
- 크래시 리포트 확인 (Firebase Crashlytics 권장)
- 사용자 문의 대응

## 📞 지원 정보

**개발자**: Michorang  
**지원 이메일**: support@fortella.app  
**저작권**: © 2024 Michorang. All rights reserved.

---

## 🎉 완료!

이제 모든 자료가 준비되었습니다:
- ✅ **12개 스크린샷** (다양한 Android 기기 지원)
- ✅ **4개 그래픽 자료** (아이콘, 특성 그래픽 등)
- ✅ **앱 설명 및 메타데이터**
- ✅ **빌드 설정 가이드**

**다음 단계**: Android 서명 키를 생성하고 AAB 파일을 빌드한 후 Google Play Console에 업로드하세요!