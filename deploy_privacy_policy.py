#!/usr/bin/env python3
"""
개인정보처리방침 GitHub Pages 배포 스크립트
"""

import os
import shutil
import subprocess
import sys

def check_git_installed():
    """Git이 설치되어 있는지 확인"""
    try:
        subprocess.run(['git', '--version'], check=True, capture_output=True)
        return True
    except (subprocess.CalledProcessError, FileNotFoundError):
        return False

def create_github_repo():
    """GitHub 저장소 생성 가이드"""
    print("🔧 GitHub 저장소 생성이 필요합니다.")
    print("\n📋 다음 단계를 따라하세요:")
    print("1. https://github.com 접속")
    print("2. 'New repository' 클릭")
    print("3. Repository name: 'fortella-privacy' 입력")
    print("4. Public 선택")
    print("5. 'Create repository' 클릭")
    print("6. 생성된 저장소 URL을 복사")
    
    repo_url = input("\n📝 GitHub 저장소 URL을 입력하세요 (예: https://github.com/username/fortella-privacy): ")
    return repo_url

def setup_local_repo(repo_url):
    """로컬 Git 저장소 설정"""
    print(f"\n🔧 로컬 저장소 설정 중...")
    
    # 기존 .git 폴더가 있으면 제거
    if os.path.exists('.git'):
        shutil.rmtree('.git')
    
    # Git 초기화
    subprocess.run(['git', 'init'], check=True)
    subprocess.run(['git', 'add', '.'], check=True)
    subprocess.run(['git', 'commit', '-m', 'Initial commit: Privacy Policy'], check=True)
    
    # 원격 저장소 추가
    subprocess.run(['git', 'branch', '-M', 'main'], check=True)
    subprocess.run(['git', 'remote', 'add', 'origin', repo_url], check=True)
    
    print("✅ 로컬 저장소 설정 완료")

def prepare_files():
    """배포용 파일 준비"""
    print("\n📁 배포용 파일 준비 중...")
    
    # privacy_policy.html을 index.html로 복사
    if os.path.exists('privacy_policy.html'):
        shutil.copy('privacy_policy.html', 'index.html')
        print("✅ index.html 생성 완료")
    else:
        print("❌ privacy_policy.html 파일을 찾을 수 없습니다.")
        return False
    
    # README.md 생성
    readme_content = """# Fortella Privacy Policy

This repository contains the privacy policy for the Fortella app.

## Links
- [Privacy Policy (Korean)](index.html#ko)
- [Privacy Policy (English)](index.html#en)

## Contact
- Email: privacy@fortella.app
- Support: support@fortella.app
"""
    
    with open('README.md', 'w', encoding='utf-8') as f:
        f.write(readme_content)
    
    print("✅ README.md 생성 완료")
    return True

def deploy_to_github():
    """GitHub Pages에 배포"""
    print("\n🚀 GitHub Pages 배포 중...")
    
    try:
        # 파일 커밋
        subprocess.run(['git', 'add', '.'], check=True)
        subprocess.run(['git', 'commit', '-m', 'Update privacy policy'], check=True)
        
        # GitHub에 푸시
        subprocess.run(['git', 'push', '-u', 'origin', 'main'], check=True)
        
        print("✅ GitHub에 푸시 완료")
        return True
        
    except subprocess.CalledProcessError as e:
        print(f"❌ Git 푸시 실패: {e}")
        return False

def setup_github_pages():
    """GitHub Pages 설정 가이드"""
    print("\n🌐 GitHub Pages 설정:")
    print("1. GitHub 저장소 페이지로 이동")
    print("2. Settings 탭 클릭")
    print("3. 왼쪽 메뉴에서 'Pages' 클릭")
    print("4. Source: 'Deploy from a branch' 선택")
    print("5. Branch: 'main' 선택")
    print("6. 'Save' 클릭")
    print("7. 몇 분 후 배포 완료")

def main():
    """메인 실행 함수"""
    print("🌐 Fortella 개인정보처리방침 GitHub Pages 배포")
    print("=" * 50)
    
    # Git 설치 확인
    if not check_git_installed():
        print("❌ Git이 설치되어 있지 않습니다.")
        print("📥 https://git-scm.com/ 에서 Git을 설치하세요.")
        return
    
    # 파일 준비
    if not prepare_files():
        return
    
    # GitHub 저장소 URL 입력
    repo_url = create_github_repo()
    if not repo_url:
        print("❌ 저장소 URL이 필요합니다.")
        return
    
    # 로컬 저장소 설정
    try:
        setup_local_repo(repo_url)
    except subprocess.CalledProcessError as e:
        print(f"❌ Git 설정 실패: {e}")
        return
    
    # 배포
    if deploy_to_github():
        setup_github_pages()
        
        # 예상 URL 출력
        username = repo_url.split('/')[-2]
        expected_url = f"https://{username}.github.io/fortella-privacy/"
        
        print(f"\n🎉 배포 완료!")
        print(f"📱 예상 URL: {expected_url}")
        print(f"⏰ 몇 분 후 접속 가능합니다.")
        
        print(f"\n📋 App Store Connect 설정:")
        print(f"1. App Store Connect → MyApps → Fortella")
        print(f"2. App Information → Privacy Policy URL")
        print(f"3. URL 입력: {expected_url}")
        
    else:
        print("❌ 배포 실패")

if __name__ == "__main__":
    main() 