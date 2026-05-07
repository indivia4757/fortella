#!/usr/bin/env python3
"""
현재 아이콘 이미지에서 네모(정사각형) 영역을 추출하여 앱 아이콘으로 설정
"""

from PIL import Image
import os

def extract_square_region(input_path, output_path, size=1024):
    """
    이미지에서 중앙의 정사각형 영역을 추출
    
    Args:
        input_path: 입력 이미지 경로
        output_path: 출력 이미지 경로
        size: 출력 이미지 크기 (정사각형)
    """
    # 이미지 열기
    img = Image.open(input_path)
    
    # RGBA 모드로 변환 (알파 채널 포함)
    if img.mode != 'RGBA':
        img = img.convert('RGBA')
    
    print(f"원본 이미지 크기: {img.size}")
    
    # 이미지의 너비와 높이
    width, height = img.size
    
    # 정사각형을 만들기 위한 크기 결정 (작은 쪽 기준)
    square_size = min(width, height)
    
    # 중앙 정사각형 영역 계산
    left = (width - square_size) // 2
    top = (height - square_size) // 2
    right = left + square_size
    bottom = top + square_size
    
    print(f"추출 영역: left={left}, top={top}, right={right}, bottom={bottom}")
    
    # 정사각형 영역 추출
    square_img = img.crop((left, top, right, bottom))
    
    # 지정된 크기로 리사이즈
    if square_size != size:
        square_img = square_img.resize((size, size), Image.Resampling.LANCZOS)
    
    # 저장
    square_img.save(output_path, 'PNG')
    print(f"정사각형 아이콘 저장 완료: {output_path}")
    print(f"출력 이미지 크기: {square_img.size}")
    
    return square_img

def main():
    # 입력/출력 경로 설정
    base_dir = os.path.dirname(os.path.abspath(__file__))
    input_image = os.path.join(base_dir, "app_store_icon_1024x1024.png")
    output_image = os.path.join(base_dir, "assets", "icon", "app_icon.png")
    
    # assets/icon 디렉토리가 없으면 생성
    os.makedirs(os.path.dirname(output_image), exist_ok=True)
    
    # 정사각형 영역 추출
    print(f"\n입력 이미지: {input_image}")
    print(f"출력 이미지: {output_image}\n")
    
    square_img = extract_square_region(input_image, output_image, size=1024)
    
    print("\n✅ 앱 아이콘 업데이트 완료!")
    print("\n다음 명령어로 플랫폼별 아이콘을 생성하세요:")
    print("  flutter pub run flutter_launcher_icons")

if __name__ == "__main__":
    main()
