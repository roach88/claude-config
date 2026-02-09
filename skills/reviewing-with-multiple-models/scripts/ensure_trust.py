#!/usr/bin/env python3
"""
Ensure a directory is trusted by both Codex and Gemini CLIs.
Usage: ensure_trust.py /path/to/directory
"""

import sys
import os
import json
from pathlib import Path

def ensure_codex_trust(directory: str) -> tuple[bool, str]:
    """
    Ensure directory is trusted in Codex config.
    Returns (was_added, message).
    """
    config_path = Path.home() / ".codex" / "config.toml"
    abs_dir = str(Path(directory).resolve())

    if not config_path.exists():
        # Create minimal config
        config_path.parent.mkdir(parents=True, exist_ok=True)
        content = f'''[projects."{abs_dir}"]
trust_level = "trusted"
'''
        config_path.write_text(content)
        return True, f"Created {config_path} with {abs_dir} trusted"

    content = config_path.read_text()

    # Check if already trusted
    if f'[projects."{abs_dir}"]' in content:
        return False, f"Codex: {abs_dir} already trusted"

    # Add trust entry
    trust_entry = f'''
[projects."{abs_dir}"]
trust_level = "trusted"
'''
    config_path.write_text(content + trust_entry)
    return True, f"Codex: Added {abs_dir} to trusted directories"


def ensure_gemini_trust(directory: str) -> tuple[bool, str]:
    """
    Ensure directory is trusted in Gemini config.
    Returns (was_added, message).
    """
    config_path = Path.home() / ".gemini" / "trustedFolders.json"
    abs_dir = str(Path(directory).resolve())

    if not config_path.exists():
        # Create with this directory
        config_path.parent.mkdir(parents=True, exist_ok=True)
        config_path.write_text(json.dumps([abs_dir], indent=2))
        return True, f"Created {config_path} with {abs_dir} trusted"

    try:
        trusted = json.loads(config_path.read_text())
    except json.JSONDecodeError:
        trusted = []

    if not isinstance(trusted, list):
        trusted = []

    # Check if already trusted (or parent is trusted)
    for path in trusted:
        if abs_dir == path or abs_dir.startswith(path + "/"):
            return False, f"Gemini: {abs_dir} already trusted"

    # Add trust entry
    trusted.append(abs_dir)
    config_path.write_text(json.dumps(trusted, indent=2))
    return True, f"Gemini: Added {abs_dir} to trusted directories"


def main():
    if len(sys.argv) < 2:
        print("Usage: ensure_trust.py /path/to/directory", file=sys.stderr)
        sys.exit(1)

    directory = sys.argv[1]

    if not Path(directory).exists():
        print(f"Error: Directory does not exist: {directory}", file=sys.stderr)
        sys.exit(1)

    codex_added, codex_msg = ensure_codex_trust(directory)
    gemini_added, gemini_msg = ensure_gemini_trust(directory)

    print(codex_msg)
    print(gemini_msg)

    if codex_added or gemini_added:
        print("\nTrust configured. CLIs can now access this directory without --yolo flags.")
    else:
        print("\nDirectory already trusted by both CLIs.")


if __name__ == "__main__":
    main()
