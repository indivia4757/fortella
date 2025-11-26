#!/usr/bin/env python3
"""
Crop image to rounded square with transparent corners for app icon
"""
from PIL import Image, ImageDraw
import sys

def create_rounded_square_mask(size, radius):
    """Create a rounded square mask"""
    mask = Image.new('L', (size, size), 0)
    draw = ImageDraw.Draw(mask)
    draw.rounded_rectangle([(0, 0), (size, size)], radius=radius, fill=255)
    return mask

def crop_to_rounded_square(input_path, output_path, corner_radius_percent=22):
    """
    Crop image to rounded square with transparent corners
    
    Args:
        input_path: Path to input image
        output_path: Path to output image
        corner_radius_percent: Corner radius as percentage of image size (iOS uses ~22%)
    """
    # Open image
    img = Image.open(input_path)
    
    # Convert to RGBA if not already
    if img.mode != 'RGBA':
        img = img.convert('RGBA')
    
    # Get size (use minimum dimension to make it square)
    width, height = img.size
    size = min(width, height)
    
    # Crop to center square
    left = (width - size) // 2
    top = (height - size) // 2
    right = left + size
    bottom = top + size
    img_square = img.crop((left, top, right, bottom))
    
    # Calculate corner radius
    corner_radius = int(size * corner_radius_percent / 100)
    
    # Create rounded mask
    mask = create_rounded_square_mask(size, corner_radius)
    
    # Apply mask
    output = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    output.paste(img_square, (0, 0))
    output.putalpha(mask)
    
    # Save
    output.save(output_path, 'PNG')
    print(f"✓ Created rounded square icon: {output_path}")
    print(f"  Size: {size}x{size}")
    print(f"  Corner radius: {corner_radius}px ({corner_radius_percent}%)")

if __name__ == '__main__':
    if len(sys.argv) < 3:
        print("Usage: python crop_rounded_icon.py <input_image> <output_image>")
        sys.exit(1)
    
    input_path = sys.argv[1]
    output_path = sys.argv[2]
    
    crop_to_rounded_square(input_path, output_path)
