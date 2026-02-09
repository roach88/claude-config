---
name: extracting-text-from-images
description: Extracts text from images and PDFs using Tesseract OCR. Use for scanned documents, screenshots, or any image containing text. Triggers include "OCR this", "extract text from image", "read this screenshot", "scan this document", "what does this image say", or /extracting-text-from-images.
allowed-tools:
  - Bash
  - Read
  - Write
---

# OCR - Tesseract Integration

Extract text from images and PDFs using Tesseract OCR.

## When to Use This Skill

- User asks to extract text from images (PNG, JPG, TIFF, etc.)
- User requests OCR on PDF documents
- User needs to read text from screenshots or scanned documents
- User mentions "OCR", "extract text", "read image", or similar phrases

## Instructions

When this skill is invoked:

1. **Identify the input file** provided by the user
   - Verify the file exists and is a supported format
   - Supported: PNG, JPG, JPEG, TIFF, BMP, GIF, PDF

2. **Determine Tesseract options** based on context:
   - **Language**: Default to `eng` (English)
     - Ask user if content might be in another language
     - Use `-l eng+spa` for multi-language if needed
   - **Page Segmentation Mode (--psm)**:
     - `3` = Fully automatic (default, best for most cases)
     - `6` = Uniform block of text (documents, articles)
     - `11` = Sparse text (screenshots with UI elements)
     - `13` = Raw line (single line of text)
   - **Output format**: stdout for immediate results, or save to file if requested

3. **Execute Tesseract** using the Bash tool
   - For immediate results: `tesseract <input_file> stdout`
   - For file output: `tesseract <input_file> <output_base>`
   - Add options as needed: `tesseract <input_file> stdout -l eng --psm 6`

4. **Present results** to the user
   - Show the extracted text directly
   - If saving to file, confirm the output location
   - Note any warnings or potential accuracy issues

## Common Patterns

### Basic Image OCR
```bash
tesseract input.png stdout
```

### Save to File
```bash
tesseract input.png output -l eng
# Creates output.txt
```

### Multi-language Support
```bash
tesseract input.png stdout -l eng+spa
```

### Custom Page Segmentation
```bash
tesseract screenshot.png stdout --psm 11
```

### PDF Input
```bash
tesseract document.pdf stdout
```

### Detailed Output with Confidence
```bash
tesseract input.png stdout -c tessedit_create_tsv=1
```

## Advanced Options

### Page Segmentation Modes (--psm)
- `0` = Orientation and script detection only
- `1` = Automatic page segmentation with OSD
- `3` = Fully automatic (default)
- `6` = Uniform block of text
- `11` = Sparse text (find as much text as possible)
- `13` = Raw line (single text line)

### OCR Engine Modes (--oem)
- `0` = Legacy engine only
- `1` = Neural nets LSTM only
- `3` = Default (based on availability)

### Supported Languages
Check available languages: `tesseract --list-langs`
Common languages: eng, spa, fra, deu, chi_sim, jpn, ara

## Error Handling

- **File not found**: Check path and verify file exists
- **Unsupported format**: Inform user and suggest converting to supported format
- **Language not installed**: Suggest installing via `brew install tesseract-lang`
- **Poor quality output**: Recommend:
  - Using higher resolution images
  - Improving image contrast
  - Trying different PSM modes
  - Pre-processing (deskew, denoise)

## Tips for Best Results

- High-contrast, clear images work best
- Resolution: 300 DPI or higher recommended
- Clean, well-lit scans produce better accuracy
- For poor quality images, suggest image enhancement first
- Horizontal text works better than rotated text

## Example Workflows

**Workflow 1: Extract text from invoice**
```bash
tesseract invoice.png stdout
```

**Workflow 2: Process multi-language document**
```bash
tesseract document.jpg stdout -l eng+fra
```

**Workflow 3: OCR screenshot with UI elements**
```bash
tesseract screenshot.png stdout --psm 11
```

**Workflow 4: Save results to file**
```bash
tesseract scan.pdf output
# Read the output
cat output.txt
```
