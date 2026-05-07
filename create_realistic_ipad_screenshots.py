#!/usr/bin/env python3
"""
실제 앱 화면 스타일의 iPad Pro 13인치용 스크린샷 생성
기존 iPhone 스크린샷 디자인을 기반으로 함
"""

from PIL import Image, ImageDraw, ImageFont
import os

# iPad Pro 13인치 스크린샷 크기
IPAD_SCREENSHOT_SIZE = (2064, 2752)

# 실제 앱에서 사용하는 브랜드 컬러 (기존 스크린샷 분석 기반)
BRAND_COLORS = {
    'primary': '#E94560',     # 메인 빨간색
    'secondary': '#0F3460',   # 진한 파란색  
    'background': '#1A1A2E',  # 배경 어두운 파란색
    'card_bg': '#3C4F76',     # 카드 배경색
    'text_white': '#FFFFFF',  # 흰색 텍스트
    'accent': '#F9844A',      # 주황색 액센트
    'success': '#2ECC71',     # 성공 색상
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

def create_app_ui_mockup(filename, screen_type, title_ko, title_en, subtitle_ko, subtitle_en, 
                        main_description_ko, main_description_en, 
                        button1_text_ko, button1_text_en, button1_desc_ko, button1_desc_en,
                        button2_text_ko, button2_text_en, button2_desc_ko, button2_desc_en,
                        bottom_text_ko, bottom_text_en):
    """
    실제 앱 UI 스타일의 iPad 스크린샷 생성
    """
    # 새 이미지 생성
    img = Image.new('RGB', IPAD_SCREENSHOT_SIZE, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    
    # 그라데이션 배경
    create_gradient_background(draw, IPAD_SCREENSHOT_SIZE)
    
    # 폰트 설정
    try:
        # iPad에 맞는 큰 폰트 크기
        title_font = ImageFont.truetype("Arial", 80)
        subtitle_font = ImageFont.truetype("Arial", 60)
        korean_font = ImageFont.truetype("Arial", 90)
        desc_font = ImageFont.truetype("Arial", 50)
        button_font = ImageFont.truetype("Arial", 70)
        button_desc_font = ImageFont.truetype("Arial", 45)
        small_font = ImageFont.truetype("Arial", 40)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        korean_font = ImageFont.load_default()
        desc_font = ImageFont.load_default()
        button_font = ImageFont.load_default()
        button_desc_font = ImageFont.load_default()
        small_font = ImageFont.load_default()
    
    # 상단 앱 타이틀과 서브타이틀
    # Fortella 타이틀
    title_bbox = draw.textbbox((0, 0), "Fortella", font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - title_width) // 2,
        150
    ), "Fortella", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=title_font)
    
    # 영어 서브타이틀
    subtitle_bbox = draw.textbbox((0, 0), subtitle_en, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - subtitle_width) // 2,
        250
    ), subtitle_en, fill=hex_to_rgb(BRAND_COLORS['accent']), font=subtitle_font)
    
    # 언어 변경 아이콘 (우상단)
    globe_center = (IPAD_SCREENSHOT_SIZE[0] - 100, 180)
    draw.ellipse([
        (globe_center[0] - 35, globe_center[1] - 35),
        (globe_center[0] + 35, globe_center[1] + 35)
    ], fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    draw.text((globe_center[0] - 20, globe_center[1] - 25), "🌐", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 중앙 설명 카드
    card_margin = 150
    card_top = 400
    card_height = 350
    card_rect = [
        (card_margin, card_top),
        (IPAD_SCREENSHOT_SIZE[0] - card_margin, card_top + card_height)
    ]
    
    # 카드 배경 (둥근 모서리 효과)
    draw.rounded_rectangle(card_rect, radius=30, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    
    # 별 아이콘들
    star_centers = [
        (IPAD_SCREENSHOT_SIZE[0] // 2 - 60, card_top + 100),
        (IPAD_SCREENSHOT_SIZE[0] // 2 + 20, card_top + 60),
        (IPAD_SCREENSHOT_SIZE[0] // 2 + 80, card_top + 120)
    ]
    
    for star_center in star_centers:
        # 4점 별 그리기
        star_size = 25
        star_points = []
        for i in range(8):
            angle = i * 45
            if i % 2 == 0:
                radius = star_size
            else:
                radius = star_size // 2
            import math
            x = star_center[0] + radius * math.cos(math.radians(angle))
            y = star_center[1] + radius * math.sin(math.radians(angle))
            star_points.append((x, y))
        draw.polygon(star_points, fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 한국어 메인 메시지
    main_msg_bbox = draw.textbbox((0, 0), main_description_ko, font=korean_font)
    main_msg_width = main_msg_bbox[2] - main_msg_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - main_msg_width) // 2,
        card_top + 160
    ), main_description_ko, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=korean_font)
    
    # 한국어 설명 텍스트 (2줄)
    desc_lines = [
        "손금이나 관상을 통해",
        "당신만의 특별한 운세를 확인해보세요"
    ]
    
    for i, line in enumerate(desc_lines):
        line_bbox = draw.textbbox((0, 0), line, font=desc_font)
        line_width = line_bbox[2] - line_bbox[0]
        draw.text((
            (IPAD_SCREENSHOT_SIZE[0] - line_width) // 2,
            card_top + 270 + i * 60
        ), line, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=desc_font)
    
    # 첫 번째 버튼 (손금 보기)
    button1_top = 900
    button_height = 180
    button_margin = 120
    
    button1_rect = [
        (button_margin, button1_top),
        (IPAD_SCREENSHOT_SIZE[0] - button_margin, button1_top + button_height)
    ]
    
    draw.rounded_rectangle(button1_rect, radius=25, fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 손 아이콘
    hand_center = (button_margin + 100, button1_top + button_height // 2)
    draw.rounded_rectangle([
        (hand_center[0] - 40, hand_center[1] - 40),
        (hand_center[0] + 40, hand_center[1] + 40)
    ], radius=15, fill=(255, 255, 255, 100))
    draw.text((hand_center[0] - 25, hand_center[1] - 30), "🤲", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 버튼 텍스트
    draw.text((
        hand_center[0] + 80,
        button1_top + 35
    ), button1_text_ko, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=button_font)
    
    draw.text((
        hand_center[0] + 80,
        button1_top + 120
    ), button1_desc_ko, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=button_desc_font)
    
    # 화살표
    arrow_center = (IPAD_SCREENSHOT_SIZE[0] - 200, button1_top + button_height // 2)
    draw.text((arrow_center[0], arrow_center[1] - 25), "▶", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 두 번째 버튼 (관상 보기)
    button2_top = button1_top + button_height + 40
    
    button2_rect = [
        (button_margin, button2_top),
        (IPAD_SCREENSHOT_SIZE[0] - button_margin, button2_top + button_height)
    ]
    
    draw.rounded_rectangle(button2_rect, radius=25, fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 얼굴 아이콘
    face_center = (button_margin + 100, button2_top + button_height // 2)
    draw.rounded_rectangle([
        (face_center[0] - 40, face_center[1] - 40),
        (face_center[0] + 40, face_center[1] + 40)
    ], radius=15, fill=(255, 255, 255, 100))
    draw.text((face_center[0] - 25, face_center[1] - 30), "😊", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 버튼 텍스트
    draw.text((
        face_center[0] + 80,
        button2_top + 35
    ), button2_text_ko, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=button_font)
    
    draw.text((
        face_center[0] + 80,
        button2_top + 120
    ), button2_desc_ko, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=button_desc_font)
    
    # 화살표
    arrow_center2 = (IPAD_SCREENSHOT_SIZE[0] - 200, button2_top + button_height // 2)
    draw.text((arrow_center2[0], arrow_center2[1] - 25), "▶", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 하단 설명 텍스트
    bottom_bbox = draw.textbbox((0, 0), bottom_text_en, font=small_font)
    bottom_width = bottom_bbox[2] - bottom_bbox[0]
    draw.text((
        (IPAD_SCREENSHOT_SIZE[0] - bottom_width) // 2,
        IPAD_SCREENSHOT_SIZE[1] - 150
    ), bottom_text_en, fill=hex_to_rgb(BRAND_COLORS['accent']), font=small_font)
    
    # 하단 바 (iPhone의 홈 인디케이터 스타일)
    bar_width = 200
    bar_height = 8
    bar_x = (IPAD_SCREENSHOT_SIZE[0] - bar_width) // 2
    bar_y = IPAD_SCREENSHOT_SIZE[1] - 50
    draw.rounded_rectangle([
        (bar_x, bar_y),
        (bar_x + bar_width, bar_y + bar_height)
    ], radius=4, fill=(255, 255, 255, 80))
    
    # 저장
    img.save(filename, 'PNG', quality=95)
    print(f"✅ 실제 앱 스타일 iPad 스크린샷 생성: {filename}")

def create_realistic_ipad_screenshots():
    """
    기존 iPhone 스크린샷 기반의 실제 앱 스타일 iPad 스크린샷 생성
    """
    screenshots = [
        {
            'filename': 'ipad_realistic_01_home.png',
            'screen_type': 'home',
            'title_ko': 'Fortella',
            'title_en': 'Fortella',
            'subtitle_ko': 'AI Fortune Analysis',
            'subtitle_en': 'AI Fortune Analysis',
            'main_description_ko': 'AI가 당신의 운세를 봐드립니다',
            'main_description_en': 'AI analyzes your fortune',
            'button1_text_ko': '손금 보기',
            'button1_text_en': 'Palm Reading',
            'button1_desc_ko': '왼손과 오른손 사진을 모두 촬영해주세요',
            'button1_desc_en': 'Upload Both Hands Photos',
            'button2_text_ko': '관상 보기',
            'button2_text_en': 'Face Reading',
            'button2_desc_ko': '얼굴 사진을 촬영하거나 선택해주세요',
            'button2_desc_en': 'Comprehensive Fortune Analysis',
            'bottom_text_ko': '손금 보기나 관상 보기를 선택하세요',
            'bottom_text_en': 'Choose Palm Reading or Face Reading'
        },
        {
            'filename': 'ipad_realistic_02_palm.png',
            'screen_type': 'palm',
            'title_ko': 'Palm Reading',
            'title_en': 'Palm Reading',
            'subtitle_ko': 'Fortella',
            'subtitle_en': 'AI-Powered Analysis',
            'main_description_ko': 'AI가 당신의 운세를 봐드립니다',
            'main_description_en': 'AI analyzes your palm lines',
            'button1_text_ko': '손금 보기',
            'button1_text_en': 'Palm Reading',
            'button1_desc_ko': '왼손과 오른손 사진을 모두 촬영해주세요',
            'button1_desc_en': 'Upload Both Hands Photos',
            'button2_text_ko': '관상 보기',
            'button2_text_en': 'Face Reading',
            'button2_desc_ko': '얼굴 사진을 촬영하거나 선택해주세요',
            'button2_desc_en': 'Comprehensive Fortune Analysis',
            'bottom_text_ko': '양손 사진으로 상세한 인생 예측',
            'bottom_text_en': 'Upload Both Hands Photos - Detailed Life Prediction'
        },
        {
            'filename': 'ipad_realistic_03_face.png',
            'screen_type': 'face',
            'title_ko': 'Face Reading',
            'title_en': 'Face Reading',
            'subtitle_ko': 'Fortella',
            'subtitle_en': 'Physiognomy Analysis',
            'main_description_ko': 'AI가 당신의 운세를 봐드립니다',
            'main_description_en': 'AI analyzes your facial features',
            'button1_text_ko': '손금 보기',
            'button1_text_en': 'Palm Reading',
            'button1_desc_ko': '왼손과 오른손 사진을 모두 촬영해주세요',
            'button1_desc_en': 'Upload Both Hands Photos',
            'button2_text_ko': '관상 보기',
            'button2_text_en': 'Face Reading',
            'button2_desc_ko': '얼굴 사진을 촬영하거나 선택해주세요',
            'button2_desc_en': 'Comprehensive Fortune Analysis',
            'bottom_text_ko': '종합적인 운세 분석과 개인화된 조언',
            'bottom_text_en': 'Comprehensive Fortune Analysis - Personalized Insights & Advice'
        }
    ]
    
    print("🎨 실제 앱 스타일 iPad Pro 13인치용 스크린샷 생성 시작...")
    print(f"📱 해상도: {IPAD_SCREENSHOT_SIZE[0]} x {IPAD_SCREENSHOT_SIZE[1]}")
    print("🔄 기존 iPhone 스크린샷 디자인 기반으로 제작")
    
    for i, screenshot in enumerate(screenshots, 1):
        print(f"🔄 생성 중... ({i}/3) {screenshot['filename']}")
        create_app_ui_mockup(
            screenshot['filename'],
            screenshot['screen_type'],
            screenshot['title_ko'],
            screenshot['title_en'],
            screenshot['subtitle_ko'],
            screenshot['subtitle_en'],
            screenshot['main_description_ko'],
            screenshot['main_description_en'],
            screenshot['button1_text_ko'],
            screenshot['button1_text_en'],
            screenshot['button1_desc_ko'],
            screenshot['button1_desc_en'],
            screenshot['button2_text_ko'],
            screenshot['button2_text_en'],
            screenshot['button2_desc_ko'],
            screenshot['button2_desc_en'],
            screenshot['bottom_text_ko'],
            screenshot['bottom_text_en']
        )
    
    print("\n🎉 실제 앱 스타일 iPad 스크린샷 생성 완료!")
    print("📁 생성된 파일:")
    for screenshot in screenshots:
        print(f"   - {screenshot['filename']}")
    
    print("\n📋 특징:")
    print("   ✅ 기존 iPhone 스크린샷의 디자인 요소 유지")
    print("   ✅ iPad Pro 13인치 해상도에 최적화")
    print("   ✅ 실제 앱 UI와 동일한 색상 및 레이아웃")
    print("   ✅ 한국어/영어 텍스트 모두 포함")
    print("   ✅ 브랜드 컬러 및 그라데이션 적용")

if __name__ == "__main__":
    create_realistic_ipad_screenshots()