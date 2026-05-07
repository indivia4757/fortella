#!/usr/bin/env python3
"""
추가 실제 앱 스타일의 iPad Pro 13인치용 스크린샷 생성
분석 결과 화면, 사진 업로드 화면 등
"""

from PIL import Image, ImageDraw, ImageFont
import os

# iPad Pro 13인치 스크린샷 크기
IPAD_SCREENSHOT_SIZE = (2064, 2752)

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

def create_photo_upload_screen(filename):
    """사진 업로드 화면 생성"""
    img = Image.new('RGB', IPAD_SCREENSHOT_SIZE, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    create_gradient_background(draw, IPAD_SCREENSHOT_SIZE)
    
    try:
        title_font = ImageFont.truetype("Arial", 80)
        subtitle_font = ImageFont.truetype("Arial", 60)
        button_font = ImageFont.truetype("Arial", 65)
        desc_font = ImageFont.truetype("Arial", 45)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        button_font = ImageFont.load_default()
        desc_font = ImageFont.load_default()
    
    # 상단 타이틀
    draw.text((100, 120), "Palm Reading", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=title_font)
    draw.text((100, 220), "Upload Hand Photos", fill=hex_to_rgb(BRAND_COLORS['accent']), font=subtitle_font)
    
    # 사진 업로드 영역들
    photo_areas = [
        {'x': 150, 'y': 400, 'label': 'Left Hand', 'korean': '왼손 사진'},
        {'x': 1050, 'y': 400, 'label': 'Right Hand', 'korean': '오른손 사진'}
    ]
    
    for area in photo_areas:
        # 사진 영역 박스
        box_size = 800
        draw.rounded_rectangle([
            (area['x'], area['y']),
            (area['x'] + box_size, area['y'] + box_size)
        ], radius=30, outline=hex_to_rgb(BRAND_COLORS['primary']), width=5, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
        
        # 플러스 아이콘
        plus_center = (area['x'] + box_size//2, area['y'] + box_size//2 - 50)
        draw.text((plus_center[0] - 40, plus_center[1] - 40), "+", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=title_font)
        
        # 라벨
        draw.text((area['x'] + 50, area['y'] + box_size + 30), area['label'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=button_font)
        draw.text((area['x'] + 50, area['y'] + box_size + 100), area['korean'], fill=hex_to_rgb(BRAND_COLORS['accent']), font=desc_font)
    
    # 카메라/갤러리 선택 버튼들
    button_y = 1550
    buttons = [
        {'text': '📷 Take Photo', 'korean': '사진 촬영', 'x': 200},
        {'text': '🖼️ Choose from Gallery', 'korean': '갤러리에서 선택', 'x': 1000}
    ]
    
    for btn in buttons:
        draw.rounded_rectangle([
            (btn['x'], button_y),
            (btn['x'] + 600, button_y + 150)
        ], radius=25, fill=hex_to_rgb(BRAND_COLORS['primary']))
        
        draw.text((btn['x'] + 50, button_y + 30), btn['text'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=desc_font)
        draw.text((btn['x'] + 50, button_y + 85), btn['korean'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=desc_font)
    
    # 하단 안내 텍스트
    draw.text((400, 2100), "Take clear photos of both palms for accurate analysis", fill=hex_to_rgb(BRAND_COLORS['accent']), font=desc_font)
    draw.text((500, 2160), "정확한 분석을 위해 선명한 손바닥 사진을 촬영해주세요", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=desc_font)
    
    img.save(filename, 'PNG', quality=95)
    print(f"✅ 사진 업로드 화면 생성: {filename}")

def create_analysis_result_screen(filename):
    """분석 결과 화면 생성"""
    img = Image.new('RGB', IPAD_SCREENSHOT_SIZE, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    create_gradient_background(draw, IPAD_SCREENSHOT_SIZE)
    
    try:
        title_font = ImageFont.truetype("Arial", 80)
        subtitle_font = ImageFont.truetype("Arial", 60)
        content_font = ImageFont.truetype("Arial", 50)
        small_font = ImageFont.truetype("Arial", 40)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        content_font = ImageFont.load_default()
        small_font = ImageFont.load_default()
    
    # 상단 타이틀
    draw.text((100, 120), "Fortune Analysis Result", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=title_font)
    draw.text((100, 220), "Palm Reading Complete", fill=hex_to_rgb(BRAND_COLORS['accent']), font=subtitle_font)
    
    # 결과 카드들
    sections = [
        {
            'title': '💝 Love Fortune',
            'korean': '애정운',
            'content': 'Strong emotional connections await you in the coming months.',
            'korean_content': '앞으로 몇 달 동안 강한 감정적 유대가 당신을 기다리고 있습니다.',
            'y': 350
        },
        {
            'title': '💰 Wealth Fortune', 
            'korean': '재물운',
            'content': 'Financial stability will improve through careful planning.',
            'korean_content': '신중한 계획을 통해 재정적 안정성이 향상될 것입니다.',
            'y': 550
        },
        {
            'title': '🚀 Career Fortune',
            'korean': '사업운', 
            'content': 'New opportunities will present themselves in your field.',
            'korean_content': '당신의 분야에서 새로운 기회들이 나타날 것입니다.',
            'y': 750
        }
    ]
    
    for section in sections:
        # 카드 배경
        card_height = 180
        draw.rounded_rectangle([
            (100, section['y']),
            (1950, section['y'] + card_height)
        ], radius=20, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
        
        # 섹션 제목
        draw.text((150, section['y'] + 20), section['title'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=subtitle_font)
        draw.text((150, section['y'] + 80), section['korean'], fill=hex_to_rgb(BRAND_COLORS['accent']), font=content_font)
        
        # 내용
        draw.text((150, section['y'] + 125), section['content'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 공유 버튼들
    share_y = 1050
    share_buttons = [
        {'text': '📋 Copy Result', 'korean': '결과 복사', 'x': 150, 'width': 400},
        {'text': '📤 Share Result', 'korean': '결과 공유', 'x': 600, 'width': 400},
        {'text': '🔄 Try Again', 'korean': '다시 시도', 'x': 1050, 'width': 400}
    ]
    
    for btn in share_buttons:
        draw.rounded_rectangle([
            (btn['x'], share_y),
            (btn['x'] + btn['width'], share_y + 120)
        ], radius=20, fill=hex_to_rgb(BRAND_COLORS['primary']))
        
        draw.text((btn['x'] + 30, share_y + 25), btn['text'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
        draw.text((btn['x'] + 30, share_y + 70), btn['korean'], fill=hex_to_rgb(BRAND_COLORS['text_white']), font=small_font)
    
    # 상세 분석 섹션
    detail_y = 1250
    draw.text((100, detail_y), "Detailed Analysis", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=subtitle_font)
    draw.text((100, detail_y + 70), "상세 분석 결과", fill=hex_to_rgb(BRAND_COLORS['accent']), font=content_font)
    
    # 분석 텍스트 박스
    text_box_y = detail_y + 130
    draw.rounded_rectangle([
        (100, text_box_y),
        (1950, text_box_y + 600)
    ], radius=20, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    
    # 샘플 분석 텍스트
    analysis_lines = [
        "🤲 Heart Line Analysis:",
        "Your heart line shows deep emotional capacity and loyalty.",
        "감정선 분석: 깊은 감정 능력과 충성심을 보여줍니다.",
        "",
        "🧠 Head Line Analysis:", 
        "Clear thinking and practical decision-making abilities.",
        "지능선 분석: 명확한 사고와 실용적 의사결정 능력을 나타냅니다.",
        "",
        "⚡ Life Line Analysis:",
        "Strong vitality and resilience throughout life journey.",
        "생명선 분석: 인생 여정에서 강한 활력과 회복력을 나타냅니다."
    ]
    
    for i, line in enumerate(analysis_lines):
        if line:
            color = hex_to_rgb(BRAND_COLORS['accent']) if line.startswith(('🤲', '🧠', '⚡')) else hex_to_rgb(BRAND_COLORS['text_white'])
            draw.text((150, text_box_y + 30 + i * 45), line, fill=color, font=small_font)
    
    img.save(filename, 'PNG', quality=95)
    print(f"✅ 분석 결과 화면 생성: {filename}")

def create_loading_screen(filename):
    """AI 분석 중 로딩 화면 생성"""
    img = Image.new('RGB', IPAD_SCREENSHOT_SIZE, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    create_gradient_background(draw, IPAD_SCREENSHOT_SIZE)
    
    try:
        title_font = ImageFont.truetype("Arial", 90)
        subtitle_font = ImageFont.truetype("Arial", 60)
        desc_font = ImageFont.truetype("Arial", 50)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        desc_font = ImageFont.load_default()
    
    # 중앙 로딩 영역
    center_x, center_y = IPAD_SCREENSHOT_SIZE[0] // 2, IPAD_SCREENSHOT_SIZE[1] // 2
    
    # AI 분석 중 텍스트
    title = "AI Analysis in Progress"
    title_bbox = draw.textbbox((0, 0), title, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    draw.text((center_x - title_width // 2, center_y - 300), title, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=title_font)
    
    korean_title = "AI 분석 진행 중"
    korean_bbox = draw.textbbox((0, 0), korean_title, font=subtitle_font)
    korean_width = korean_bbox[2] - korean_bbox[0]
    draw.text((center_x - korean_width // 2, center_y - 220), korean_title, fill=hex_to_rgb(BRAND_COLORS['accent']), font=subtitle_font)
    
    # 로딩 애니메이션을 위한 원들
    loading_circles = []
    for i in range(3):
        circle_x = center_x - 100 + i * 100
        circle_y = center_y - 50
        
        # 각 원마다 다른 투명도로 애니메이션 효과 표현
        alpha = 255 - (i * 80)
        color = (*hex_to_rgb(BRAND_COLORS['primary']), alpha)
        
        draw.ellipse([
            (circle_x - 30, circle_y - 30),
            (circle_x + 30, circle_y + 30)
        ], fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 진행 상황 텍스트들
    progress_texts = [
        "🔍 Analyzing palm lines...",
        "손금 패턴을 분석하고 있습니다...",
        "",
        "🤖 Processing with AI...",
        "AI가 데이터를 처리하고 있습니다...",
        "",
        "📊 Generating fortune report...",
        "운세 보고서를 생성하고 있습니다..."
    ]
    
    for i, text in enumerate(progress_texts):
        if text:
            color = hex_to_rgb(BRAND_COLORS['accent']) if text.startswith(('🔍', '🤖', '📊')) else hex_to_rgb(BRAND_COLORS['text_white'])
            text_bbox = draw.textbbox((0, 0), text, font=desc_font)
            text_width = text_bbox[2] - text_bbox[0]
            draw.text((center_x - text_width // 2, center_y + 100 + i * 60), text, fill=color, font=desc_font)
    
    # 진행률 바
    progress_bar_width = 800
    progress_bar_height = 20
    progress_x = center_x - progress_bar_width // 2
    progress_y = center_y + 500
    
    # 배경 바
    draw.rounded_rectangle([
        (progress_x, progress_y),
        (progress_x + progress_bar_width, progress_y + progress_bar_height)
    ], radius=10, fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    
    # 진행 바 (75% 완료 상태)
    progress_width = int(progress_bar_width * 0.75)
    draw.rounded_rectangle([
        (progress_x, progress_y),
        (progress_x + progress_width, progress_y + progress_bar_height)
    ], radius=10, fill=hex_to_rgb(BRAND_COLORS['success']))
    
    # 진행률 텍스트
    progress_text = "75% Complete"
    progress_bbox = draw.textbbox((0, 0), progress_text, font=desc_font)
    progress_text_width = progress_bbox[2] - progress_bbox[0]
    draw.text((center_x - progress_text_width // 2, progress_y + 50), progress_text, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=desc_font)
    
    img.save(filename, 'PNG', quality=95)
    print(f"✅ AI 분석 로딩 화면 생성: {filename}")

def create_additional_realistic_screenshots():
    """추가 실제 앱 스타일 스크린샷들 생성"""
    
    print("🎨 추가 실제 앱 스타일 iPad 스크린샷 생성 시작...")
    print(f"📱 해상도: {IPAD_SCREENSHOT_SIZE[0]} x {IPAD_SCREENSHOT_SIZE[1]}")
    
    # 사진 업로드 화면
    print("🔄 생성 중... (1/3) 사진 업로드 화면")
    create_photo_upload_screen('ipad_realistic_04_photo_upload.png')
    
    # AI 분석 로딩 화면
    print("🔄 생성 중... (2/3) AI 분석 로딩 화면")
    create_loading_screen('ipad_realistic_05_ai_loading.png')
    
    # 분석 결과 화면
    print("🔄 생성 중... (3/3) 분석 결과 화면")
    create_analysis_result_screen('ipad_realistic_06_analysis_result.png')
    
    print("\n🎉 추가 실제 앱 스타일 iPad 스크린샷 생성 완료!")
    print("📁 생성된 파일:")
    print("   - ipad_realistic_04_photo_upload.png")
    print("   - ipad_realistic_05_ai_loading.png") 
    print("   - ipad_realistic_06_analysis_result.png")
    
    print("\n📋 화면별 특징:")
    print("   📸 Photo Upload: 양손 사진 업로드 인터페이스")
    print("   ⏳ AI Loading: 실시간 분석 진행 상황 표시")
    print("   📊 Result: 상세한 운세 분석 결과 및 공유 기능")

if __name__ == "__main__":
    create_additional_realistic_screenshots()