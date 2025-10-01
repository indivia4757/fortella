#!/usr/bin/env python3
"""
Netlify를 사용한 지원 페이지 배포 스크립트
"""

import os
import subprocess
import webbrowser
import zipfile
from pathlib import Path

def create_deploy_folder():
    """배포용 폴더 생성"""
    print("📁 지원 페이지 배포용 폴더 생성 중...")
    
    deploy_dir = "support_page_deploy"
    if os.path.exists(deploy_dir):
        import shutil
        shutil.rmtree(deploy_dir)
    
    os.makedirs(deploy_dir)
    
    # 필요한 파일들 복사
    files_to_copy = ['support.html']
    for file in files_to_copy:
        if os.path.exists(file):
            import shutil
            # support.html을 index.html로 이름 변경해서 복사
            if file == 'support.html':
                shutil.copy2(file, os.path.join(deploy_dir, 'index.html'))
                print(f"✅ {file} → index.html 복사 완료")
            else:
                shutil.copy2(file, deploy_dir)
                print(f"✅ {file} 복사 완료")
    
    # 개인정보처리방침 폴더도 포함 (상대 링크 때문에)
    if os.path.exists('privacy_policy_deploy'):
        import shutil
        shutil.copytree('privacy_policy_deploy', os.path.join(deploy_dir, 'privacy_policy_deploy'))
        print("✅ privacy_policy_deploy 폴더 복사 완료")
    
    return deploy_dir

def create_zip_file(deploy_dir):
    """ZIP 파일 생성"""
    print("\n📦 ZIP 파일 생성 중...")
    
    zip_filename = "support_page.zip"
    with zipfile.ZipFile(zip_filename, 'w', zipfile.ZIP_DEFLATED) as zipf:
        for root, dirs, files in os.walk(deploy_dir):
            for file in files:
                file_path = os.path.join(root, file)
                arcname = os.path.relpath(file_path, deploy_dir)
                zipf.write(file_path, arcname)
    
    print(f"✅ {zip_filename} 생성 완료")
    return zip_filename

def open_netlify():
    """Netlify 사이트 열기"""
    print("\n🌐 Netlify 사이트를 열어드립니다...")
    webbrowser.open("https://app.netlify.com/drop")
    
    print("\n📋 Netlify 배포 단계:")
    print("1. 위 사이트에서 ZIP 파일을 드래그 앤 드롭")
    print("2. 자동으로 배포 시작")
    print("3. 배포 완료 후 URL 확인")

def main():
    """메인 실행 함수"""
    print("🌐 Netlify를 사용한 Fortella 지원 페이지 배포")
    print("=" * 50)
    
    # 배포용 폴더 생성
    deploy_dir = create_deploy_folder()
    
    # ZIP 파일 생성
    zip_filename = create_zip_file(deploy_dir)
    
    print(f"\n📁 생성된 파일:")
    print(f"   📦 {zip_filename}")
    print(f"   📁 {deploy_dir}/")
    
    # Netlify 사이트 열기
    open_netlify()
    
    print(f"\n🎯 다음 단계:")
    print(f"1. {zip_filename} 파일을 Netlify에 업로드")
    print(f"2. 배포 완료 후 URL 복사")
    print(f"3. App Store Connect의 '지원 URL'에 등록")
    
    print(f"\n💡 예상 URL 형식:")
    print(f"   https://[random-name].netlify.app")
    
    print(f"\n📱 App Store Connect 등록:")
    print(f"   App Store Connect → 앱 정보 → 지원 URL → 생성된 URL 입력")
    
    print(f"\n✉️ 이메일 지원:")
    print(f"   또는 직접 이메일 주소 사용: mailto:support@fortella.app")

if __name__ == "__main__":
    main()