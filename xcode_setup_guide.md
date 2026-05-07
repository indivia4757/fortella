# 🍎 Xcode 설정 단계별 가이드

## 📋 **사전 준비사항**

### ✅ **필수 조건 확인**
- [x] **Apple Developer 계정** 가입 완료 ($99/년)
- [x] **Apple ID** 2단계 인증 활성화
- [x] **Xcode 16.2** 설치 완료
- [x] **iOS 앱 아이콘** 생성 완료
- [x] **개인정보처리방침** 작성 완료

---

## 1️⃣ **Xcode 프로젝트 열기**

### 🚀 **프로젝트 실행**
```bash
# 터미널에서 실행
cd /Users/gme/Documents/sjworkspace/foretuneai
open ios/Runner.xcworkspace
```

> ⚠️ **중요**: `Runner.xcworkspace`를 열어야 합니다 (Runner.xcodeproj 아님)

### 📂 **프로젝트 구조 확인**
Xcode 좌측 네비게이터에서 다음을 확인하세요:
```
Runner.xcworkspace
├── Runner (프로젝트)
│   ├── Runner (타겟)
│   ├── Assets.xcassets
│   │   └── AppIcon.appiconset ✅ (아이콘 확인)
│   ├── Info.plist
│   └── ...
└── Pods (CocoaPods 의존성)
```

---

## 2️⃣ **기본 프로젝트 설정**

### 🎯 **Runner 타겟 선택**
1. 좌측 네비게이터에서 **"Runner"** 프로젝트 클릭
2. **TARGETS** 섹션에서 **"Runner"** 선택
3. 상단 탭에서 **"General"** 선택

### 📝 **General 탭 설정**

#### **Identity 섹션**
```
Display Name: Fortella
Bundle Identifier: com.ysoft.fortuneai.foretuneai
Version: 1.0.0
Build: 1
```

#### **Deployment Info 섹션**
```
iOS Deployment Target: 12.0 (또는 그 이상)
iPhone Orientation: Portrait
iPad Orientation: Portrait (필요시)
Status Bar Style: Default
```

#### **App Icons and Launch Screen**
```
App Icons Source: AppIcon (자동으로 설정되어야 함)
Launch Screen File: LaunchScreen (기본값)
```

---

## 3️⃣ **코드 서명 설정 (가장 중요)**

### 🔐 **Signing & Capabilities 탭으로 이동**
1. **"Signing & Capabilities"** 탭 클릭
2. **"All"** 선택 (Debug와 Release 모두 설정)

### 👤 **Apple Developer 계정 추가**

#### **Step 1: Team 설정**
```
1. "Team" 드롭다운 클릭
2. "Add an Account..." 선택
3. Apple ID와 비밀번호 입력
4. 2단계 인증 완료
5. Developer 계정 선택
```

#### **Step 2: Signing 설정**
```
✅ Automatically manage signing 체크
Team: [Your Developer Account] 선택
Bundle Identifier: com.ysoft.fortuneai.foretuneai
Provisioning Profile: Managed by Xcode
Signing Certificate: Managed by Xcode
```

### ⚠️ **일반적인 오류 해결**

#### **"Failed to register bundle identifier"**
```
해결방법:
1. developer.apple.com 접속
2. Certificates, Identifiers & Profiles
3. Identifiers → App IDs → "+" 버튼
4. Bundle ID 수동 등록: com.ysoft.fortuneai.foretuneai
```

#### **"No matching provisioning profiles found"**
```
해결방법:
1. "Automatically manage signing" 체크 해제
2. 다시 체크
3. 또는 developer.apple.com에서 수동으로 Provisioning Profile 생성
```

---

## 4️⃣ **앱 아이콘 확인**

### 🎨 **AppIcon 설정 확인**
1. 좌측 네비게이터에서 **"Assets.xcassets"** 클릭
2. **"AppIcon"** 선택
3. 모든 크기의 아이콘이 올바르게 표시되는지 확인

### ✅ **아이콘 검증**
다음 크기들이 모두 채워져 있어야 합니다:
```
iPhone App:
- 180x180 (60pt @3x)
- 120x120 (60pt @2x)

iPhone Settings:
- 87x87 (29pt @3x)
- 58x58 (29pt @2x)
- 29x29 (29pt @1x)

iPhone Spotlight:
- 120x120 (40pt @3x)
- 80x80 (40pt @2x)
- 40x40 (40pt @1x)

iPhone Notification:
- 60x60 (20pt @3x)
- 40x40 (20pt @2x)
- 20x20 (20pt @1x)

App Store:
- 1024x1024 (1024pt @1x)
```

### 🔧 **아이콘 문제 해결**
아이콘이 표시되지 않는 경우:
```bash
# 터미널에서 재생성
cd /Users/gme/Documents/sjworkspace/foretuneai
python3 generate_ios_icons.py

# Xcode에서 Clean Build Folder
Product → Clean Build Folder
```

---

## 5️⃣ **Info.plist 설정 확인**

### 📄 **Info.plist 파일 열기**
1. 좌측 네비게이터에서 **"Info.plist"** 클릭
2. 또는 **Info** 탭에서 확인

### ✅ **필수 항목 확인**

#### **기본 정보**
```xml
CFBundleDisplayName: Fortella
CFBundleIdentifier: $(PRODUCT_BUNDLE_IDENTIFIER)
CFBundleShortVersionString: $(FLUTTER_BUILD_NAME)
CFBundleVersion: $(FLUTTER_BUILD_NUMBER)
```

#### **권한 설정 (Privacy)**
```xml
NSCameraUsageDescription: 이 앱은 손금과 관상 사진을 촬영하기 위해 카메라에 접근합니다.
NSPhotoLibraryUsageDescription: 이 앱은 갤러리에서 손금과 관상 사진을 선택하기 위해 사진 라이브러리에 접근합니다.
```

#### **AdMob 설정**
```xml
GADApplicationIdentifier: ca-app-pub-5533174363400065~6985104305
```

---

## 6️⃣ **빌드 테스트**

### 🔨 **시뮬레이터 빌드 테스트**
```
1. 상단 타겟 선택: "Runner > iPhone 15 Pro" (또는 다른 시뮬레이터)
2. ⌘ + R (또는 ▶️ 버튼) 클릭
3. 빌드 성공 및 앱 실행 확인
```

### 📱 **실제 기기 빌드 테스트** (선택사항)
```
1. iPhone을 USB로 연결
2. 기기에서 "개발자 모드" 활성화
3. 상단 타겟 선택: "Runner > [Your iPhone]"
4. ⌘ + R로 빌드 및 실행
5. 기기에서 "신뢰" 설정 완료
```

---

## 7️⃣ **Release 빌드 및 Archive**

### 🏗️ **Release 모드 설정**
```
1. Product → Scheme → Edit Scheme...
2. "Run" 선택
3. Build Configuration: "Release" 선택
4. Close
```

### 📦 **Archive 생성**
```
1. 상단 타겟을 "Any iOS Device (arm64)" 선택
2. Product → Clean Build Folder
3. Product → Archive
4. Archive 프로세스 완료 대기 (5-15분)
```

### ✅ **Archive 성공 확인**
Archive가 성공하면 **Organizer** 창이 자동으로 열립니다:
```
Archives 탭에서 새로 생성된 Archive 확인:
- App: Fortella
- Version: 1.0.0 (1)
- Date: [현재 날짜]
```

---

## 8️⃣ **App Store Connect 업로드**

### 🚀 **업로드 프로세스**
```
1. Organizer에서 Archive 선택
2. "Distribute App" 버튼 클릭
3. "App Store Connect" 선택 → Next
4. "Upload" 선택 → Next
5. Distribution options:
   ✅ Include bitcode for iOS content
   ✅ Upload your app's symbols
   ✅ Manage Version and Build Number
6. "Upload" 클릭
```

### ⏱️ **업로드 진행 상황**
```
업로드 단계:
1. Preparing archive for upload... (2-5분)
2. Uploading package... (5-15분)
3. Processing on App Store Connect... (1-24시간)
```

### ✅ **업로드 성공 확인**
```
1. appstoreconnect.apple.com 접속
2. My Apps → Fortella 선택
3. "Build" 섹션에서 업로드된 빌드 확인
4. Processing 완료 후 "TestFlight" 탭에서도 확인 가능
```

---

## 🔧 **문제 해결 (Troubleshooting)**

### ❌ **일반적인 빌드 오류**

#### **"No account for team"**
```
해결방법:
1. Xcode → Preferences → Accounts
2. Apple ID 추가 또는 재로그인
3. Download Manual Profiles 클릭
```

#### **"Command CodeSign failed"**
```
해결방법:
1. Keychain Access에서 인증서 확인
2. "Automatically manage signing" 체크 해제 후 재체크
3. 필요시 인증서 재생성
```

#### **"Missing Info.plist values"**
```
확인사항:
- CFBundleDisplayName 설정
- NSCameraUsageDescription 설정
- NSPhotoLibraryUsageDescription 설정
- AdMob Application ID 설정
```

### 🆘 **심각한 문제 해결**

#### **전체 재설정**
```bash
# 1. Flutter 정리
cd /Users/gme/Documents/sjworkspace/foretuneai
flutter clean

# 2. CocoaPods 재설치
cd ios
rm -rf Pods
rm Podfile.lock
pod install

# 3. Xcode 캐시 정리
rm -rf ~/Library/Developer/Xcode/DerivedData

# 4. 프로젝트 다시 열기
open Runner.xcworkspace
```

#### **Provisioning Profile 수동 생성**
```
1. developer.apple.com 접속
2. Certificates, Identifiers & Profiles
3. Profiles → Distribution → "+"
4. "App Store" 선택
5. App ID: com.ysoft.fortuneai.foretuneai 선택
6. Distribution Certificate 선택
7. Profile 생성 및 다운로드
8. Xcode에서 수동 선택
```

---

## ✅ **최종 체크리스트**

### 📋 **Archive 전 확인사항**
```
□ Bundle Identifier 올바른지 확인
□ Version/Build 번호 설정
□ Code Signing 설정 완료
□ 앱 아이콘 모든 크기 설정
□ Info.plist 권한 설정 완료
□ AdMob 설정 확인
□ 시뮬레이터 빌드 성공
□ Release 모드 테스트 완료
```

### 🎯 **업로드 후 확인사항**
```
□ App Store Connect에서 빌드 확인
□ Processing 완료 대기
□ TestFlight에서 빌드 표시 확인
□ Export Compliance 설정 (암호화 관련)
□ 빌드를 App Store 버전에 연결 준비
```

---

## 🚀 **다음 단계 안내**

Archive와 업로드가 성공했다면:

1. **⏳ Processing 대기** (1-24시간)
2. **📱 App Store Connect 메타데이터 입력**
3. **🖼️ 스크린샷 업로드**
4. **📄 개인정보처리방침 URL 설정**
5. **🔍 심사 요청 제출**

### 💡 **추가 팁**
- **Archive는 하루에 여러 번 생성 가능**하지만 버전/빌드 번호를 증가시켜야 함
- **TestFlight 배포**로 내부 테스트 먼저 진행 권장
- **App Store 심사**는 평균 24-48시간 소요

이제 Xcode 설정이 완료되었습니다! 🎉