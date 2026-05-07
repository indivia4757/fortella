# 🏗️ Archive 생성 및 App Store 제출 체크리스트

## ✅ **Archive 생성 전 최종 확인**

### 📱 **앱 설정**
- [x] **앱 이름**: Fortella
- [x] **Bundle ID**: com.ysoft.fortuneai.foretuneai
- [x] **버전**: 1.0.0 (Build 1)
- [x] **앱 아이콘**: 모든 크기 설정 완료
- [x] **Release 빌드**: 성공 (68.3MB)

### 🔐 **코드 서명 요구사항**
- [ ] **Apple Developer 계정**: 유료 계정 ($99/년)
- [ ] **Team 설정**: Xcode에서 Developer 계정 선택
- [ ] **Automatically manage signing**: 활성화
- [ ] **Distribution Certificate**: 자동 생성 또는 수동 설정

### 📄 **필수 메타데이터**
- [x] **개인정보처리방침**: privacy_policy.html 생성 완료
- [ ] **개인정보처리방침 URL**: 웹 호스팅 필요
- [x] **앱 설명**: 한국어/영어 작성 완료
- [x] **스크린샷**: 3개 생성 완료

---

## 🚀 **Archive 생성 단계**

### **Step 1: Xcode 프로젝트 열기**
```bash
open ios/Runner.xcworkspace
```

### **Step 2: Archive 생성 전 설정**
1. **Product → Destination → "Any iOS Device (arm64)"** 선택
2. **Product → Scheme → Edit Scheme...**
   - **Build Configuration**: "Release" 선택
   - **Close** 클릭

### **Step 3: Clean Build**
```
Product → Clean Build Folder (⇧⌘K)
```

### **Step 4: Archive 생성**
```
Product → Archive (⌘⇧B)
```

### **Step 5: Archive 완료 확인**
- **Organizer 창** 자동 열림
- **Archives 탭**에서 새 Archive 확인
- **App**: Fortella
- **Version**: 1.0.0 (1)
- **Date**: [현재 날짜]

---

## 📤 **App Store Connect 업로드**

### **Step 6: Distribute App**
1. **Archive 선택** → **"Distribute App"** 클릭
2. **"App Store Connect"** 선택 → Next
3. **"Upload"** 선택 → Next

### **Step 7: Distribution Options**
```
✅ Include bitcode for iOS content
✅ Upload your app's symbols to receive symbolicated reports
✅ Manage Version and Build Number (Xcode 자동 관리)
```

### **Step 8: Export Compliance**
```
📋 질문: "Does your app use encryption?"
✅ 답변: "No" 선택
   (AdMob 및 HTTPS 통신은 면제 대상)
```

### **Step 9: 업로드 실행**
- **"Upload"** 클릭
- **진행률 확인**: 5-20분 소요
- **성공 메시지 확인**

---

## 📱 **App Store Connect 설정**

### **Step 10: App Store Connect 접속**
1. [appstoreconnect.apple.com](https://appstoreconnect.apple.com) 접속
2. **My Apps** → **"+"** → **"New App"**

### **Step 11: 앱 기본 정보**
```
Name: Fortella
Primary Language: Korean
Bundle ID: com.ysoft.fortuneai.foretuneai
SKU: FORTELLA-AI-FORTUNE-V1
```

### **Step 12: App Information**
```
App Name: Fortella
Subtitle: AI 인공지능으로 손금과 관상을 분석하여 당신만의 운세를 알려드립니다
Primary Category: Entertainment
Secondary Category: Lifestyle
```

### **Step 13: Pricing and Availability**
```
Price: Free
Availability: All Countries/Regions
```

### **Step 14: App Store 메타데이터**

#### **📝 Description**
```
(app_store_description.md의 한국어 버전 사용)
```

#### **🎯 Keywords**
```
손금,관상,운세,AI,인공지능,사주,타로,점술,미래,예측,분석,포춘,점
```

#### **📸 Screenshots**
```
6.7-inch Display: appstore_01_home.png, appstore_02_palm.png, appstore_03_face.png
6.5-inch Display: (동일 파일 업로드)
5.5-inch Display: (동일 파일 업로드)
```

#### **🎨 App Icon**
```
1024x1024: app_store_icon_1024x1024.png
```

### **Step 15: Privacy Policy**
```
Privacy Policy URL: [웹 호스팅된 URL]
예: https://yourwebsite.com/privacy_policy.html
```

### **Step 16: Build 연결**
```
1. App Store 탭 → iOS App 섹션
2. Build 선택 → 업로드된 빌드 (1.0.0 (1)) 선택
3. Export Compliance: "No" 선택
4. Save
```

---

## 🔍 **심사 제출**

### **Step 17: Age Rating**
```
대부분 "No" 선택:
- Cartoon or Fantasy Violence: No
- Sexual Content or Nudity: No
- Simulated Gambling: No
- Frequent/Intense Language: No
- Mature/Suggestive Themes: No
```

### **Step 18: App Review Information**
```
Contact Information:
- First Name: [실명]
- Last Name: [성]
- Phone Number: [연락처]
- Email Address: [이메일]

Review Notes:
"This app provides AI-powered palm and face reading analysis for entertainment purposes. The app requires camera access to take photos for analysis. No special testing procedures required."
```

### **Step 19: Advertising Identifier (IDFA)**
```
❓ Does this app use the Advertising Identifier (IDFA)?
✅ Yes (AdMob 사용으로 인해)

✅ Serve advertisements within the app
❌ Attribute this app installation to a previously served advertisement
❌ Attribute an action taken within this app to a previously served advertisement
❌ Limit Ad Tracking setting in iOS
```

### **Step 20: 최종 제출**
```
모든 항목 완료 확인 후:
"Submit for Review" 클릭
```

---

## ⚠️ **일반적인 문제 해결**

### **Archive 실패**
```
원인: Code Signing 문제
해결: 
1. Apple Developer 계정 확인
2. "Automatically manage signing" 재설정
3. Certificate 갱신
```

### **업로드 실패**
```
원인: Network 또는 인증 문제
해결:
1. Xcode 재시작
2. Apple ID 재로그인
3. Application Loader 사용
```

### **빌드 Processing 지연**
```
정상: 1-24시간 소요
확인: App Store Connect → TestFlight 탭
```

---

## 📊 **타임라인 예상**

```
🏗️  Archive 생성: 5-15분
📤  업로드: 5-20분
⚡  Processing: 1-24시간
🔍  App Store 심사: 1-7일 (평균 24-48시간)
🎉  승인 시: Ready for Sale
```

---

## 🎯 **다음 단계**

1. **⏳ Processing 완료 대기**
2. **📱 TestFlight 내부 테스트** (선택사항)
3. **🔍 App Store 심사 대기**
4. **🎉 승인 후 출시**

---

## 📞 **지원 연락처**

**문제 발생 시:**
- **Apple Developer Support**: developer.apple.com/support
- **App Store Connect 도움말**: help.apple.com/app-store-connect

**Fortella 관련:**
- **개발자 이메일**: support@fortella.app
- **개인정보 문의**: privacy@fortella.app