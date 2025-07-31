#!/usr/bin/env python3
"""
앱 아이콘 알파 채널 제거 스크립트
App Store 업로드를 위해 투명도를 제거하고 RGB 형식으로 변환
"""

from PIL import Image
import os

def remove_alpha_channel(input_path, output_path):
    """
    이미지에서 알파 채널을 제거하고 RGB로 변환
    """
    try:
        # 원본 이미지 로드
        img = Image.open(input_path)
        
        print(f"📂 원본 이미지: {input_path}")
        print(f"📐 크기: {img.size}")
        print(f"🎨 모드: {img.mode}")
        
        # RGBA 또는 알파 채널이 있는 경우 처리
        if img.mode in ('RGBA', 'LA') or 'transparency' in img.info:
            print("⚠️  알파 채널 감지됨. RGB로 변환 중...")
            
            # 하얀색 배경으로 알파 채널 제거
            if img.mode == 'RGBA':
                # 하얀색 배경 생성
                background = Image.new('RGB', img.size, (255, 255, 255))
                # 알파 채널을 고려하여 합성
                background.paste(img, mask=img.split()[-1])  # 알파 채널을 마스크로 사용
                img = background
            elif img.mode == 'LA':
                # LA 모드 (Grayscale + Alpha)
                img = img.convert('L')  # Grayscale로 변환
                img = img.convert('RGB')  # RGB로 변환
            else:
                img = img.convert('RGB')
        else:
            # 이미 RGB인 경우
            if img.mode != 'RGB':
                img = img.convert('RGB')
            print("✅ 이미 RGB 모드입니다.")
        
        # 결과 저장
        img.save(output_path, 'PNG', quality=100)
        print(f"✅ 저장 완료: {output_path}")
        print(f"🎨 최종 모드: {img.mode}")
        
        return True
        
    except Exception as e:
        print(f"❌ 오류 발생: {e}")
        return False

def fix_all_app_icons():
    """
    모든 앱 아이콘의 알파 채널 제거
    """
    print("🔧 앱 아이콘 알파 채널 제거 시작...")
    
    # 처리할 파일들
    files_to_fix = [
        "assets/icon/app_icon.png",
        "app_store_icon_1024x1024.png"
    ]
    
    # iOS 아이콘들도 처리
    ios_icon_dir = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    if os.path.exists(ios_icon_dir):
        for filename in os.listdir(ios_icon_dir):
            if filename.endswith('.png'):
                files_to_fix.append(os.path.join(ios_icon_dir, filename))
    
    success_count = 0
    total_count = 0
    
    for file_path in files_to_fix:
        if os.path.exists(file_path):
            total_count += 1
            print(f"\n📁 처리 중: {file_path}")
            
            # 백업 생성
            backup_path = file_path + ".backup"
            if not os.path.exists(backup_path):
                import shutil
                shutil.copy2(file_path, backup_path)
                print(f"💾 백업 생성: {backup_path}")
            
            # 알파 채널 제거
            if remove_alpha_channel(file_path, file_path):
                success_count += 1
            else:
                print(f"❌ 실패: {file_path}")
        else:
            print(f"⚠️  파일 없음: {file_path}")
    
    print(f"\n🎉 완료: {success_count}/{total_count} 파일 처리")
    
    # 새로운 App Store 아이콘 생성
    if os.path.exists("assets/icon/app_icon.png"):
        print("\n📱 새로운 App Store 아이콘 생성...")
        try:
            img = Image.open("assets/icon/app_icon.png")
            if img.size != (1024, 1024):
                img = img.resize((1024, 1024), Image.Resampling.LANCZOS)
            
            # RGB 모드 확인
            if img.mode != 'RGB':
                if img.mode in ('RGBA', 'LA'):
                    background = Image.new('RGB', img.size, (255, 255, 255))
                    if img.mode == 'RGBA':
                        background.paste(img, mask=img.split()[-1])
                    img = background
                else:
                    img = img.convert('RGB')
            
            img.save("app_store_icon_1024x1024_fixed.png", 'PNG', quality=100)
            print("✅ app_store_icon_1024x1024_fixed.png 생성 완료")
        except Exception as e:
            print(f"❌ App Store 아이콘 생성 실패: {e}")

def verify_no_alpha():
    """
    알파 채널이 제거되었는지 확인
    """
    print("\n🔍 알파 채널 제거 확인...")
    
    files_to_check = [
        "app_store_icon_1024x1024.png",
        "app_store_icon_1024x1024_fixed.png"
    ]
    
    for file_path in files_to_check:
        if os.path.exists(file_path):
            try:
                img = Image.open(file_path)
                print(f"📄 {file_path}")
                print(f"   크기: {img.size}")
                print(f"   모드: {img.mode}")
                
                if img.mode == 'RGB':
                    print(f"   ✅ 알파 채널 없음")
                elif img.mode in ('RGBA', 'LA'):
                    print(f"   ❌ 알파 채널 있음!")
                else:
                    print(f"   ⚠️  확인 필요: {img.mode}")
            except Exception as e:
                print(f"   ❌ 읽기 오류: {e}")

if __name__ == "__main__":
    fix_all_app_icons()
    verify_no_alpha()
    
    print("\n📋 다음 단계:")
    print("1. Xcode에서 Assets.xcassets → AppIcon 확인")
    print("2. 필요시 app_store_icon_1024x1024_fixed.png를 App Store Connect에 업로드")
    print("3. Archive 재생성 및 업로드")