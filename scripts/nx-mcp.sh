#!/bin/zsh
eval "$(/opt/homebrew/bin/fnm env)"
exec npx nx-mcp@latest "$@"
