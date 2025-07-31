#!/usr/bin/env python3
"""
iOS 앱 아이콘 생성 스크립트
assets/icon/app_icon.png를 기반으로 iOS에 필요한 모든 크기의 아이콘 생성
"""

from PIL import Image
import os
import json

# iOS 앱 아이콘 크기 정의
IOS_ICON_SIZES = {
    # App Store
    "App-Store": "1024x1024",
    
    # iPhone
    "iPhone-180": "180x180",    # iPhone App iOS 7-18 60pt@3x
    "iPhone-120": "120x120",    # iPhone App iOS 7-18 60pt@2x, iPhone Spotlight iOS 7-18 40pt@3x
    "iPhone-87": "87x87",       # iPhone Settings iOS 8-18 29pt@3x
    "iPhone-80": "80x80",       # iPhone Spotlight iOS 7-18 40pt@2x
    "iPhone-60": "60x60",       # iPhone App iOS 7-18 60pt@1x, iPhone Spotlight iOS 7-18 40pt@1.5x
    "iPhone-58": "58x58",       # iPhone Settings iOS 8-18 29pt@2x
    "iPhone-40": "40x40",       # iPhone Spotlight iOS 7-18 40pt@1x
    "iPhone-29": "29x29",       # iPhone Settings iOS 8-18 29pt@1x
    "iPhone-20": "20x20",       # iPhone Notification iOS 7-18 20pt@1x
    
    # iPad
    "iPad-152": "152x152",      # iPad App iOS 7-18 76pt@2x
    "iPad-144": "144x144",      # iPad App iOS 7-18 72pt@2x
    "iPad-120": "120x120",      # iPad App iOS 7-18 60pt@2x
    "iPad-100": "100x100",      # iPad Spotlight iOS 7-18 50pt@2x
    "iPad-80": "80x80",         # iPad Spotlight iOS 7-18 40pt@2x
    "iPad-76": "76x76",         # iPad App iOS 7-18 76pt@1x
    "iPad-58": "58x58",         # iPad Settings iOS 8-18 29pt@2x
    "iPad-40": "40x40",         # iPad Spotlight iOS 7-18 40pt@1x
    "iPad-29": "29x29",         # iPad Settings iOS 8-18 29pt@1x
    "iPad-20": "20x20",         # iPad Notification iOS 7-18 20pt@1x
}

def create_ios_icons():
    """
    iOS 앱 아이콘들을 생성하는 메인 함수
    """
    input_file = "assets/icon/app_icon.png"
    output_dir = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    
    print("🎨 iOS 앱 아이콘 생성 시작...")
    print(f"📂 입력 파일: {input_file}")
    print(f"📁 출력 디렉토리: {output_dir}")
    
    # 입력 파일 확인
    if not os.path.exists(input_file):
        print(f"❌ 입력 파일을 찾을 수 없습니다: {input_file}")
        return False
    
    # 출력 디렉토리 생성
    os.makedirs(output_dir, exist_ok=True)
    
    try:
        # 원본 이미지 로드
        original_image = Image.open(input_file)
        print(f"📐 원본 이미지 크기: {original_image.size}")
        
        # 정사각형인지 확인
        if original_image.size[0] != original_image.size[1]:
            print("⚠️  원본 이미지가 정사각형이 아닙니다. 정사각형으로 크롭합니다.")
            # 더 작은 차원에 맞춰 중앙에서 크롭
            min_dimension = min(original_image.size)
            left = (original_image.size[0] - min_dimension) // 2
            top = (original_image.size[1] - min_dimension) // 2
            right = left + min_dimension
            bottom = top + min_dimension
            original_image = original_image.crop((left, top, right, bottom))
            print(f"✂️  크롭 후 크기: {original_image.size}")
        
        # 각 크기별 아이콘 생성
        contents_json = {
            "images": [],
            "info": {
                "author": "xcode",
                "version": 1
            }
        }
        
        for name, size_str in IOS_ICON_SIZES.items():
            width, height = map(int, size_str.split('x'))
            
            # 이미지 리사이징
            resized_image = original_image.resize((width, height), Image.Resampling.LANCZOS)
            
            # 파일명 생성
            filename = f"icon_{width}x{height}.png"
            output_path = os.path.join(output_dir, filename)
            
            # 이미지 저장
            resized_image.save(output_path, "PNG", quality=100)
            print(f"✅ 생성 완료: {filename} ({width}x{height})")
            
            # Contents.json 항목 추가
            if "App-Store" in name:
                # App Store 아이콘은 별도 처리
                contents_json["images"].append({
                    "filename": filename,
                    "idiom": "universal",
                    "platform": "ios",
                    "size": f"{width//1}x{height//1}"
                })
            elif "iPhone" in name:
                # iPhone 아이콘
                if width == 180:
                    scale = "3x"
                    pt_size = "60x60"
                elif width == 120:
                    scale = "2x"
                    pt_size = "60x60"
                elif width == 87:
                    scale = "3x"
                    pt_size = "29x29"
                elif width == 80:
                    scale = "2x"
                    pt_size = "40x40"
                elif width == 58:
                    scale = "2x"
                    pt_size = "29x29"
                elif width == 60:
                    scale = "3x"
                    pt_size = "20x20"
                elif width == 40:
                    scale = "2x"
                    pt_size = "20x20"
                elif width == 29:
                    scale = "1x"
                    pt_size = "29x29"
                elif width == 20:
                    scale = "1x"
                    pt_size = "20x20"
                else:
                    continue
                    
                contents_json["images"].append({
                    "filename": filename,
                    "idiom": "iphone",
                    "scale": scale,
                    "size": pt_size
                })
            elif "iPad" in name:
                # iPad 아이콘 (필요시 추가)
                pass
        
        # Contents.json 파일 생성
        contents_path = os.path.join(output_dir, "Contents.json")
        with open(contents_path, 'w', encoding='utf-8') as f:
            json.dump(contents_json, f, indent=2)
        
        print(f"📄 Contents.json 생성 완료: {contents_path}")
        
        # App Store용 1024x1024 아이콘도 루트에 복사
        app_store_icon = os.path.join(output_dir, "icon_1024x1024.png")
        if os.path.exists(app_store_icon):
            import shutil
            shutil.copy2(app_store_icon, "app_store_icon_1024x1024.png")
            print("📱 App Store용 1024x1024 아이콘을 루트에 복사했습니다.")
        
        print(f"\n🎉 iOS 앱 아이콘 생성 완료!")
        print(f"📊 총 {len(IOS_ICON_SIZES)}개의 아이콘이 생성되었습니다.")
        print(f"📁 위치: {output_dir}")
        
        return True
        
    except Exception as e:
        print(f"❌ 오류 발생: {e}")
        return False

def verify_icons():
    """
    생성된 아이콘들을 검증
    """
    output_dir = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    
    print("\n🔍 생성된 아이콘 검증 중...")
    
    for name, size_str in IOS_ICON_SIZES.items():
        width, height = map(int, size_str.split('x'))
        filename = f"icon_{width}x{height}.png"
        filepath = os.path.join(output_dir, filename)
        
        if os.path.exists(filepath):
            try:
                img = Image.open(filepath)
                if img.size == (width, height):
                    print(f"✅ {filename}: OK ({img.size})")
                else:
                    print(f"❌ {filename}: 크기 불일치 ({img.size} != {width}x{height})")
            except Exception as e:
                print(f"❌ {filename}: 읽기 오류 - {e}")
        else:
            print(f"❌ {filename}: 파일 없음")

if __name__ == "__main__":
    success = create_ios_icons()
    if success:
        verify_icons()
        print("\n📋 다음 단계:")
        print("1. Xcode에서 ios/Runner.xcworkspace 열기")
        print("2. Runner > Assets.xcassets > AppIcon 확인")
        print("3. 아이콘들이 올바르게 등록되었는지 확인")
        print("4. app_store_icon_1024x1024.png를 App Store Connect에 업로드")
    else:
        print("\n❌ 아이콘 생성에 실패했습니다.")