#!/usr/bin/env python3
"""
iPad Pro 13인치용 앱스토어 스크린샷 생성
해상도: 2064 x 2752 픽셀
"""

from PIL import Image, ImageDraw, ImageFont
import os

# iPad Pro 13인치 스크린샷 크기
IPAD_SCREENSHOT_SIZE = (2064, 2752)

# 브랜드 컬러
BRAND_COLORS = {
    'primary': '#E94560',
    'secondary': '#0F3460', 
    'background': '#1A1A2E',
    'text': '#FFFFFF',
    'accent': '#F9844A',
    'success': '#2ECC71'
}

def create_ipad_mockup_screenshot(filename, title, subtitle, features, background_color, accent_color):
    """
    iPad용 목업 스크린샷 생성
    """
    # 새 이미지 생성
    img = Image.new('RGB', IPAD_SCREENSHOT_SIZE, background_color)
    draw = ImageDraw.Draw(img)
    
    # 그라데이션 배경
    for y in range(IPAD_SCREENSHOT_SIZE[1]):
        progress = y / IPAD_SCREENSHOT_SIZE[1]
        r = int(26 + (15 - 26) * progress)
        g = int(26 + (52 - 26) * progress) 
        b = int(46 + (96 - 46) * progress)
        draw.rectangle([(0, y), (IPAD_SCREENSHOT_SIZE[0], y+1)], fill=(r, g, b))
    
    # 폰트 설정 (iPad는 더 큰 폰트 사용)
    try:
        title_font = ImageFont.truetype("Arial", 120)
        subtitle_font = ImageFont.truetype("Arial", 80)
        feature_font = ImageFont.truetype("Arial", 60)
        small_font = ImageFont.truetype("Arial", 50)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        feature_font = ImageFont.load_default()
        small_font = ImageFont.load_default()
    
    # 앱 로고 영역 (원형) - iPad에 맞게 크기 조정
    logo_center = (IPAD_SCREENSHOT_SIZE[0] // 2, 500)
    logo_radius = 160
    draw.ellipse([
        (logo_center[0] - logo_radius, logo_center[1] - logo_radius),
        (logo_center[0] + logo_radius, logo_center[1] + logo_radius)
    ], fill=accent_color)
    
    # 로고 텍스트
    logo_text = "F"
    try:
        logo_font = ImageFont.truetype("Arial", 160)
    except:
        logo_font = title_font
    
    logo_bbox = draw.textbbox((0, 0), logo_text, font=logo_font)
    logo_text_width = logo_bbox[2] - logo_bbox[0]
    logo_text_height = logo_bbox[3] - logo_bbox[1]
    draw.text((
        logo_center[0] - logo_text_width // 2,
        logo_center[1] - logo_text_height // 2
    ), logo_text, fill=BRAND_COLORS['text'], font=logo_font)
    
    # 메인 타이틀
    title_bbox = draw.textbbox((0, 0), title, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - title_width) // 2,
        800
    ), title, fill=BRAND_COLORS['text'], font=title_font)
    
    # 서브타이틀
    subtitle_bbox = draw.textbbox((0, 0), subtitle, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - subtitle_width) // 2,
        950
    ), subtitle, fill=accent_color, font=subtitle_font)
    
    # 기능 목록 - iPad에 맞게 레이아웃 조정
    feature_lines = features.split('\n')
    y_start = 1200
    for i, feature in enumerate(feature_lines):
        # 체크마크 아이콘
        check_x = (IPAD_SCREENSHOT_SIZE[0] - 800) // 2
        check_y = y_start + i * 120
        draw.ellipse([
            (check_x, check_y),
            (check_x + 60, check_y + 60)
        ], fill=BRAND_COLORS['success'])
        
        draw.text((check_x + 18, check_y + 12), "✓", fill=BRAND_COLORS['text'], font=small_font)
        
        # 기능 텍스트
        draw.text((check_x + 100, check_y + 8), feature, fill=BRAND_COLORS['text'], font=feature_font)
    
    # 하단 브랜딩
    brand_text = "Powered by Advanced AI Technology"
    brand_bbox = draw.textbbox((0, 0), brand_text, font=small_font)
    brand_width = brand_bbox[2] - brand_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - brand_width) // 2,
        IPAD_SCREENSHOT_SIZE[1] - 250
    ), brand_text, fill=BRAND_COLORS['accent'], font=small_font)
    
    # 저장
    img.save(filename, 'PNG', quality=95)
    print(f"✅ iPad 스크린샷 생성: {filename}")

def create_ipad_screenshots():
    """
    iPad Pro 13인치용 스크린샷 생성
    """
    screenshots = [
        {
            'filename': 'ipad_01_home.png',
            'title': 'Fortella',
            'subtitle': 'AI Fortune Analysis',
            'features': 'Choose Palm Reading or Face Reading\nAdvanced AI Technology\nMultilingual Support\nInstant Results',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['primary']
        },
        {
            'filename': 'ipad_02_palm_reading.png',
            'title': 'Palm Reading',
            'subtitle': 'Discover Your Life Lines',
            'features': 'Left & Right Hand Analysis\nLife, Heart, Head Lines\nFuture Predictions\nDetailed Fortune Report',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['accent']
        },
        {
            'filename': 'ipad_03_face_reading.png',
            'title': 'Face Reading',
            'subtitle': 'Analyze Your Features',
            'features': 'Facial Feature Analysis\nPersonality Insights\nFortune Predictions\nPositive Guidance',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['success']
        },
        {
            'filename': 'ipad_04_ai_analysis.png',
            'title': 'AI Analysis',
            'subtitle': 'Machine Learning Powered',
            'features': 'Advanced Computer Vision\nNatural Language Processing\nPersonalized Predictions\nReal-time Analysis',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['primary']
        },
        {
            'filename': 'ipad_05_detailed_results.png', 
            'title': 'Detailed Results',
            'subtitle': 'Comprehensive Reports',
            'features': 'Life Line Analysis\nLove & Relationship Fortune\nCareer & Wealth Insights\nHealth Predictions',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['accent']
        },
        {
            'filename': 'ipad_06_multilingual.png',
            'title': 'Multilingual',
            'subtitle': 'Global Accessibility', 
            'features': 'Korean Language Support\nEnglish Language Support\nCultural Fortune Traditions\nLocalized Content',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['success']
        },
        {
            'filename': 'ipad_07_user_friendly.png',
            'title': 'User Friendly',
            'subtitle': 'Simple & Intuitive',
            'features': 'Easy Photo Upload\nOne-Tap Analysis\nShare Results Instantly\nSave & Copy Features',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['primary']
        },
        {
            'filename': 'ipad_08_privacy_secure.png',
            'title': 'Privacy & Security',
            'subtitle': 'Your Data Protected',
            'features': 'Local Image Processing\nSecure API Connections\nNo Data Storage\nComplete Privacy',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['accent']
        },
        {
            'filename': 'ipad_09_entertainment.png',
            'title': 'Entertainment',
            'subtitle': 'Fun & Engaging',
            'features': 'Fortune Telling for Fun\nShare with Friends\nDiscover Hidden Talents\nPositive Insights',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['success']
        },
        {
            'filename': 'ipad_10_advanced_features.png',
            'title': 'Advanced Features',
            'subtitle': 'Professional Analysis',
            'features': 'Both Hands Analysis\nAge-Specific Predictions\nComprehensive Life Reading\nProfessional Fortune Insights',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['primary']
        },
        {
            'filename': 'ipad_11_cultural_insights.png',
            'title': 'Cultural Insights',
            'subtitle': 'Traditional Wisdom',
            'features': 'Eastern Fortune Traditions\nWestern Palm Reading\nCultural Adaptation\nAuthentic Analysis',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['accent']
        },
        {
            'filename': 'ipad_12_share_results.png',
            'title': 'Share Results',
            'subtitle': 'Connect & Share',
            'features': 'Share Fortune Results\nCopy to Clipboard\nSocial Media Ready\nFriend Recommendations',
            'background': BRAND_COLORS['secondary'],
            'accent': BRAND_COLORS['success']
        },
        {
            'filename': 'ipad_13_download_now.png',
            'title': 'Download Now',
            'subtitle': 'Start Your Fortune Journey',
            'features': 'Free to Download\nNo Registration Required\nInstant Analysis\nBegin Your Adventure',
            'background': BRAND_COLORS['background'],
            'accent': BRAND_COLORS['primary']
        }
    ]
    
    print("🎨 iPad Pro 13인치용 스크린샷 생성 시작...")
    print(f"📱 해상도: {IPAD_SCREENSHOT_SIZE[0]} x {IPAD_SCREENSHOT_SIZE[1]}")
    
    for i, screenshot in enumerate(screenshots, 1):
        print(f"🔄 생성 중... ({i}/13) {screenshot['filename']}")
        create_ipad_mockup_screenshot(
            screenshot['filename'],
            screenshot['title'],
            screenshot['subtitle'], 
            screenshot['features'],
            screenshot['background'],
            screenshot['accent']
        )
    
    print("\n🎉 모든 iPad 스크린샷 생성 완료!")
    print("📁 생성된 파일:")
    for screenshot in screenshots:
        print(f"   - {screenshot['filename']}")

if __name__ == "__main__":
    create_ipad_screenshots()