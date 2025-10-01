#!/usr/bin/env python3
"""
Google Play Store Feature Graphic Generator for Fortella
Creates a 1024x500px feature graphic for the app store listing
"""

from PIL import Image, ImageDraw, ImageFont
import math

def create_gradient_background(width, height):
    """Create a mystical gradient background"""
    image = Image.new('RGB', (width, height))
    draw = ImageDraw.Draw(image)
    
    # Create a radial gradient from purple to dark blue
    center_x, center_y = width // 2, height // 2
    max_radius = math.sqrt(center_x**2 + center_y**2)
    
    for y in range(height):
        for x in range(width):
            # Calculate distance from center
            distance = math.sqrt((x - center_x)**2 + (y - center_y)**2)
            ratio = distance / max_radius
            
            # Create color transition from center to edge
            if ratio <= 1:
                # Purple to dark blue gradient
                r = int(75 + (30 - 75) * ratio)
                g = int(0 + (15 - 0) * ratio)
                b = int(130 + (50 - 130) * ratio)
            else:
                r, g, b = 30, 15, 50
            
            image.putpixel((x, y), (r, g, b))
    
    # Add some sparkle effects
    for i in range(100):
        x = int(width * 0.1 + (width * 0.8) * (i % 10) / 9)
        y = int(height * 0.1 + (height * 0.8) * (i // 10) / 9)
        size = 2 if i % 3 == 0 else 1
        draw.ellipse([x-size, y-size, x+size, y+size], fill=(255, 255, 255, 100))
    
    return image

def add_mystical_elements(image):
    """Add mystical design elements"""
    draw = ImageDraw.Draw(image)
    width, height = image.size
    
    # Add decorative corners
    corner_size = 80
    
    # Top left corner decoration
    for i in range(3):
        x1 = 20 + i * 10
        y1 = 20 + i * 10
        x2 = corner_size + i * 10
        y2 = corner_size + i * 10
        draw.arc([x1, y1, x2, y2], 180, 270, fill=(255, 215, 0), width=2)
    
    # Top right corner decoration
    for i in range(3):
        x1 = width - corner_size - i * 10
        y1 = 20 + i * 10
        x2 = width - 20 - i * 10
        y2 = corner_size + i * 10
        draw.arc([x1, y1, x2, y2], 270, 360, fill=(255, 215, 0), width=2)
    
    # Add crystal/gem shapes
    gem_points = [
        (100, height//2 - 30),
        (120, height//2 - 10),
        (110, height//2 + 10),
        (90, height//2 + 10),
        (80, height//2 - 10)
    ]
    draw.polygon(gem_points, fill=(147, 112, 219), outline=(255, 215, 0), width=2)
    
    # Mirror on the right
    gem_points_right = [
        (width - 100, height//2 - 30),
        (width - 80, height//2 - 10),
        (width - 90, height//2 + 10),
        (width - 110, height//2 + 10),
        (width - 120, height//2 - 10)
    ]
    draw.polygon(gem_points_right, fill=(147, 112, 219), outline=(255, 215, 0), width=2)
    
    return image

def add_text_content(image):
    """Add text content to the image"""
    draw = ImageDraw.Draw(image)
    width, height = image.size
    
    # Try different font options
    title_font = None
    subtitle_font = None
    desc_font = None
    
    font_paths = [
        "/System/Library/Fonts/Helvetica.ttc",
        "/System/Library/Fonts/Arial.ttf",
        "/Library/Fonts/Arial.ttf",
        "/System/Library/Fonts/Supplemental/Arial.ttf"
    ]
    
    for font_path in font_paths:
        try:
            title_font = ImageFont.truetype(font_path, 80)
            subtitle_font = ImageFont.truetype(font_path, 36)
            desc_font = ImageFont.truetype(font_path, 24)
            break
        except:
            continue
    
    # Fallback to default font if none found
    if title_font is None:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
        desc_font = ImageFont.load_default()
    
    # Main title
    title_text = "Fortella"
    try:
        title_bbox = draw.textbbox((0, 0), title_text, font=title_font)
        title_width = title_bbox[2] - title_bbox[0]
    except:
        title_width = len(title_text) * 40  # Approximate width
    
    title_x = (width - title_width) // 2
    title_y = height // 2 - 80
    
    # Add text shadow
    draw.text((title_x + 3, title_y + 3), title_text, font=title_font, fill=(0, 0, 0))
    # Main title
    draw.text((title_x, title_y), title_text, font=title_font, fill=(255, 215, 0))
    
    # Subtitle
    subtitle_text = "AI Fortune Telling"
    try:
        subtitle_bbox = draw.textbbox((0, 0), subtitle_text, font=subtitle_font)
        subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    except:
        subtitle_width = len(subtitle_text) * 18
    
    subtitle_x = (width - subtitle_width) // 2
    subtitle_y = title_y + 90
    
    draw.text((subtitle_x + 2, subtitle_y + 2), subtitle_text, font=subtitle_font, fill=(0, 0, 0))
    draw.text((subtitle_x, subtitle_y), subtitle_text, font=subtitle_font, fill=(255, 255, 255))
    
    # Description
    desc_text = "Palm Reading • Face Reading • AI Powered"
    try:
        desc_bbox = draw.textbbox((0, 0), desc_text, font=desc_font)
        desc_width = desc_bbox[2] - desc_bbox[0]
    except:
        desc_width = len(desc_text) * 12
    
    desc_x = (width - desc_width) // 2
    desc_y = subtitle_y + 50
    
    draw.text((desc_x + 1, desc_y + 1), desc_text, font=desc_font, fill=(0, 0, 0))
    draw.text((desc_x, desc_y), desc_text, font=desc_font, fill=(200, 200, 255))
    
    # Add decorative symbols instead of emojis
    symbols_text = "* ✦ ○ ✦ *"
    try:
        symbols_bbox = draw.textbbox((0, 0), symbols_text, font=desc_font)
        symbols_width = symbols_bbox[2] - symbols_bbox[0]
    except:
        symbols_width = len(symbols_text) * 12
    
    symbols_x = (width - symbols_width) // 2
    symbols_y = desc_y + 40
    
    draw.text((symbols_x, symbols_y), symbols_text, font=desc_font, fill=(255, 215, 0))
    
    return image

def create_feature_graphic():
    """Create the complete feature graphic"""
    width, height = 1024, 500
    
    # Create base gradient background
    image = create_gradient_background(width, height)
    
    # Add mystical elements
    image = add_mystical_elements(image)
    
    # Add text content
    image = add_text_content(image)
    
    # Save the image
    output_path = "play_store_feature_graphic_1024x500.png"
    image.save(output_path, "PNG", quality=100)
    print(f"Feature graphic saved as: {output_path}")
    print(f"Image size: {width}x{height}px")
    
    return output_path

if __name__ == "__main__":
    create_feature_graphic()