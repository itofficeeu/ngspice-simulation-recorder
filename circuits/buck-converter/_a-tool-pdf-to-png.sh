#!/usr/bin/env bash

# PDF to PNG - Interactive batch converter
# Converts PDFs in the directory where this script resides.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

cd "$SCRIPT_DIR" || exit 1

echo ""
echo "-----------------------------------------"
echo "PDF to PNG Converter"
echo "-----------------------------------------"
echo ""
echo "Resolution: 300 DPI"
echo "Output format: PNG"
echo ""

# Check dependency
if ! command -v pdftoppm >/dev/null 2>&1; then
    echo "Error: pdftoppm is not installed."
    echo "Install it with: sudo apt install poppler-utils"
    exit 1
fi

# Find PDF files
shopt -s nullglob nocaseglob
pdf_files=( *.pdf )

if (( ${#pdf_files[@]} == 0 )); then
    echo "No PDF files found."
    exit 0
fi

echo "Found ${#pdf_files[@]} PDF file(s)."
echo ""

converted=0
skipped=0

for pdf in "${pdf_files[@]}"; do

    output="${pdf%.*}"

    echo "-----------------------------------------"
    echo "File: $pdf"
    echo ""

    while true; do
        read -r -p "[Y] Convert / [N] Skip / [Q] Quit remaining: " answer

        case "${answer,,}" in
            y|yes)
                echo ""
                echo "Converting: $pdf"

                if pdftoppm -png -r 300 "$pdf" "$output"; then
                    echo "Successfully converted."
                    ((converted++))
                else
                    echo "Conversion failed."
                fi
                break
                ;;

            n|no)
                echo "Skipped."
                ((skipped++))
                break
                ;;

            q|quit)
                echo ""
                echo "Cancelling remaining conversions."
                echo ""
                echo "Converted: $converted"
                echo "Skipped:   $skipped"
                exit 0
                ;;

            *)
                echo "Invalid choice. Please enter Y, N or Q."
                ;;
        esac
    done

    echo ""
done

echo "-----------------------------------------"
echo "Conversion completed."
echo "-----------------------------------------"
echo "Converted: $converted"
echo "Skipped:   $skipped"
echo ""