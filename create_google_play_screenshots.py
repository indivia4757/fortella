#!/usr/bin/env python3
"""
Google Play Store용 스크린샷 생성
다양한 Android 기기 해상도 지원
"""

from PIL import Image, ImageDraw, ImageFont
import os

# Google Play Store 스크린샷 크기 (주요 Android 해상도)
SCREENSHOT_SIZES = {
    'phone': (1080, 1920),      # FHD 스마트폰 (16:9)
    'phone_tall': (1080, 2340), # 긴 화면 스마트폰 (19.5:9)
    'tablet_7': (1200, 1920),   # 7인치 태블릿
    'tablet_10': (1600, 2560),  # 10인치 태블릿
}

# 실제 앱에서 사용하는 브랜드 컬러
BRAND_COLORS = {
    'primary': '#E94560',
    'secondary': '#0F3460',
    'background': '#1A1A2E',
    'card_bg': '#3C4F76',
    'text_white': '#FFFFFF',
    'accent': '#F9844A',
    'success': '#2ECC71',
    'gradient_start': '#1A1A2E',
    'gradient_end': '#0F3460'
}

def hex_to_rgb(hex_color):
    """HEX 색상을 RGB 튜플로 변환"""
    hex_color = hex_color.lstrip('#')
    return tuple(int(hex_color[i:i+2], 16) for i in (0, 2, 4))

def create_gradient_background(draw, size):
    """그라데이션 배경 생성"""
    gradient_start = hex_to_rgb(BRAND_COLORS['gradient_start'])
    gradient_end = hex_to_rgb(BRAND_COLORS['gradient_end'])
    
    for y in range(size[1]):
        progress = y / size[1]
        r = int(gradient_start[0] + (gradient_end[0] - gradient_start[0]) * progress)
        g = int(gradient_start[1] + (gradient_end[1] - gradient_start[1]) * progress)
        b = int(gradient_start[2] + (gradient_end[2] - gradient_start[2]) * progress)
        draw.rectangle([(0, y), (size[0], y+1)], fill=(r, g, b))

def get_fonts_for_size(size):
    """크기에 맞는 폰트 반환"""
    if size == SCREENSHOT_SIZES['phone']:
        # 일반 스마트폰용
        fonts = {
            'title': 60,
            'subtitle': 45,
            'korean': 70,
            'desc': 35,
            'button': 50,
            'button_desc': 32,
            'small': 30
        }
    elif size == SCREENSHOT_SIZES['phone_tall']:
        # 긴 화면 스마트폰용
        fonts = {
            'title': 65,
            'subtitle': 50,
            'korean': 75,
            'desc': 38,
            'button': 55,
            'button_desc': 35,
            'small': 32
        }
    elif size == SCREENSHOT_SIZES['tablet_7']:
        # 7인치 태블릿용
        fonts = {
            'title': 75,
            'subtitle': 55,
            'korean': 85,
            'desc': 45,
            'button': 65,
            'button_desc': 40,
            'small': 38
        }
    else:  # tablet_10
        # 10인치 태블릿용
        fonts = {
            'title': 95,
            'subtitle': 70,
            'korean': 105,
            'desc': 55,
            'button': 80,
            'button_desc': 50,
            'small': 45
        }
    
    try:
        return {
            'title': ImageFont.truetype("Arial", fonts['title']),
            'subtitle': ImageFont.truetype("Arial", fonts['subtitle']),
            'korean': ImageFont.truetype("Arial", fonts['korean']),
            'desc': ImageFont.truetype("Arial", fonts['desc']),
            'button': ImageFont.truetype("Arial", fonts['button']),
            'button_desc': ImageFont.truetype("Arial", fonts['button_desc']),
            'small': ImageFont.truetype("Arial", fonts['small'])
        }
    except:
        default = ImageFont.load_default()
        return {
            'title': default,
            'subtitle': default,
            'korean': default,
            'desc': default,
            'button': default,
            'button_desc': default,
            'small': default
        }

def create_android_home_screen(size, device_type):
    """Android 홈 화면 생성"""
    img = Image.new('RGB', size, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    create_gradient_background(draw, size)
    
    fonts = get_fonts_for_size(size)
    
    # 상단 여백 계산
    top_margin = size[1] // 10
    
    # Fortella 타이틀
    title_bbox = draw.textbbox((0, 0), "Fortella", font=fonts['title'])
    title_width = title_bbox[2] - title_bbox[0]
    draw.text((
        (size[0] - title_width) // 2,
        top_margin
    ), "Fortella", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['title'])
    
    # 서브타이틀
    subtitle = "AI Fortune Analysis"
    subtitle_bbox = draw.textbbox((0, 0), subtitle, font=fonts['subtitle'])
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    draw.text((
        (size[0] - subtitle_width) // 2,
        top_margin + 80
    ), subtitle, fill=hex_to_rgb(BRAND_COLORS['accent']), font=fonts['subtitle'])
    
    # 언어 변경 버튼 (우상단)
    globe_size = 30 if device_type == 'phone' else 40
    globe_center = (size[0] - 80, top_margin + 40)
    draw.ellipse([
        (globe_center[0] - globe_size, globe_center[1] - globe_size),
        (globe_center[0] + globe_size, globe_center[1] + globe_size)
    ], fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    draw.text((globe_center[0] - 15, globe_center[1] - 20), "🌐", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['small'])
    
    # 중앙 설명 카드
    card_margin = size[0] // 10
    card_top = top_margin + 180
    card_height = size[1] // 4
    
    draw.rounded_rectangle([
        (card_margin, card_top),
        (size[0] - card_margin, card_top + card_height)
    ], radius=25, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    
    # 별 아이콘들
    star_centers = [
        (size[0] // 2 - 40, card_top + 60),
        (size[0] // 2 + 15, card_top + 30),
        (size[0] // 2 + 55, card_top + 80)
    ]
    
    for star_center in star_centers:
        star_size = 20 if device_type == 'phone' else 25
        star_points = []
        for i in range(8):
            angle = i * 45
            radius = star_size if i % 2 == 0 else star_size // 2
            import math
            x = star_center[0] + radius * math.cos(math.radians(angle))
            y = star_center[1] + radius * math.sin(math.radians(angle))
            star_points.append((x, y))
        draw.polygon(star_points, fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 한국어 메인 메시지
    main_msg = "AI가 당신의 운세를 봐드립니다"
    main_bbox = draw.textbbox((0, 0), main_msg, font=fonts['korean'])
    main_width = main_bbox[2] - main_bbox[0]
    draw.text((
        (size[0] - main_width) // 2,
        card_top + 120
    ), main_msg, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['korean'])
    
    # 설명 텍스트
    desc_lines = [
        "손금이나 관상을 통해",
        "당신만의 특별한 운세를 확인해보세요"
    ]
    
    for i, line in enumerate(desc_lines):
        line_bbox = draw.textbbox((0, 0), line, font=fonts['desc'])
        line_width = line_bbox[2] - line_bbox[0]
        draw.text((
            (size[0] - line_width) // 2,
            card_top + 200 + i * 45
        ), line, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['desc'])
    
    # 버튼들
    button_top = card_top + card_height + 60
    button_height = size[1] // 8
    button_margin = size[0] // 15
    
    # 손금 보기 버튼
    draw.rounded_rectangle([
        (button_margin, button_top),
        (size[0] - button_margin, button_top + button_height)
    ], radius=20, fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 손 아이콘
    hand_center = (button_margin + 70, button_top + button_height // 2)
    draw.text((hand_center[0] - 20, hand_center[1] - 25), "🤲", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['small'])
    
    draw.text((hand_center[0] + 50, button_top + 25), "손금 보기", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['button'])
    draw.text((hand_center[0] + 50, button_top + 80), "왼손과 오른손 사진을 모두 촬영해주세요", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['button_desc'])
    
    # 화살표
    arrow_x = size[0] - 120
    draw.text((arrow_x, button_top + button_height // 2 - 20), "▶", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['small'])
    
    # 관상 보기 버튼
    button2_top = button_top + button_height + 30
    
    draw.rounded_rectangle([
        (button_margin, button2_top),
        (size[0] - button_margin, button2_top + button_height)
    ], radius=20, fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 얼굴 아이콘
    face_center = (button_margin + 70, button2_top + button_height // 2)
    draw.text((face_center[0] - 20, face_center[1] - 25), "😊", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['small'])
    
    draw.text((face_center[0] + 50, button2_top + 25), "관상 보기", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['button'])
    draw.text((face_center[0] + 50, button2_top + 80), "얼굴 사진을 촬영하거나 선택해주세요", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['button_desc'])
    
    # 화살표
    draw.text((arrow_x, button2_top + button_height // 2 - 20), "▶", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['small'])
    
    # 하단 텍스트
    bottom_text = "Choose Palm Reading or Face Reading"
    bottom_bbox = draw.textbbox((0, 0), bottom_text, font=fonts['small'])
    bottom_width = bottom_bbox[2] - bottom_bbox[0]
    draw.text((
        (size[0] - bottom_width) // 2,
        size[1] - 100
    ), bottom_text, fill=hex_to_rgb(BRAND_COLORS['accent']), font=fonts['small'])
    
    return img

def create_analysis_screen(size, device_type):
    """분석 결과 화면 생성"""
    img = Image.new('RGB', size, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    create_gradient_background(draw, size)
    
    fonts = get_fonts_for_size(size)
    
    # 상단 여백
    top_margin = size[1] // 15
    
    # 제목
    draw.text((60, top_margin), "Fortune Analysis Result", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['title'])
    draw.text((60, top_margin + 80), "AI 운세 분석 완료", fill=hex_to_rgb(BRAND_COLORS['accent']), font=fonts['subtitle'])
    
    # 결과 카드들
    sections = [
        {'title': '💝 Love Fortune', 'korean': '애정운', 'content': 'Strong connections await you'},
        {'title': '💰 Wealth Fortune', 'korean': '재물운', 'content': 'Financial growth ahead'},
        {'title': '🚀 Career Fortune', 'korean': '사업운', 'content': 'New opportunities coming'}
    ]
    
    card_start_y = top_margin + 180
    card_height = size[1] // 8
    card_margin = 50
    
    for i, section in enumerate(sections):
        card_y = card_start_y + i * (card_height + 20)
        
        draw.rounded_rectangle([
            (card_margin, card_y),
            (size[0] - card_margin, card_y + card_height)
        ], radius=15, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
        
        draw.text((card_margin + 30, card_y + 15), section['title'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['subtitle'])
        draw.text((card_margin + 30, card_y + 55), section['korean'], fill=hex_to_rgb(BRAND_COLORS['accent']), font=fonts['desc'])
        draw.text((card_margin + 30, card_y + 95), section['content'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['small'])
    
    return img

def create_feature_screen(size, device_type):
    """기능 소개 화면 생성"""
    img = Image.new('RGB', size, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    create_gradient_background(draw, size)
    
    fonts = get_fonts_for_size(size)
    
    # 상단 여백
    top_margin = size[1] // 15
    
    # 제목
    draw.text((60, top_margin), "AI-Powered Features", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['title'])
    draw.text((60, top_margin + 80), "첨단 AI 기술로 운세 분석", fill=hex_to_rgb(BRAND_COLORS['accent']), font=fonts['subtitle'])
    
    # 기능 목록
    features = [
        {'icon': '🤖', 'title': 'Advanced AI Analysis', 'korean': '고급 AI 분석'},
        {'icon': '🌍', 'title': 'Multilingual Support', 'korean': '다국어 지원'},
        {'icon': '📱', 'title': 'Easy Photo Upload', 'korean': '간편한 사진 업로드'},
        {'icon': '🔐', 'title': 'Privacy Protected', 'korean': '개인정보 보호'},
        {'icon': '📤', 'title': 'Share Results', 'korean': '결과 공유'}
    ]
    
    feature_start_y = top_margin + 200
    feature_height = size[1] // 12
    
    for i, feature in enumerate(features):
        feature_y = feature_start_y + i * (feature_height + 30)
        
        # 아이콘
        draw.text((80, feature_y), feature['icon'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['subtitle'])
        
        # 텍스트
        draw.text((150, feature_y), feature['title'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=fonts['desc'])
        draw.text((150, feature_y + 40), feature['korean'], fill=hex_to_rgb(BRAND_COLORS['accent']), font=fonts['small'])
    
    return img

def create_google_play_screenshots():
    """구글 플레이스토어용 스크린샷 생성"""
    
    print("🎨 Google Play Store용 스크린샷 생성 시작...")
    
    # 각 기기 유형별로 스크린샷 생성
    for device_name, size in SCREENSHOT_SIZES.items():
        print(f"\n📱 {device_name.upper()} ({size[0]}x{size[1]}) 스크린샷 생성...")
        
        device_type = 'phone' if 'phone' in device_name else 'tablet'
        
        # 1. 홈 화면
        print(f"🔄 생성 중... {device_name}_01_home.png")
        home_screen = create_android_home_screen(size, device_type)
        home_screen.save(f'play_store_{device_name}_01_home.png', 'PNG', quality=95)
        
        # 2. 분석 결과 화면
        print(f"🔄 생성 중... {device_name}_02_analysis.png")
        analysis_screen = create_analysis_screen(size, device_type)
        analysis_screen.save(f'play_store_{device_name}_02_analysis.png', 'PNG', quality=95)
        
        # 3. 기능 소개 화면
        print(f"🔄 생성 중... {device_name}_03_features.png")
        feature_screen = create_feature_screen(size, device_type)
        feature_screen.save(f'play_store_{device_name}_03_features.png', 'PNG', quality=95)
        
        print(f"✅ {device_name.upper()} 스크린샷 완료!")
    
    print("\n🎉 모든 Google Play Store 스크린샷 생성 완료!")
    print("\n📁 생성된 파일들:")
    
    for device_name in SCREENSHOT_SIZES.keys():
        print(f"\n📱 {device_name.upper()}:")
        print(f"   - play_store_{device_name}_01_home.png")
        print(f"   - play_store_{device_name}_02_analysis.png")
        print(f"   - play_store_{device_name}_03_features.png")
    
    print("\n📋 다음 단계:")
    print("1. Google Play Console에 접속")
    print("2. 앱 만들기 → 스크린샷 업로드")
    print("3. 각 기기 유형별로 스크린샷 업로드")
    print("4. 스마트폰: play_store_phone_*.png 파일들")
    print("5. 7인치 태블릿: play_store_tablet_7_*.png 파일들")
    print("6. 10인치 태블릿: play_store_tablet_10_*.png 파일들")

if __name__ == "__main__":
    create_google_play_screenshots()