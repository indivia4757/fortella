#!/usr/bin/env python3
"""
Font testing script to diagnose text rendering issues
"""

from PIL import Image, ImageDraw, ImageFont
import os

def test_fonts():
    """Test different font loading methods"""
    
    # Create a simple test image
    image = Image.new('RGB', (400, 200), color=(50, 50, 50))
    draw = ImageDraw.Draw(image)
    
    font_tests = []
    
    # Test 1: Default font
    try:
        default_font = ImageFont.load_default()
        draw.text((10, 10), "Default Font Test", font=default_font, fill=(255, 255, 255))
        font_tests.append("Default font: OK")
    except Exception as e:
        font_tests.append(f"Default font: FAILED - {e}")
    
    # Test 2: Try to find a working system font
    potential_fonts = [
        # macOS common fonts
        "/System/Library/Fonts/Helvetica.ttc",
        "/System/Library/Fonts/Arial.ttf", 
        "/Library/Fonts/Arial.ttf",
        "/System/Library/Fonts/Supplemental/Arial.ttf",
        "/System/Library/Fonts/Times.ttc",
        "/System/Library/Fonts/Courier.ttc",
        # Common Linux fonts
        "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf"
    ]
    
    working_font = None
    for font_path in potential_fonts:
        try:
            if os.path.exists(font_path):
                test_font = ImageFont.truetype(font_path, 20)
                draw.text((10, 40), f"System Font: {os.path.basename(font_path)}", 
                         font=test_font, fill=(255, 255, 255))
                font_tests.append(f"System font {font_path}: OK")
                working_font = font_path
                break
        except Exception as e:
            font_tests.append(f"System font {font_path}: FAILED - {e}")
    
    # Test 3: PIL default size
    try:
        pil_font = ImageFont.load_default()
        draw.text((10, 70), "PIL Default Size Test", font=pil_font, fill=(0, 255, 0))
        font_tests.append("PIL default size: OK")
    except Exception as e:
        font_tests.append(f"PIL default size: FAILED - {e}")
    
    # Save test image
    image.save("font_test_result.png")
    
    # Print results
    print("Font Test Results:")
    for result in font_tests:
        print(f"  {result}")
    
    print(f"\nWorking font found: {working_font}")
    return working_font

if __name__ == "__main__":
    test_fonts()