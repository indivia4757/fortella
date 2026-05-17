# iOS 앱스토어 심사 요청 완전 가이드

## 🎯 **전체 과정 개요**

1. **Apple Developer 계정 준비**
2. **Certificates & Profiles 설정**
3. **Xcode 프로젝트 설정**
4. **Flutter iOS 빌드**
5. **Archive 생성 및 업로드**
6. **App Store Connect 설정**
7. **심사 요청 제출**

---

## 1️⃣ **Apple Developer 계정 준비**

### ✅ **필수 사항**
- **Apple Developer Program** 가입 (연간 $99)
- **Apple ID** 2단계 인증 활성화
- **결제 정보** 등록 완료

### 📋 **계정 상태 확인**
```
1. developer.apple.com 접속
2. 로그인 후 "Membership" 탭 확인
3. "Active" 상태인지 확인
4. 계약서(Agreements) 서명 완료 확인
```

---

## 2️⃣ **Certificates, Identifiers & Profiles 설정**

### 🆔 **App ID 등록**
```
1. developer.apple.com → Certificates, Identifiers & Profiles
2. Identifiers → App IDs → "+" 버튼 클릭
3. App ID 정보 입력:
   - Description: Fortella - AI Fortune Telling App
   - Bundle ID: com.ysoft.fortuneai.foretuneai
   - Capabilities: 기본 설정 (특별한 권한 불필요)
4. Continue → Register
```

### 📜 **Distribution Certificate 생성**
```
1. Certificates → Production → "+" 버튼
2. "iOS Distribution" 선택
3. Certificate Signing Request (CSR) 업로드
   - Keychain Access에서 CSR 생성 필요
4. Download 후 더블클릭하여 설치
```

### 📱 **Distribution Provisioning Profile 생성**
```
1. Profiles → Distribution → "+" 버튼
2. "App Store" 선택
3. App ID: com.ysoft.fortuneai.foretuneai 선택
4. Certificate: 위에서 생성한 Distribution Certificate 선택
5. Profile Name: Fortella App Store Distribution
6. Generate → Download
```

---

## 3️⃣ **Xcode 프로젝트 설정**

### 🔧 **기본 설정 확인**
```bash
# 현재 프로젝트에서 실행
cd ios
open Runner.xcworkspace
```

### ⚙️ **Xcode에서 설정할 항목들**

#### **Signing & Capabilities**
```
1. Runner 타겟 선택
2. Signing & Capabilities 탭
3. Team: Apple Developer 계정 선택
4. Bundle Identifier: com.ysoft.fortuneai.foretuneai
5. Provisioning Profile: 생성한 Distribution Profile 선택
```

#### **General 탭 설정**
```
- Display Name: Fortella
- Bundle Identifier: com.ysoft.fortuneai.foretuneai  
- Version: 1.0.0
- Build: 1
- Deployment Target: iOS 12.0 이상
```

#### **Info.plist 최종 확인**
```xml
<!-- 이미 설정된 항목들 확인 -->
<key>CFBundleDisplayName</key>
<string>Fortella</string>

<key>NSCameraUsageDescription</key>
<string>이 앱은 손금과 관상 사진을 촬영하기 위해 카메라에 접근합니다.</string>

<key>NSPhotoLibraryUsageDescription</key>
<string>이 앱은 갤러리에서 손금과 관상 사진을 선택하기 위해 사진 라이브러리에 접근합니다.</string>

<!-- AdMob App ID -->
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-5533174363400065~6985104305</string>
```

---

## 4️⃣ **Flutter iOS 빌드**

### 🏗️ **Release 빌드 생성**
```bash
# 1. Flutter 정리
flutter clean
flutter pub get

# 2. iOS Release 빌드
flutter build ios --release

# 3. 빌드 성공 확인
ls -la build/ios/ipa/
```

### ⚠️ **빌드 오류 해결**
```bash
# 일반적인 문제 해결
cd ios
pod install --verbose
cd ..
flutter build ios --release --verbose
```

---

## 5️⃣ **Archive 생성 및 업로드**

### 📦 **Xcode에서 Archive 생성**
```
1. Xcode에서 Runner.xcworkspace 열기
2. 상단 메뉴: Product → Destination → "Any iOS Device (arm64)"
3. Product → Clean Build Folder
4. Product → Archive
5. Archive 완료 대기 (5-10분 소요)
```

### 🚀 **App Store Connect 업로드**
```
1. Archive 완료 후 Organizer 창 자동 열림
2. 생성된 Archive 선택
3. "Distribute App" 버튼 클릭
4. "App Store Connect" 선택 → Next
5. "Upload" 선택 → Next
6. Distribution options 기본값 유지 → Next
7. "Upload" 클릭
8. 업로드 완료 대기 (10-20분 소요)
```

---

## 6️⃣ **App Store Connect 설정**

### 📱 **새 앱 생성**
```
1. appstoreconnect.apple.com 로그인
2. "My Apps" → "+" → "New App"
3. 앱 정보 입력:
   - Name: Fortella
   - Primary Language: Korean
   - Bundle ID: com.ysoft.fortuneai.foretuneai
   - SKU: FORTELLA-AI-FORTUNE-V1
4. Create
```

### 📝 **앱 정보 입력**

#### **App Information**
```
- Name: Fortella
- Subtitle: AI 인공지능으로 손금과 관상을 분석하여 당신만의 운세를 알려드립니다
- Category: Entertainment
- Secondary Category: Lifestyle
- Content Rights: No
```

#### **Pricing and Availability**
```
- Price: Free
- Availability: All Countries/Regions
- App Store Distribution: Available
```

#### **App Store 탭**

**1. App Description**
```
(app_store_description.md의 한국어 버전 전체 복사)
```

**2. Keywords**
```
손금,관상,운세,AI,인공지능,사주,타로,점술,미래,예측,분석,포춘,점
```

**3. Screenshots**
```
- 6.7-inch Display: 생성한 appstore_*.png 파일들 업로드
- 6.5-inch Display: 동일 파일들 업로드 (자동 리사이징)
- 5.5-inch Display: 동일 파일들 업로드
```

**4. App Icon**
```
- 1024x1024 PNG 파일 업로드 필요
- 투명도, 그림자, 모서리 라운딩 없이 제작
```

#### **General App Information**

**Privacy Policy URL**
```
필수: 개인정보처리방침 웹페이지 URL 필요
(별도 웹사이트에 호스팅 필요)
```

**App Review Information**
```
- Sign-in Required: No
- First Name: [실명]
- Last Name: [성]
- Phone Number: [연락처]
- Email: [이메일]
- Demo Account: Not applicable
- Notes: 
  "This app provides AI-powered palm and face reading analysis for entertainment purposes. No special testing procedures required."
```

**Version Information**
```
- Copyright: 2024 Michorang
- Age Rating: 4+ (All Ages)
- Trade Representative Contact: [연락처 정보]
```

---

## 7️⃣ **빌드 연결 및 심사 요청**

### 🔗 **빌드 연결**
```
1. App Store Connect → 앱 선택 → App Store 탭
2. "iOS App" 섹션에서 빌드 선택
3. 업로드된 빌드(1.0.0 (1)) 선택
4. Export Compliance: "No" 선택 (암호화 미사용)
5. Save
```

### 📋 **최종 검토**
```
✅ 체크리스트:
□ 앱 정보 모두 입력 완료
□ 스크린샷 업로드 완료  
□ 개인정보처리방침 URL 설정
□ 앱 아이콘 업로드 완료
□ 빌드 연결 완료
□ 모든 섹션에 노란색 경고 없음
```

### 🚀 **심사 제출**
```
1. "Submit for Review" 버튼 클릭
2. Age Rating Questionnaire 작성
   - 대부분 "No" 선택 (폭력, 성인 콘텐츠 등 없음)
   - Simulated Gambling: "No"
3. Advertising Identifier (IDFA) 질문
   - "Yes" 선택 (AdMob 사용)
   - Serve advertisements within the app 체크
4. Final confirmation
5. "Submit for Review" 최종 클릭
```

---

## 📅 **심사 과정 및 타임라인**

### ⏰ **예상 소요 시간**
```
- Processing: 1-2시간
- In Review: 1-7일 (평균 24시간)
- 승인 시: Ready for Sale
- 거절 시: Rejected (수정 후 재제출 가능)
```

### 📊 **상태 추적**
```
1. App Store Connect에서 실시간 상태 확인
2. 이메일 알림 수신
3. Xcode Organizer에서도 확인 가능
```

### ⚠️ **일반적인 거절 사유 및 대응**
```
1. 메타데이터 부족: 설명, 키워드 보완
2. 앱 아이콘 문제: 가이드라인 준수한 새 아이콘
3. 개인정보처리방침: 올바른 URL 제공
4. 스크린샷 품질: 고해상도 이미지로 교체
5. 기능 설명 불일치: 앱 기능과 설명 일치시키기
```

---

## 🔧 **트러블슈팅**

### 📱 **빌드 오류**
```bash
# CocoaPods 문제
cd ios && pod deintegrate && pod install

# 인증서 문제
flutter clean && flutter pub get

# Xcode 캐시 정리
rm -rf ~/Library/Developer/Xcode/DerivedData
```

### 🔐 **서명 문제**
```
1. Keychain Access에서 인증서 확인
2. Xcode에서 "Automatically manage signing" 해제
3. Manual signing으로 올바른 Profile 선택
```

### 📤 **업로드 실패**
```
1. Application Loader 사용
2. Transporter 앱 사용 (최신 방법)
3. Xcode Organizer에서 재시도
```

---

## 📞 **지원 및 문의**

### 🆘 **Apple 개발자 지원**
```
- Apple Developer Support: developer.apple.com/support
- App Store Connect 도움말: help.apple.com/app-store-connect
- 전화 지원: 한국어 가능
```

### 📚 **유용한 리소스**
```
- Human Interface Guidelines: developer.apple.com/design/human-interface-guidelines
- App Store Review Guidelines: developer.apple.com/app-store/review/guidelines
- Flutter iOS Deployment: docs.flutter.dev/deployment/ios
```

---

## ✅ **완료 체크리스트**

```
□ Apple Developer 계정 활성화
□ App ID 등록 완료
□ Distribution Certificate 생성
□ Provisioning Profile 생성
□ Xcode 프로젝트 설정 완료
□ Flutter 빌드 성공
□ Archive 생성 완료
□ App Store Connect 업로드 완료
□ 앱 메타데이터 입력 완료
□ 스크린샷 업로드 완료
□ 개인정보처리방침 준비
□ 심사 제출 완료
```

이 가이드를 따라 차근차근 진행하시면 Fortella 앱을 성공적으로 앱스토어에 제출할 수 있습니다! 🚀