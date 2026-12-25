#!/bin/bash

# Convert all SVG files in the script's directory to PNG.
# Requires: ImageMagick (convert)

echo ""
echo "SVG to PNG Conversion starts."

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v convert &>/dev/null; then
    echo "Error: ImageMagick not found."
    exit 1
fi

shopt -s nullglob nocaseglob
SVG_FILES=("$SCRIPT_DIR"/*.svg)

if [ ${#SVG_FILES[@]} -eq 0 ]; then
    echo "No SVG files found."
    exit 0
fi

for SVG in "${SVG_FILES[@]}"; do
    PNG="${SVG%.*}.png"

    echo "Converting: $(basename "$SVG")"

    if convert "$SVG" "$PNG"; then
        echo "  Created: $(basename "$PNG")"
    else
        echo "  ERROR: Conversion failed."
    fi
done

echo "SVG to PNG Conversion complete."
echo ""