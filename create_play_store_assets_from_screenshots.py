#!/usr/bin/env python3
"""
Generate Google Play Console marketing assets from real Fortella screenshots.

Outputs:
- play_store_assets/ko-KR/phone_01_*.png ... phone_06_*.png
- play_store_assets/play_feature_graphic_1024x500.png
"""

from pathlib import Path
from typing import List, Tuple

from PIL import Image, ImageDraw, ImageFilter, ImageFont


ROOT = Path(__file__).resolve().parent
SCREENSHOT_DIR = ROOT / "screenshot"
OUTPUT_DIR = ROOT / "play_store_assets"
PHONE_DIR = OUTPUT_DIR / "ko-KR"

PHONE_SIZE = (1080, 1920)
FEATURE_SIZE = (1024, 500)

COLORS = {
    "bg_top": "#0B1026",
    "bg_bottom": "#131D3E",
    "gold": "#E7C47A",
    "gold_soft": "#F3D9A1",
    "text": "#F5F1EA",
    "muted": "#B9B2C8",
    "line": "#2C355E",
    "card": "#0F1734",
    "card_border": "#40345A",
}

SHOTS = [
    {
        "input": "1_home.jpg",
        "output": "phone_01_home.png",
        "eyebrow": "FORTELLA",
        "title": "당신을 위한\nAI 운세 루틴",
        "subtitle": "홈에서 손금, 타로, 궁합을 바로 시작하세요.",
    },
    {
        "input": "2_palm_read_photo.jpg",
        "output": "phone_02_palm_capture.png",
        "eyebrow": "PALM READING",
        "title": "양손을 함께 읽는\n손금 분석",
        "subtitle": "왼손과 오른손을 따로 담아 더 정확하게 분석합니다.",
    },
    {
        "input": "4_palm_read_result2.jpg",
        "output": "phone_03_palm_details.png",
        "eyebrow": "PALM REPORT",
        "title": "손의 선과 형태를 읽는\n세부 분석 리포트",
        "subtitle": "생명선, 두뇌선, 감정선까지 항목별로 차분하게 확인하세요.",
    },
    {
        "input": "7_tarot_result2.jpg",
        "output": "phone_04_tarot_flow.png",
        "eyebrow": "TAROT",
        "title": "과거, 현재, 미래를 읽는\n타로 흐름 해석",
        "subtitle": "카드별 의미와 점수로 지금의 관계 흐름을 풀어줍니다.",
    },
    {
        "input": "10_saju_result2.jpg",
        "output": "phone_05_saju_details.png",
        "eyebrow": "SAJU",
        "title": "오행과 성향으로 읽는\n사주 인사이트",
        "subtitle": "에너지 밸런스와 관계, 성장 포인트를 구조적으로 분석합니다.",
    },
    {
        "input": "11_saju_result3.jpg",
        "output": "phone_06_action_guide.png",
        "eyebrow": "ACTION GUIDE",
        "title": "결과에서 끝나지 않는\n실천 가이드",
        "subtitle": "핵심 조언을 저장하고 공유하며 나만의 리포트를 활용해보세요.",
    },
]


def hex_rgb(value: str) -> Tuple[int, int, int]:
    value = value.lstrip("#")
    return tuple(int(value[i : i + 2], 16) for i in (0, 2, 4))


def lerp(a: int, b: int, t: float) -> int:
    return int(a + (b - a) * t)


def load_font(size: int, bold: bool = False) -> ImageFont.FreeTypeFont:
    candidates = [
        "/System/Library/Fonts/Supplemental/AppleSDGothicNeo.ttc",
        "/System/Library/Fonts/Supplemental/Arial Unicode.ttf",
        "/Library/Fonts/Arial Unicode.ttf",
        "/System/Library/Fonts/Supplemental/Arial.ttf",
        "/Library/Fonts/Arial.ttf",
    ]
    for path in candidates:
        try:
            return ImageFont.truetype(path, size=size, index=1 if bold else 0)
        except Exception:
            continue
    return ImageFont.load_default()


def create_gradient(size: Tuple[int, int]) -> Image.Image:
    width, height = size
    top = hex_rgb(COLORS["bg_top"])
    bottom = hex_rgb(COLORS["bg_bottom"])
    img = Image.new("RGB", size, top)
    draw = ImageDraw.Draw(img)
    for y in range(height):
        t = y / max(height - 1, 1)
        color = (
            lerp(top[0], bottom[0], t),
            lerp(top[1], bottom[1], t),
            lerp(top[2], bottom[2], t),
        )
        draw.line([(0, y), (width, y)], fill=color)
    return img


def add_stars(draw: ImageDraw.ImageDraw, size: Tuple[int, int]) -> None:
    width, height = size
    stars = [
        (70, 90, 2),
        (120, 180, 1),
        (980, 120, 2),
        (930, 300, 1),
        (150, 520, 1),
        (985, 690, 2),
        (94, 1450, 2),
        (890, 1540, 1),
        (810, 1720, 1),
    ]
    gold = hex_rgb(COLORS["gold"])
    white = hex_rgb(COLORS["text"])
    for x, y, r in stars:
        draw.ellipse((x - r, y - r, x + r, y + r), fill=gold if r == 2 else white)
    for x, y, r in [(240, 130, 4), (860, 210, 4), (980, 980, 3)]:
        draw.line((x - r, y, x + r, y), fill=gold, width=1)
        draw.line((x, y - r, x, y + r), fill=gold, width=1)


def fit_screenshot(path: Path, target_height: int) -> Image.Image:
    src = Image.open(path).convert("RGB")
    # Remove the Android status bar area for cleaner store visuals.
    status_bar_crop = 58
    if src.height > status_bar_crop + 200:
        src = src.crop((0, status_bar_crop, src.width, src.height))
    aspect = src.width / src.height
    target_width = int(target_height * aspect)
    return src.resize((target_width, target_height), Image.Resampling.LANCZOS)


def rounded_mask(size: Tuple[int, int], radius: int) -> Image.Image:
    mask = Image.new("L", size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, size[0], size[1]), radius=radius, fill=255)
    return mask


def draw_multiline(
    draw: ImageDraw.ImageDraw,
    text: str,
    xy: Tuple[int, int],
    font: ImageFont.FreeTypeFont,
    fill: Tuple[int, int, int],
    spacing: int,
) -> None:
    draw.multiline_text(xy, text, font=font, fill=fill, spacing=spacing)


def make_phone_shot(spec: dict) -> Path:
    PHONE_DIR.mkdir(parents=True, exist_ok=True)
    canvas = create_gradient(PHONE_SIZE)
    draw = ImageDraw.Draw(canvas)
    add_stars(draw, PHONE_SIZE)

    eyebrow_font = load_font(28)
    title_font = load_font(72, bold=True)
    subtitle_font = load_font(34)

    eyebrow = f"· {spec['eyebrow']} ·"
    draw.text((72, 72), eyebrow, font=eyebrow_font, fill=hex_rgb(COLORS["gold"]))
    draw_multiline(
        draw,
        spec["title"],
        (72, 126),
        font=title_font,
        fill=hex_rgb(COLORS["text"]),
        spacing=4,
    )
    draw.text((72, 318), spec["subtitle"], font=subtitle_font, fill=hex_rgb(COLORS["muted"]))

    phone_card = (145, 418, 935, 1790)
    shadow = Image.new("RGBA", PHONE_SIZE, (0, 0, 0, 0))
    shadow_draw = ImageDraw.Draw(shadow)
    shadow_draw.rounded_rectangle(
        (phone_card[0] + 8, phone_card[1] + 14, phone_card[2] + 8, phone_card[3] + 14),
        radius=48,
        fill=(0, 0, 0, 110),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(14))
    canvas = Image.alpha_composite(canvas.convert("RGBA"), shadow)

    frame = Image.new("RGBA", PHONE_SIZE, (0, 0, 0, 0))
    frame_draw = ImageDraw.Draw(frame)
    frame_draw.rounded_rectangle(phone_card, radius=48, fill=hex_rgb(COLORS["card"]))
    frame_draw.rounded_rectangle(phone_card, radius=48, outline=hex_rgb(COLORS["card_border"]), width=3)

    shot_height = phone_card[3] - phone_card[1] - 28
    shot = fit_screenshot(SCREENSHOT_DIR / spec["input"], shot_height)
    shot_mask = rounded_mask(shot.size, 36)
    frame.paste(shot, (phone_card[0] + 14, phone_card[1] + 14), shot_mask)

    notch_w = 230
    notch_h = 28
    notch_x = (phone_card[0] + phone_card[2] - notch_w) // 2
    notch_y = phone_card[1] + 18
    frame_draw.rounded_rectangle(
        (notch_x, notch_y, notch_x + notch_w, notch_y + notch_h),
        radius=14,
        fill=hex_rgb(COLORS["bg_top"]),
    )

    canvas = Image.alpha_composite(canvas, frame)
    out_path = PHONE_DIR / spec["output"]
    canvas.convert("RGB").save(out_path, "PNG", optimize=True)
    return out_path


def make_feature_graphic() -> Path:
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    canvas = create_gradient(FEATURE_SIZE).convert("RGBA")

    # Large soft glow
    glow = Image.new("RGBA", FEATURE_SIZE, (0, 0, 0, 0))
    glow_draw = ImageDraw.Draw(glow)
    glow_draw.ellipse((520, -80, 1060, 460), fill=(231, 196, 122, 40))
    glow = glow.filter(ImageFilter.GaussianBlur(60))
    canvas = Image.alpha_composite(canvas, glow)
    draw = ImageDraw.Draw(canvas)

    add_stars(draw, FEATURE_SIZE)

    eyebrow_font = load_font(20)
    title_font = load_font(58, bold=True)
    subtitle_font = load_font(24)

    draw.text((62, 56), "· MICHORANG PRESENTS ·", font=eyebrow_font, fill=hex_rgb(COLORS["gold"]))
    draw_multiline(
        draw,
        "Fortella\nAI 운세 리딩",
        (62, 96),
        font=title_font,
        fill=hex_rgb(COLORS["text"]),
        spacing=4,
    )
    draw.text(
        (62, 256),
        "손금 · 타로 · 사주를 한 앱에서 차분하게 읽어보세요.",
        font=subtitle_font,
        fill=hex_rgb(COLORS["muted"]),
    )

    labels = ["양손 손금 분석", "타로 흐름 해석", "사주 인사이트"]
    files = ["2_palm_read_photo.jpg", "7_tarot_result2.jpg", "10_saju_result2.jpg"]
    positions = [(610, 56), (745, 110), (560, 190)]
    sizes = [(170, 300), (170, 300), (170, 300)]

    for label, file_name, pos, size in zip(labels, files, positions, sizes):
        x, y = pos
        w, h = size
        shot = fit_screenshot(SCREENSHOT_DIR / file_name, size[1]).resize(size, Image.Resampling.LANCZOS)
        shot_rgba = Image.new("RGBA", FEATURE_SIZE, (0, 0, 0, 0))
        shot_draw = ImageDraw.Draw(shot_rgba)
        shot_draw.rounded_rectangle((x - 4, y - 4, x + w + 4, y + h + 4), radius=26, fill=(0, 0, 0, 90))
        shot_rgba = shot_rgba.filter(ImageFilter.GaussianBlur(8))
        canvas = Image.alpha_composite(canvas, shot_rgba)

        card = Image.new("RGBA", FEATURE_SIZE, (0, 0, 0, 0))
        card_draw = ImageDraw.Draw(card)
        card_draw.rounded_rectangle((x, y, x + w, y + h), radius=24, fill=hex_rgb(COLORS["card"]))
        card_draw.rounded_rectangle((x, y, x + w, y + h), radius=24, outline=hex_rgb(COLORS["card_border"]), width=2)
        shot_mask = rounded_mask((w - 14, h - 14), 18)
        card.paste(shot.resize((w - 14, h - 14), Image.Resampling.LANCZOS), (x + 7, y + 7), shot_mask)
        canvas = Image.alpha_composite(canvas, card)

        pill = Image.new("RGBA", FEATURE_SIZE, (0, 0, 0, 0))
        pill_draw = ImageDraw.Draw(pill)
        text_font = load_font(18)
        bbox = pill_draw.textbbox((0, 0), label, font=text_font)
        text_w = bbox[2] - bbox[0]
        pill_w = text_w + 28
        pill_draw.rounded_rectangle((x + 12, y + h - 46, x + 12 + pill_w, y + h - 12), radius=17, fill=(11, 16, 38, 220))
        pill_draw.text((x + 26, y + h - 39), label, font=text_font, fill=hex_rgb(COLORS["gold_soft"]))
        canvas = Image.alpha_composite(canvas, pill)

    out_path = OUTPUT_DIR / "play_feature_graphic_1024x500.png"
    canvas.convert("RGB").save(out_path, "PNG", optimize=True)
    return out_path


def main() -> None:
    generated: List[Path] = []
    for spec in SHOTS:
        generated.append(make_phone_shot(spec))
    generated.append(make_feature_graphic())

    print("Generated assets:")
    for path in generated:
        print(path.relative_to(ROOT))


if __name__ == "__main__":
    main()
