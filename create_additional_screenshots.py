#!/usr/bin/env python3
"""
추가 앱스토어 스크린샷 생성 (목업 버전)
"""

from PIL import Image, ImageDraw, ImageFont
import os

# 앱스토어 스크린샷 크기
SCREENSHOT_SIZE = (1290, 2796)

# 브랜드 컬러
BRAND_COLORS = {
    'primary': '#E94560',
    'secondary': '#0F3460', 
    'background': '#1A1A2E',
    'text': '#FFFFFF',
    'accent': '#F9844A',
    'success': '#2ECC71'
}

def create_mockup_screenshot(filename, title, subtitle, features, background_color, accent_color):
    """
    목업 스크린샷 생성
    """
    # 새 이미지 생성
    img = Image.new('RGB', SCREENSHOT_SIZE, background_color)
    draw = ImageDraw.Draw(img)
    
    # 그라데이션 배경
    for y in range(SCREENSHOT_SIZE[1]):
        progress = y / SCREENSHOT_SIZE[1]
        r = int(26 + (15 - 26) * progress)
        g = int(26 + (52 - 26) * progress) 
        b = int(46 + (96 - 46) * progress)
        draw.rectangle([(0, y), (SCREENSHOT_SIZE[0], y+1)], fill=(r, g, b))
    
    # 폰트 설정
    try:
        title_font = ImageFont.truetype("Arial", 84)
        subtitle_font = ImageFont.truetype("Arial", 56)
        feature_font = ImageFont.truetype("Arial", 42)
        small_font = ImageFont.truetype("Arial", 36)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        feature_font = ImageFont.load_default()
        small_font = ImageFont.load_default()
    
    # 앱 로고 영역 (원형)
    logo_center = (SCREENSHOT_SIZE[0] // 2, 400)
    logo_radius = 120
    draw.ellipse([
        (logo_center[0] - logo_radius, logo_center[1] - logo_radius),
        (logo_center[0] + logo_radius, logo_center[1] + logo_radius)
    ], fill=accent_color)
    
    # 로고 텍스트
    logo_text = "F"
    logo_bbox = draw.textbbox((0, 0), logo_text, font=title_font)
    logo_text_width = logo_bbox[2] - logo_bbox[0]
    logo_text_height = logo_bbox[3] - logo_bbox[1]
    draw.text((
        logo_center[0] - logo_text_width // 2,
        logo_center[1] - logo_text_height // 2
    ), logo_text, fill=BRAND_COLORS['text'], font=title_font)
    
    # 메인 타이틀
    title_bbox = draw.textbbox((0, 0), title, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    draw.text((
        (SCREENSHOT_SIZE[0] - title_width) // 2,
        600
    ), title, fill=BRAND_COLORS['text'], font=title_font)
    
    # 서브타이틀
    subtitle_bbox = draw.textbbox((0, 0), subtitle, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    draw.text((
        (SCREENSHOT_SIZE[0] - subtitle_width) // 2,
        720
    ), subtitle, fill=accent_color, font=subtitle_font)
    
    # 기능 목록
    feature_lines = features.split('\n')
    y_start = 900
    for i, feature in enumerate(feature_lines):
        # 체크마크 아이콘
        check_x = (SCREENSHOT_SIZE[0] - 600) // 2
        check_y = y_start + i * 80
        draw.ellipse([
            (check_x, check_y),
            (check_x + 40, check_y + 40)
        ], fill=BRAND_COLORS['success'])
        
        draw.text((check_x + 12, check_y + 8), "✓", fill=BRAND_COLORS['text'], font=small_font)
        
        # 기능 텍스트
        draw.text((check_x + 70, check_y + 5), feature, fill=BRAND_COLORS['text'], font=feature_font)
    
    # 하단 브랜딩
    brand_text = "Powered by Advanced AI Technology"
    brand_bbox = draw.textbbox((0, 0), brand_text, font=small_font)
    brand_width = brand_bbox[2] - brand_bbox[0]
    draw.text((
        (SCREENSHOT_SIZE[0] - brand_width) // 2,
        SCREENSHOT_SIZE[1] - 200
    ), brand_text, fill=BRAND_COLORS['accent'], font=small_font)
    
    # 저장
    img.save(filename, 'PNG', quality=95)
    print(f"✅ 목업 스크린샷 생성: {filename}")

def create_feature_screenshots():
    """
    주요 기능별 스크린샷 생성
    """
    screenshots = [
        {
            'filename': 'appstore_04_ai_analysis.png',
            'title': 'AI Analysis',
            'subtitle': 'Machine Learning Powered',
            'features': 'Advanced Computer Vision\nNatural Language Processing\nPersonalized Predictions\nReal-time Analysis',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['primary']
        },
        {
            'filename': 'appstore_05_detailed_results.png', 
            'title': 'Detailed Results',
            'subtitle': 'Comprehensive Reports',
            'features': 'Life Line Analysis\nLove & Relationship Fortune\nCareer & Wealth Insights\nHealth Predictions',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['accent']
        },
        {
            'filename': 'appstore_06_multilingual.png',
            'title': 'Multilingual',
            'subtitle': 'Global Accessibility', 
            'features': 'Korean Language Support\nEnglish Language Support\nCultural Fortune Traditions\nLocalized Content',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['success']
        },
        {
            'filename': 'appstore_07_user_friendly.png',
            'title': 'User Friendly',
            'subtitle': 'Simple & Intuitive',
            'features': 'Easy Photo Upload\nOne-Tap Analysis\nShare Results Instantly\nSave & Copy Features',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['primary']
        },
        {
            'filename': 'appstore_08_privacy_secure.png',
            'title': 'Privacy & Security',
            'subtitle': 'Your Data Protected',
            'features': 'Local Image Processing\nSecure API Connections\nNo Data Storage\nComplete Privacy',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['accent']
        }
    ]
    
    print("🎨 추가 기능별 스크린샷 생성 시작...")
    
    for screenshot in screenshots:
        create_mockup_screenshot(
            screenshot['filename'],
            screenshot['title'],
            screenshot['subtitle'], 
            screenshot['features'],
            screenshot['background'],
            screenshot['accent']
        )
    
    print("\n🎉 모든 추가 스크린샷 생성 완료!")

if __name__ == "__main__":
    create_feature_screenshots()