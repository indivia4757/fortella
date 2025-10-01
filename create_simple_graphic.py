#!/usr/bin/env python3
"""
Simplified feature graphic generator to debug text issues
"""

from PIL import Image, ImageDraw, ImageFont
import math

def create_simple_graphic():
    """Create a simplified version to test text rendering"""
    
    width, height = 1024, 500
    
    # Create solid background
    image = Image.new('RGB', (width, height), color=(45, 25, 75))
    draw = ImageDraw.Draw(image)
    
    # Load font - use the working font we found
    try:
        title_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 80)
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 36)
        desc_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 24)
        print("Using Helvetica font")
    except Exception as e:
        print(f"Font loading error: {e}")
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default() 
        desc_font = ImageFont.load_default()
        print("Using default font")
    
    # Test 1: Simple title
    title_text = "Fortella"
    title_bbox = draw.textbbox((0, 0), title_text, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    title_x = (width - title_width) // 2
    title_y = height // 2 - 80
    
    # Draw title with shadow
    draw.text((title_x + 3, title_y + 3), title_text, font=title_font, fill=(0, 0, 0))
    draw.text((title_x, title_y), title_text, font=title_font, fill=(255, 215, 0))
    
    # Test 2: Simple subtitle
    subtitle_text = "AI Fortune Telling"
    subtitle_bbox = draw.textbbox((0, 0), subtitle_text, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    subtitle_x = (width - subtitle_width) // 2
    subtitle_y = title_y + 100
    
    draw.text((subtitle_x + 2, subtitle_y + 2), subtitle_text, font=subtitle_font, fill=(0, 0, 0))
    draw.text((subtitle_x, subtitle_y), subtitle_text, font=subtitle_font, fill=(255, 255, 255))
    
    # Test 3: Simple description WITHOUT special characters
    desc_text = "Palm Reading - Face Reading - AI Powered"
    desc_bbox = draw.textbbox((0, 0), desc_text, font=desc_font)
    desc_width = desc_bbox[2] - desc_bbox[0]
    desc_x = (width - desc_width) // 2
    desc_y = subtitle_y + 60
    
    draw.text((desc_x + 1, desc_y + 1), desc_text, font=desc_font, fill=(0, 0, 0))
    draw.text((desc_x, desc_y), desc_text, font=desc_font, fill=(200, 200, 255))
    
    # Test 4: Simple decoration
    stars_text = "* * * * *"
    stars_bbox = draw.textbbox((0, 0), stars_text, font=desc_font)
    stars_width = stars_bbox[2] - stars_bbox[0]
    stars_x = (width - stars_width) // 2
    stars_y = desc_y + 40
    
    draw.text((stars_x, stars_y), stars_text, font=desc_font, fill=(255, 215, 0))
    
    # Save test image
    output_path = "simple_test_graphic.png"
    image.save(output_path, "PNG")
    print(f"Simple test graphic saved as: {output_path}")
    
    return output_path

if __name__ == "__main__":
    create_simple_graphic()