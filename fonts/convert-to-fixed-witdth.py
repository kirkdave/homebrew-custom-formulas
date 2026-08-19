#!/usr/bin/env python3
import sys
import os
from fontTools.ttLib import TTFont

def make_font_monospaced(font_path):
    # Expand tilde (~) and handle absolute paths
    absolute_path = os.path.abspath(os.path.expanduser(font_path))
    
    if not os.path.exists(absolute_path):
        print(f"Error: File not found at '{absolute_path}'")
        sys.exit(1)
        
    print(f"Processing: {absolute_path}")
    
    try:
        font = TTFont(absolute_path)
        
        # 1. Force the PostScript table to declare it as Monospaced
        font['post'].isFixedPitch = 1
        
        # 2. Force the OS/2 table Family Kind to 2 (Text/Display) and Proportion to 9 (Monospaced)
        font['OS/2'].panose.bFamilyType = 2
        font['OS/2'].panose.bProportion = 9
        
        # Save the changes directly over the font file
        font.save(absolute_path)
        print("Success: Font tables updated successfully!")
        
    except Exception as e:
        print(f"Error updating font: {e}")
        sys.exit(1)

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: fix-mono.py /path/to/font.ttf")
        sys.argv[0] = os.path.basename(sys.argv[0])
        sys.exit(1)
        
    make_font_monospaced(sys.argv[1])
