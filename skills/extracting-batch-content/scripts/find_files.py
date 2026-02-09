#!/usr/bin/env python3
"""Find all PDF and DOCX files in a directory for batch extraction."""

import sys
import json
from pathlib import Path

def find_extractable_files(directory: str) -> list[str]:
    """
    Find all .pdf and .docx files in the specified directory.

    Args:
        directory: Path to directory to search

    Returns:
        List of absolute file paths
    """
    target_dir = Path(directory).expanduser().resolve()

    if not target_dir.exists():
        print(f"Error: Directory does not exist: {target_dir}", file=sys.stderr)
        return []

    if not target_dir.is_dir():
        print(f"Error: Path is not a directory: {target_dir}", file=sys.stderr)
        return []

    # Find all PDF and DOCX files (recursive search)
    pdf_files = list(target_dir.glob("**/*.pdf"))
    docx_files = list(target_dir.glob("**/*.docx"))

    all_files = pdf_files + docx_files

    # Convert to absolute paths and sort
    file_paths = sorted([str(f.resolve()) for f in all_files])

    return file_paths

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: find_files.py <directory_path>", file=sys.stderr)
        sys.exit(1)

    directory = sys.argv[1]
    files = find_extractable_files(directory)

    # Output as JSON for easy parsing
    print(json.dumps(files, indent=2))
