# 🔧 Flutter dSYM 업로드 문제 해결 가이드

## ❌ **문제 상황**
```
Upload Symbols Failed
The archive did not include a dSYM for the Flutter.framework with the UUIDs [4C4C4448-5555-3144-A17A-2815918B0492]. 
Ensure that the archive's dSYM folder includes a DWARF file for Flutter.framework with the expected UUIDs.
```

## 🔧 **해결 방법**

### **방법 1: Archive 시 dSYM 업로드 건너뛰기 (권장)**

Archive 업로드 시 dSYM 업로드를 건너뛰는 방법:

```
1. Xcode Organizer에서 Archive 선택
2. "Distribute App" 클릭
3. "App Store Connect" 선택 → Next
4. "Upload" 선택 → Next
5. Distribution options에서:
   ❌ Upload your app's symbols (체크 해제)
   ✅ Include bitcode for iOS content
   ✅ Manage Version and Build Number
6. "Upload" 클릭
```

### **방법 2: Xcode Build Settings 수정**

Flutter 프로젝트의 빌드 설정을 수정:

```
1. Xcode에서 Runner 프로젝트 선택
2. Runner 타겟 → Build Settings
3. "Debug Information Format" 검색
4. Release 설정을 다음과 같이 변경:
   - Debug Information Format: DWARF with dSYM File
   - Deployment Postprocessing: Yes
```

### **방법 3: Flutter Clean Build 및 Archive**

완전히 새로운 Archive 생성:

```bash
# 터미널에서 실행
flutter clean
flutter pub get
cd ios && pod install && cd ..
flutter build ios --release --no-codesign

# Xcode에서 Archive 재생성
# Product → Clean Build Folder
# Product → Archive
```

### **방법 4: 별도 dSYM 업로드 (App Store Connect)**

Archive 업로드 후 별도로 dSYM을 업로드:

```
1. Archive 업로드 완료 후
2. App Store Connect → MyApps → Fortella
3. TestFlight → 빌드 선택
4. dSYM 섹션에서 "Upload dSYM" 버튼 클릭
5. 수동으로 dSYM 파일 업로드
```

## 🎯 **권장 해결 순서**

### **Step 1: 간단한 해결 (방법 1)**
먼저 dSYM 업로드를 건너뛰고 Archive 업로드 시도

### **Step 2: 빌드 설정 확인 (방법 2)**
방법 1이 안되면 Xcode 빌드 설정 수정

### **Step 3: 완전 재생성 (방법 3)**
문제가 지속되면 완전히 새로운 Archive 생성

### **Step 4: 수동 업로드 (방법 4)**
최후의 수단으로 별도 dSYM 업로드

## ⚠️ **주의사항**

- **dSYM은 크래시 분석용**이므로 업로드하지 않아도 앱 심사에는 영향 없음
- **심볼릭 크래시 리포트**를 받으려면 나중에 수동 업로드 가능
- **첫 번째 제출**에서는 dSYM 건너뛰기를 권장

## 🚀 **즉시 시도할 방법**

**현재 상황에서는 방법 1을 먼저 시도하세요:**

```
📱 Xcode Organizer 열기
→ Archive 선택
→ "Distribute App"
→ "App Store Connect" 
→ "Upload"
→ ❌ "Upload your app's symbols" 체크 해제
→ Upload 진행
```

이렇게 하면 dSYM 없이도 성공적으로 업로드될 것입니다!