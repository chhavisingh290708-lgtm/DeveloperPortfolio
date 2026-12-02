#!/bin/bash
# Demonstrates a timestamped backup of a directory.
# Usage: bash backup_demo.sh <source_directory>
set -e

SOURCE_DIR="${1:-}"
if [[ -z "$SOURCE_DIR" ]]; then
  echo "Usage: $0 <source_directory>"
  exit 1
fi

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Error: directory not found: $SOURCE_DIR"
  exit 1
fi

BACKUP_DIR="backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
cp -R "$SOURCE_DIR"/. "$BACKUP_DIR"/
echo "Backup created in: $BACKUP_DIR"
