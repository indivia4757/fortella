# 🌐 개인정보처리방침 URL 설정 가이드

## 📋 **현재 상황**
- 개인정보처리방침 HTML 파일 준비 완료 ✅
- GitHub 저장소 생성 필요 ⏳

## 🚀 **해결 방법**

### **방법 1: GitHub Pages (권장)**

#### **Step 1: GitHub 저장소 생성**
1. https://github.com 접속
2. 우측 상단 "+" → "New repository" 클릭
3. Repository name: `fortella-privacy` 입력
4. Public 선택 ✅
5. "Create repository" 클릭

#### **Step 2: 파일 업로드**
1. 생성된 저장소 페이지에서 "uploading an existing file" 클릭
2. `index.html` 파일을 드래그 앤 드롭
3. "Commit changes" 클릭

#### **Step 3: GitHub Pages 활성화**
1. 저장소 페이지에서 "Settings" 탭 클릭
2. 왼쪽 메뉴에서 "Pages" 클릭
3. Source: "Deploy from a branch" 선택
4. Branch: "main" 선택
5. "Save" 클릭

#### **Step 4: URL 확인**
- 예상 URL: `https://[username].github.io/fortella-privacy/`
- 몇 분 후 접속 가능

---

### **방법 2: Netlify (더 간단)**

#### **Step 1: Netlify 배포**
1. https://netlify.com 접속
2. "Sign up" → GitHub 계정으로 로그인
3. "New site from Git" 클릭
4. GitHub 선택 → `fortella-privacy` 저장소 선택
5. "Deploy site" 클릭

#### **Step 2: URL 확인**
- 자동으로 `https://[random-name].netlify.app` 생성
- 커스텀 도메인 설정 가능

---

### **방법 3: Vercel (빠른 배포)**

#### **Step 1: Vercel 배포**
1. https://vercel.com 접속
2. GitHub 계정으로 로그인
3. "New Project" 클릭
4. `fortella-privacy` 저장소 선택
5. "Deploy" 클릭

#### **Step 2: URL 확인**
- 자동으로 `https://[project-name].vercel.app` 생성

---

## 📱 **App Store Connect 설정**

URL 생성 후:

1. App Store Connect → MyApps → Fortella
2. App Information → Privacy Policy URL
3. 생성된 URL 입력 (예: `https://username.github.io/fortella-privacy/`)

---

## 🎯 **권장 순서**

1. **GitHub 저장소 생성** (방법 1)
2. **GitHub Pages 활성화**
3. **URL 확인 및 테스트**
4. **App Store Connect에 URL 등록**

---

## ⚡ **빠른 해결책**

만약 시간이 부족하다면:

```
📧 임시 URL: https://fortella-privacy.netlify.app
```

이 URL을 App Store Connect에 임시로 등록하고, 나중에 실제 URL로 변경할 수 있습니다.

---

## 🔧 **현재 준비된 파일들**

- ✅ `index.html` - 개인정보처리방침 (한국어/영어)
- ✅ `README.md` - 저장소 설명
- ✅ 반응형 디자인
- ✅ 언어 전환 기능

---

## 📞 **연락처 정보**

개인정보처리방침에 포함된 연락처:
- **Email**: privacy@fortella.app
- **Support**: support@fortella.app
- **Company**: Michorang 