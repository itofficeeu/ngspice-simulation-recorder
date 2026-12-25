# PDF-to-PNG Converter

A small interactive Bash utility for converting PDF files into PNG images using Poppler.

## 1. Purpose

The script converts PDF files in the directory where the script itself is located.

Each PDF file can be converted individually, skipped, or used as the point where the remaining conversions are cancelled.

PDF pages are converted into PNG images at 300 DPI.

The original PDF files are preserved.

## 2. Requirements

- Bash
- Poppler (`pdftoppm` command)

On Ubuntu/Debian, install Poppler utilities with:

```bash
sudo apt install poppler-utils
```

The script checks whether the `pdftoppm` command is available before starting.

## 3. Installation

Place the script in the directory containing the PDF files you want to convert.

Make it executable:

```bash
chmod +x _a-tool-pdf-to-png.sh
```

## 4. Usage

Run the script:

### A) Either

Right click in the GUI on the script, and select 'Run as program'.

### B) Or:

```bash
./_a-tool-pdf-to-png.sh
```

The script automatically:

1. Locates its own directory.
2. Checks for Poppler.
3. Finds all PDF files in that directory.
4. Displays each PDF file and asks what to do.
5. Converts or skips each file according to your selection.
6. Reports the conversion results.

Both uppercase and lowercase `.pdf` extensions are recognised.

### Interactive options

For each PDF file, the script offers three choices:

- **Y** — Convert the PDF into PNG images.
- **N** — Skip the PDF and continue with the next file.
- **Q** — Quit and cancel the remaining conversions.

The choices are case-insensitive. You can also enter `yes`, `no`, or `quit`.

## 5. Output

For example, given the following files:

```text
circuits/
├── _a-tool-pdf-to-png.sh
├── gate-driver.pdf
├── sawtooth-generator.pdf
└── buck-converter.pdf
```

Converting all three files produces PNG images alongside the original PDFs.

For a multi-page PDF, each page is saved as a separate PNG file, with a page number added to the filename.

Example:

```text
circuits/
├── _a-tool-pdf-to-png.sh
├── gate-driver.pdf
├── gate-driver-1.png
├── gate-driver-2.png
├── sawtooth-generator.pdf
├── sawtooth-generator-1.png
├── buck-converter.pdf
└── buck-converter-1.png
```

The original PDF files are preserved.

## 6. Conversion settings

The script uses the following conversion settings:

- Output format: PNG
- Resolution: 300 DPI
- Conversion utility: `pdftoppm`

Each page of a PDF is converted into an individual PNG image.

The script uses a fixed resolution of 300 DPI. No command-line options are provided for changing the resolution.

## 7. Limitations

- Processes all PDF files in the script's directory.
- Does not accept individual filenames or command-line arguments.
- Does not process