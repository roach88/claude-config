---
name: extracting-batch-content
description: Batch processes multiple PDF and DOCX files through /extract with automatic compaction. Use when extracting content from multiple files in a directory. Triggers include "batch extract", "extract all PDFs", "process these documents", "extract from folder", or /extracting-batch-content.
---

# Batch Extract Skill

Automates batch extraction of content from multiple PDF and DOCX files using the /extract command.

## Overview

This skill processes all `.pdf` and `.docx` files in a specified directory, running `/extract` on each file sequentially, with automatic `/compact` after each extraction to manage token usage. All extraction outputs are saved to `/Users/tyler/Documents/Extractions/`.

## Workflow

For each file in the target directory:
1. Run `/extract [file_path]`
2. Wait for extraction to complete
3. Run `/compact` to compress conversation history
4. Move to next file
5. Track any failures for end-of-run report

**Note:** The /extract command is expected to save its output to the Extractions directory automatically.

## Usage

When the user requests batch extraction:

```
/batch-extract "/Users/tyler/Documents/AI Research"
```

## Implementation Steps

### Step 1: Find Files to Process

Use the helper script to locate all PDF and DOCX files:

```bash
python3 ~/.claude/skills/batch-extract/scripts/find_files.py "/Users/tyler/Documents/AI Research"
```

This returns a JSON array of file paths to process.

**In code:**
```python
import json
from pathlib import Path

# Get file list
result = Bash(f'python3 ~/.claude/skills/batch-extract/scripts/find_files.py "{directory_path}"')
file_list = json.loads(result)
```

### Step 2: Create Output Directory

Ensure the output directory exists:

```bash
mkdir -p /Users/tyler/Documents/Extractions
```

### Step 3: Process Each File

For each file in the list:

```python
from pathlib import Path

successful_files = []
failed_files = []

for file_path in file_list:
    file_name = Path(file_path).name

    try:
        # Run extraction
        SlashCommand(f"/extract {file_path}")

        # Note: /extract command should handle saving to Extractions directory

        # Compact conversation to manage tokens
        SlashCommand("/compact")

        successful_files.append(file_path)

    except Exception as e:
        failed_files.append({
            'file': file_path,
            'error': str(e)
        })
```

### Step 4: Report Results

After processing all files, provide a summary:

```
Batch extraction complete!

Processed: {total_count} files
Successful: {len(successful_files)}
Failed: {len(failed_files)}

Output location: /Users/tyler/Documents/Extractions/
```

If there were failures:
```
Failed files:
  - /path/to/file1.pdf: [error message]
  - /path/to/file2.docx: [error message]
```

## File Types Processed

- `.pdf` files (recursive search)
- `.docx` files (recursive search)

## Output Organization

All extraction outputs are saved to a centralized location:
```
/Users/tyler/Documents/Extractions/
├── filename1.md
├── filename2.md
└── filename3.md
```

File naming: Same as source file, with `.md` extension (no timestamps).

## Error Handling

If extraction fails for a file:
1. Log the error with file path
2. Continue processing remaining files
3. Report all failures at the end

This allows you to retry failed files separately if needed.

## Best Practices

### Before Running
- Verify the directory path exists
- Check how many files will be processed
- Ensure sufficient disk space for outputs

### During Execution
- Files are processed sequentially to maintain conversation context
- Each extraction is followed by `/compact` to manage token usage
- Progress can be tracked by monitoring file count

### After Completion
- Review failed files list if any
- Check output directory for generated files
- Re-run on failed files if needed

## Script Reference

### find_files.py

Locates all PDF and DOCX files in a directory.

**Usage:**
```bash
python3 ~/.claude/skills/batch-extract/scripts/find_files.py <directory_path>
```

**Output:** JSON array of absolute file paths

**Features:**
- Recursive search through subdirectories
- Filters for `.pdf` and `.docx` extensions only
- Returns sorted list of absolute paths
- Validates directory existence

## Common Workflows

### Extract All Research Papers

```
/batch-extract "/Users/tyler/Documents/AI Research"
```

This will:
1. Find all PDFs and DOCX files in the directory and subdirectories
2. Extract each one using `/extract`
3. Save outputs to `/Users/tyler/Documents/Extractions/`
4. Report success/failure summary

### Re-run Failed Extractions

If some files failed, you can process them individually:

```
/extract "/path/to/failed-file.pdf"
```

Or create a custom list of files to retry using the script directly.

## Tips

1. **Large batches**: For directories with many files (>20), consider running in smaller batches by filtering the file list
2. **Token management**: The automatic `/compact` after each extraction keeps token usage manageable
3. **Output verification**: Check the Extractions directory to verify all expected files were created
4. **File naming**: Output files use the same name as source files (without .pdf/.docx extension)
