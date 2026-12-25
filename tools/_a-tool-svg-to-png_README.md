# SVG-to-PNG Converter

A small Bash utility for converting SVG files into PNG images using ImageMagick.

## 1. Purpose

The script converts all SVG files in the directory where the script itself is located.

Each SVG file is converted into a PNG file with the same base filename.

The original SVG files are preserved.

## 2. Requirements

- Bash
- ImageMagick (`convert` command)

On Ubuntu/Debian, install ImageMagick with:

```bash
sudo apt install imagemagick
```

The script checks whether the `convert` command is available before starting.

## 3. Installation

Place the script in the directory containing the SVG files you want to convert.

Make it executable:

```bash
chmod +x _a-tool-svg-to-png.sh
```

## 4. Usage

Run the script:


### A) Either

Right click in the GUI on the script, and select 'Run as program'.

### B) Or:
```bash
./_a-tool-svg-to-png.sh
```

The script automatically:

1. Locates its own directory.
2. Checks for ImageMagick.
3. Finds all SVG files in that directory.
4. Converts each SVG file into a PNG.
5. Reports the conversion results.

Both uppercase and lowercase `.svg` extensions are recognised.

## 5. Output

For example, given the following files:

```text
circuits/
├── _a-tool-svg-to-png.sh
├── gate-driver.svg
├── sawtooth-generator.svg
└── buck-converter.svg
```

Running the script produces:

```text
circuits/
├── _a-tool-svg-to-png.sh
├── gate-driver.svg
├── gate-driver.png
├── sawtooth-generator.svg
├── sawtooth-generator.png
├── buck-converter.svg
└── buck-converter.png
```

The PNG files are created in the same directory as their corresponding SVG files.

Existing PNG files with matching names may be overwritten.

## 6. Conversion settings

The script uses ImageMagick's default SVG rendering and PNG output settings.

No explicit resolution, DPI or image dimensions are specified.

The resulting image dimensions therefore depend on the SVG document and ImageMagick's rendering behaviour.

## 7. Limitations

- Processes all SVG files in the script's directory.
- Does not accept individual filenames or command-line arguments.
- Does not process subdirectories.
- Does not provide interactive file selection.
- Uses ImageMagick's default conversion settings.

## 8. Intended use

The utility is intended as a simple convenience tool for creating PNG versions of SVG plots and diagrams.

It is included with the ngspice Simulation Recorder to make exported SVG plots easier to view in applications that do not handle SVG files conveniently.