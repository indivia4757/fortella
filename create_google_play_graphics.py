#!/usr/bin/env python3
"""
Google Play Store용 그래픽 자료 생성
- 앱 아이콘 (512x512)
- 특성 그래픽 (1024x500)
- 스크린샷 프레임
"""

from PIL import Image, ImageDraw, ImageFont
import os

# Google Play Store 그래픽 크기
GRAPHICS_SIZES = {
    'app_icon': (512, 512),         # 앱 아이콘 (필수)
    'feature_graphic': (1024, 500), # 특성 그래픽 (필수)
    'promo_graphic': (180, 120),    # 프로모션 그래픽 (선택)
    'tv_banner': (1280, 720),       # Android TV 배너 (TV 앱용)
}

# 브랜드 컬러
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

def create_gradient_background(draw, size, vertical=True):
    """그라데이션 배경 생성"""
    gradient_start = hex_to_rgb(BRAND_COLORS['gradient_start'])
    gradient_end = hex_to_rgb(BRAND_COLORS['gradient_end'])
    
    if vertical:
        # 세로 그라데이션
        for y in range(size[1]):
            progress = y / size[1]
            r = int(gradient_start[0] + (gradient_end[0] - gradient_start[0]) * progress)
            g = int(gradient_start[1] + (gradient_end[1] - gradient_start[1]) * progress)
            b = int(gradient_start[2] + (gradient_end[2] - gradient_start[2]) * progress)
            draw.rectangle([(0, y), (size[0], y+1)], fill=(r, g, b))
    else:
        # 가로 그라데이션
        for x in range(size[0]):
            progress = x / size[0]
            r = int(gradient_start[0] + (gradient_end[0] - gradient_start[0]) * progress)
            g = int(gradient_start[1] + (gradient_end[1] - gradient_start[1]) * progress)
            b = int(gradient_start[2] + (gradient_end[2] - gradient_start[2]) * progress)
            draw.rectangle([(x, 0), (x+1, size[1])], fill=(r, g, b))

def create_app_icon_512():
    """Google Play Store용 512x512 앱 아이콘 생성"""
    size = GRAPHICS_SIZES['app_icon']
    img = Image.new('RGB', size, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    
    # 그라데이션 배경
    create_gradient_background(draw, size)
    
    # 중앙 원형 배경
    center = (size[0] // 2, size[1] // 2)
    circle_radius = 180
    
    draw.ellipse([
        (center[0] - circle_radius, center[1] - circle_radius),
        (center[0] + circle_radius, center[1] + circle_radius)
    ], fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 내부 원
    inner_radius = 140
    draw.ellipse([
        (center[0] - inner_radius, center[1] - inner_radius),
        (center[0] + inner_radius, center[1] + inner_radius)
    ], fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    
    # F 로고
    try:
        logo_font = ImageFont.truetype("Arial", 200)
    except:
        logo_font = ImageFont.load_default()
    
    logo_text = "F"
    logo_bbox = draw.textbbox((0, 0), logo_text, font=logo_font)
    logo_width = logo_bbox[2] - logo_bbox[0]
    logo_height = logo_bbox[3] - logo_bbox[1]
    
    draw.text((
        center[0] - logo_width // 2,
        center[1] - logo_height // 2
    ), logo_text, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=logo_font)
    
    # 장식 별들
    star_positions = [
        (center[0] - 80, center[1] - 120, 15),
        (center[0] + 100, center[1] - 80, 12),
        (center[0] - 120, center[1] + 90, 10),
        (center[0] + 80, center[1] + 110, 13)
    ]
    
    for star_x, star_y, star_size in star_positions:
        star_points = []
        for i in range(8):
            angle = i * 45
            radius = star_size if i % 2 == 0 else star_size // 2
            import math
            x = star_x + radius * math.cos(math.radians(angle))
            y = star_y + radius * math.sin(math.radians(angle))
            star_points.append((x, y))
        draw.polygon(star_points, fill=hex_to_rgb(BRAND_COLORS['accent']))
    
    img.save('play_store_app_icon_512.png', 'PNG', quality=95)
    print("✅ Google Play Store 앱 아이콘 (512x512) 생성 완료")

def create_feature_graphic():
    """특성 그래픽 (1024x500) 생성"""
    size = GRAPHICS_SIZES['feature_graphic']
    img = Image.new('RGB', size, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    
    # 그라데이션 배경 (가로)
    create_gradient_background(draw, size, vertical=False)
    
    try:
        title_font = ImageFont.truetype("Arial", 80)
        subtitle_font = ImageFont.truetype("Arial", 50)
        desc_font = ImageFont.truetype("Arial", 35)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        desc_font = ImageFont.load_default()
    
    # 왼쪽 텍스트 영역
    text_x = 80
    
    # 메인 타이틀
    draw.text((text_x, 60), "Fortella", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=title_font)
    draw.text((text_x, 150), "AI Fortune Analysis", fill=hex_to_rgb(BRAND_COLORS['accent']), font=subtitle_font)
    
    # 설명 텍스트
    descriptions = [
        "🤲 Advanced Palm Reading",
        "😊 Intelligent Face Analysis", 
        "🤖 Powered by ChatGPT AI",
        "🌍 Korean & English Support"
    ]
    
    for i, desc in enumerate(descriptions):
        draw.text((text_x, 220 + i * 45), desc, fill=hex_to_rgb(BRAND_COLORS['text_white']), font=desc_font)
    
    # 오른쪽 로고 영역
    logo_center = (size[0] - 200, size[1] // 2)
    logo_radius = 120
    
    # 로고 배경 원
    draw.ellipse([
        (logo_center[0] - logo_radius, logo_center[1] - logo_radius),
        (logo_center[0] + logo_radius, logo_center[1] + logo_radius)
    ], fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    # 내부 원
    inner_radius = 90
    draw.ellipse([
        (logo_center[0] - inner_radius, logo_center[1] - inner_radius),
        (logo_center[0] + inner_radius, logo_center[1] + inner_radius)
    ], fill=hex_to_rgb(BRAND_COLORS['card_bg']))
    
    # F 로고
    try:
        logo_font = ImageFont.truetype("Arial", 120)
    except:
        logo_font = ImageFont.load_default()
    
    logo_bbox = draw.textbbox((0, 0), "F", font=logo_font)
    logo_width = logo_bbox[2] - logo_bbox[0]
    logo_height = logo_bbox[3] - logo_bbox[1]
    
    draw.text((
        logo_center[0] - logo_width // 2,
        logo_center[1] - logo_height // 2
    ), "F", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=logo_font)
    
    # 장식 요소들
    # 상단 별들
    star_positions = [
        (300, 80, 12),
        (400, 50, 10),
        (500, 90, 15)
    ]
    
    for star_x, star_y, star_size in star_positions:
        star_points = []
        for i in range(8):
            angle = i * 45
            radius = star_size if i % 2 == 0 else star_size // 2
            import math
            x = star_x + radius * math.cos(math.radians(angle))
            y = star_y + radius * math.sin(math.radians(angle))
            star_points.append((x, y))
        draw.polygon(star_points, fill=hex_to_rgb(BRAND_COLORS['accent']))
    
    img.save('play_store_feature_graphic_1024x500.png', 'PNG', quality=95)
    print("✅ Google Play Store 특성 그래픽 (1024x500) 생성 완료")

def create_promo_graphic():
    """프로모션 그래픽 (180x120) 생성"""
    size = GRAPHICS_SIZES['promo_graphic']
    img = Image.new('RGB', size, hex_to_rgb(BRAND_COLORS['background']))
    draw = ImageDraw.Draw(img)
    
    # 그라데이션 배경
    create_gradient_background(draw, size)
    
    # 중앙 로고
    center = (size[0] // 2, size[1] // 2)
    logo_radius = 35
    
    draw.ellipse([
        (center[0] - logo_radius, center[1] - logo_radius),
        (center[0] + logo_radius, center[1] + logo_radius)
    ], fill=hex_to_rgb(BRAND_COLORS['primary']))
    
    try:
        logo_font = ImageFont.truetype("Arial", 40)
    except:
        logo_font = ImageFont.load_default()
    
    logo_bbox = draw.textbbox((0, 0), "F", font=logo_font)
    logo_width = logo_bbox[2] - logo_bbox[0]
    logo_height = logo_bbox[3] - logo_bbox[1]
    
    draw.text((
        center[0] - logo_width // 2,
        center[1] - logo_height // 2
    ), "F", fill=hex_to_rgb(BRAND_COLORS['text_white']), font=logo_font)
    
    # 작은 별들
    star_positions = [
        (30, 25, 5),
        (150, 30, 4),
        (25, 95, 6),
        (155, 90, 5)
    ]
    
    for star_x, star_y, star_size in star_positions:
        star_points = []
        for i in range(8):
            angle = i * 45
            radius = star_size if i % 2 == 0 else star_size // 2
            import math
            x = star_x + radius * math.cos(math.radians(angle))
            y = star_y + radius * math.sin(math.radians(angle))
            star_points.append((x, y))
        draw.polygon(star_points, fill=hex_to_rgb(BRAND_COLORS['accent']))
    
    img.save('play_store_promo_graphic_180x120.png', 'PNG', quality=95)
    print("✅ Google Play Store 프로모션 그래픽 (180x120) 생성 완료")

def resize_existing_icon():
    """기존 앱 아이콘을 512x512로 리사이즈"""
    try:
        # 기존 앱 아이콘 읽기
        existing_icon_path = 'assets/icon/app_icon.png'
        if os.path.exists(existing_icon_path):
            existing_icon = Image.open(existing_icon_path)
            # 512x512로 리사이즈
            resized_icon = existing_icon.resize((512, 512), Image.Resampling.LANCZOS)
            resized_icon.save('play_store_app_icon_512_original.png', 'PNG', quality=95)
            print("✅ 기존 앱 아이콘을 512x512로 리사이즈 완료")
            return True
    except Exception as e:
        print(f"⚠️ 기존 앱 아이콘 리사이즈 실패: {e}")
        return False
    
    return False

def create_google_play_graphics():
    """모든 Google Play Store 그래픽 자료 생성"""
    
    print("🎨 Google Play Store 그래픽 자료 생성 시작...")
    
    # 1. 앱 아이콘 (512x512) - 새로 제작
    print("\n📱 앱 아이콘 생성...")
    create_app_icon_512()
    
    # 2. 기존 앱 아이콘 리사이즈 (백업용)
    print("\n📱 기존 앱 아이콘 리사이즈...")
    resize_existing_icon()
    
    # 3. 특성 그래픽 (1024x500) - 필수
    print("\n🖼️ 특성 그래픽 생성...")
    create_feature_graphic()
    
    # 4. 프로모션 그래픽 (180x120) - 선택사항
    print("\n🎯 프로모션 그래픽 생성...")
    create_promo_graphic()
    
    print("\n🎉 모든 Google Play Store 그래픽 자료 생성 완료!")
    
    print("\n📁 생성된 파일들:")
    print("   📱 앱 아이콘:")
    print("      - play_store_app_icon_512.png (새로 제작)")
    if os.path.exists('play_store_app_icon_512_original.png'):
        print("      - play_store_app_icon_512_original.png (기존 아이콘 리사이즈)")
    
    print("   🖼️ 특성 그래픽:")
    print("      - play_store_feature_graphic_1024x500.png")
    
    print("   🎯 프로모션 그래픽:")
    print("      - play_store_promo_graphic_180x120.png")
    
    print("\n📋 Google Play Console 업로드 순서:")
    print("1. 스토어 등록정보 → 그래픽")
    print("2. 앱 아이콘: play_store_app_icon_512.png 업로드")
    print("3. 특성 그래픽: play_store_feature_graphic_1024x500.png 업로드")
    print("4. 프로모션 그래픽: play_store_promo_graphic_180x120.png 업로드 (선택)")

if __name__ == "__main__":
    create_google_play_graphics()