# 🔐 Android 릴리즈 빌드 설정 가이드

Google Play Store 업로드를 위한 Android 릴리즈 빌드 설정 방법입니다.

## ⚠️ 현재 상태 확인

현재 `android/app/build.gradle.kts` 파일에서 릴리즈 빌드가 디버그 키를 사용하고 있습니다:

```kotlin
buildTypes {
    release {
        // TODO: Add your own signing config for the release build.
        // Signing with the debug keys for now, so `flutter run --release` works.
        signingConfig = signingConfigs.getByName("debug")  // ← 이 부분을 수정해야 함
    }
}
```

## 🔑 1단계: 서명 키 생성

터미널에서 다음 명령어를 실행하여 릴리즈용 서명 키를 생성합니다:

```bash
# 프로젝트 루트 디렉토리에서 실행
keytool -genkey -v -keystore fortella-release-key.keystore -alias fortella -keyalg RSA -keysize 2048 -validity 10000
```

**입력 정보 예시:**
```
키 저장소 비밀번호 입력: [안전한 비밀번호 입력]
새 비밀번호 다시 입력: [비밀번호 재입력]
이름과 성을 입력하십시오: Michorang
조직 단위 이름을 입력하십시오: Development
조직 이름을 입력하십시오: Michorang
구/군/시 이름을 입력하십시오: Seoul
시/도 이름을 입력하십시오: Seoul
이 조직의 두 자리 국가 코드를 입력하십시오: KR
```

## 📝 2단계: key.properties 파일 생성

`android/key.properties` 파일을 생성하고 다음 내용을 입력합니다:

```properties
storePassword=[1단계에서 입력한 키 저장소 비밀번호]
keyPassword=[1단계에서 입력한 키 저장소 비밀번호]
keyAlias=fortella
storeFile=../fortella-release-key.keystore
```

**실제 예시:**
```properties
storePassword=mySecurePassword123!
keyPassword=mySecurePassword123!
keyAlias=fortella
storeFile=../fortella-release-key.keystore
```

## 🔧 3단계: build.gradle.kts 수정

`android/app/build.gradle.kts` 파일을 수정합니다:

```kotlin
// 파일 상단에 추가 (android 블록 이전)
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.ysoft.fortuneai.foretuneai"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.ysoft.fortuneai.foretuneai"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // 서명 설정 추가
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")  // ← 수정된 부분
            
            // 선택사항: 코드 축소 및 최적화
            minifyEnabled = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}
```

## 📱 4단계: AAB 빌드 생성

설정이 완료되면 다음 명령어로 릴리즈 AAB 파일을 생성합니다:

```bash
# 의존성 업데이트
flutter pub get

# AAB (Android App Bundle) 빌드
flutter build appbundle --release

# 또는 APK 빌드 (테스트용)
flutter build apk --release
```

## 📂 5단계: 생성된 파일 확인

빌드가 성공하면 다음 위치에 파일이 생성됩니다:

```
build/app/outputs/bundle/release/app-release.aab    ← Google Play Store 업로드용
build/app/outputs/apk/release/app-release.apk       ← 직접 설치 테스트용
```

## 🔒 6단계: 보안 주의사항

### 중요 파일 보안 관리
- `fortella-release-key.keystore` - **절대 분실하지 말 것!**
- `android/key.properties` - **Git에 커밋하지 말 것!**

### .gitignore 확인
`.gitignore` 파일에 다음 내용이 있는지 확인:

```gitignore
# Android 서명 키
*.keystore
**/android/key.properties

# 빌드 파일
**/build/
```

## ✅ 7단계: 빌드 테스트

릴리즈 빌드가 정상 작동하는지 확인:

```bash
# 연결된 Android 기기에서 릴리즈 모드 실행
flutter run --release

# 또는 프로파일 모드로 성능 테스트
flutter run --profile
```

## 🚀 8단계: Google Play Store 업로드

1. **Google Play Console** 접속
2. **출시 → 프로덕션** 메뉴
3. **새 출시 만들기**
4. `app-release.aab` 파일 업로드
5. 출시 정보 작성
6. **출시 검토**

## ❌ 문제 해결

### 빌드 오류 발생 시
```bash
# 캐시 정리
flutter clean
flutter pub get

# 다시 빌드
flutter build appbundle --release
```

### 서명 오류 발생 시
- `key.properties` 파일 경로 확인
- 키 저장소 파일 존재 여부 확인
- 비밀번호 정확성 확인

### ProGuard 오류 발생 시
`android/app/proguard-rules.pro` 파일에 다음 규칙 추가:

```proguard
# Flutter
-keep class io.flutter.** { *; }
-keep class androidx.lifecycle.** { *; }

# Google Mobile Ads
-keep class com.google.android.gms.ads.** { *; }

# HTTP requests
-keepattributes *Annotation*
-keepclassmembers class ** {
    @retrofit2.http.* <methods>;
}
```

## 📋 체크리스트

배포 전 최종 확인:
- [ ] 릴리즈 키 생성 완료
- [ ] `key.properties` 파일 생성 완료
- [ ] `build.gradle.kts` 수정 완료
- [ ] AAB 빌드 성공
- [ ] 릴리즈 모드 앱 실행 테스트 완료
- [ ] 모든 기능 정상 작동 확인
- [ ] 키 저장소 파일 백업 완료

---

**⚠️ 중요**: 키 저장소 파일(`fortella-release-key.keystore`)은 절대 분실하지 마세요. 분실 시 앱 업데이트가 불가능합니다!