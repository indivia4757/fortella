#!/usr/bin/env python3
"""
Fortella 앱스토어 마케팅 스크린샷 생성 스크립트
"""

from PIL import Image, ImageDraw, ImageFont
import os

# 앱스토어 스크린샷 크기 (iPhone 6.7인치)
SCREENSHOT_SIZE = (1290, 2796)

# 브랜드 컬러
BRAND_COLORS = {
    'primary': '#E94560',     # 메인 레드
    'secondary': '#0F3460',   # 네이비 블루
    'background': '#1A1A2E',  # 다크 블루
    'text': '#FFFFFF',        # 화이트
    'accent': '#F9844A'       # 오렌지
}

def add_marketing_overlay(image_path, output_path, title_text, subtitle_text, feature_text):
    """
    스크린샷에 마케팅 텍스트 오버레이 추가
    """
    try:
        # 원본 이미지 로드
        img = Image.open(image_path)
        
        # 이미지 크기를 앱스토어 요구사항에 맞게 조정
        img = img.resize(SCREENSHOT_SIZE, Image.Resampling.LANCZOS)
        
        # 그라데이션 오버레이 생성
        overlay = Image.new('RGBA', SCREENSHOT_SIZE, (0, 0, 0, 0))
        draw = ImageDraw.Draw(overlay)
        
        # 상단 그라데이션 영역 (브랜딩용)
        for y in range(300):
            alpha = int(255 * (300 - y) / 300 * 0.8)
            color = (26, 26, 46, alpha)  # 브랜드 배경색
            draw.rectangle([(0, y), (SCREENSHOT_SIZE[0], y+1)], fill=color)
        
        # 하단 그라데이션 영역 (기능 설명용)
        for y in range(200):
            alpha = int(255 * y / 200 * 0.7)
            start_y = SCREENSHOT_SIZE[1] - 200 + y
            color = (15, 52, 96, alpha)  # 세컨더리 배경색
            draw.rectangle([(0, start_y), (SCREENSHOT_SIZE[0], start_y+1)], fill=color)
        
        # 원본 이미지와 오버레이 합성
        result = Image.alpha_composite(img.convert('RGBA'), overlay)
        result_draw = ImageDraw.Draw(result)
        
        # 폰트 크기 설정 (시스템 기본 폰트 사용)
        try:
            title_font = ImageFont.truetype("Arial", 72)
            subtitle_font = ImageFont.truetype("Arial", 48)
            feature_font = ImageFont.truetype("Arial", 36)
        except:
            # 폰트를 찾을 수 없는 경우 기본 폰트 사용
            title_font = ImageFont.load_default()
            subtitle_font = ImageFont.load_default()
            feature_font = ImageFont.load_default()
        
        # 텍스트 추가
        # 메인 타이틀
        title_bbox = result_draw.textbbox((0, 0), title_text, font=title_font)
        title_width = title_bbox[2] - title_bbox[0]
        title_x = (SCREENSHOT_SIZE[0] - title_width) // 2
        result_draw.text((title_x, 80), title_text, fill=BRAND_COLORS['text'], font=title_font)
        
        # 서브타이틀
        subtitle_bbox = result_draw.textbbox((0, 0), subtitle_text, font=subtitle_font)
        subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
        subtitle_x = (SCREENSHOT_SIZE[0] - subtitle_width) // 2
        result_draw.text((subtitle_x, 180), subtitle_text, fill=BRAND_COLORS['accent'], font=subtitle_font)
        
        # 기능 설명 (하단)
        feature_lines = feature_text.split('\n')
        y_start = SCREENSHOT_SIZE[1] - 150
        for i, line in enumerate(feature_lines):
            feature_bbox = result_draw.textbbox((0, 0), line, font=feature_font)
            feature_width = feature_bbox[2] - feature_bbox[0]
            feature_x = (SCREENSHOT_SIZE[0] - feature_width) // 2
            result_draw.text((feature_x, y_start + i * 40), line, fill=BRAND_COLORS['text'], font=feature_font)
        
        # 결과 저장
        result.convert('RGB').save(output_path, 'PNG', quality=95)
        print(f"✅ 마케팅 스크린샷 생성 완료: {output_path}")
        
    except Exception as e:
        print(f"❌ 이미지 처리 오류: {e}")

def create_all_marketing_screenshots():
    """
    모든 마케팅 스크린샷 생성
    """
    screenshots = [
        {
            'input': 'screenshot_home.png',
            'output': 'appstore_01_home.png',
            'title': 'Fortella',
            'subtitle': 'AI Fortune Telling',
            'features': 'Choose Palm Reading or Face Reading\nAdvanced AI Analysis Technology'
        },
        {
            'input': 'screenshot_palm_selection.png',
            'output': 'appstore_02_palm.png',
            'title': 'Palm Reading',
            'subtitle': 'AI-Powered Analysis',
            'features': 'Upload Both Hands Photos\nDetailed Life Prediction'
        },
        {
            'input': 'screenshot_face_selection.png',
            'output': 'appstore_03_face.png',
            'title': 'Face Reading',
            'subtitle': 'Physiognomy Analysis',
            'features': 'Comprehensive Fortune Analysis\nPersonalized Insights & Advice'
        }
    ]
    
    print("🎨 Fortella 앱스토어 마케팅 스크린샷 생성 시작...")
    
    for screenshot in screenshots:
        if os.path.exists(screenshot['input']):
            add_marketing_overlay(
                screenshot['input'],
                screenshot['output'],
                screenshot['title'],
                screenshot['subtitle'],
                screenshot['features']
            )
        else:
            print(f"⚠️  원본 파일을 찾을 수 없습니다: {screenshot['input']}")
    
    print("\n🎉 마케팅 스크린샷 생성 완료!")
    print("\n📱 생성된 파일들:")
    for screenshot in screenshots:
        if os.path.exists(screenshot['output']):
            print(f"   • {screenshot['output']}")

if __name__ == "__main__":
    create_all_marketing_screenshots()