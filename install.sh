#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

prefix="log-archive-tool.sh"
SCRIPT_FILE="${SCRIPT_DIR}/${prefix}"

if [ ! -f "$SCRIPT_FILE" ]; then
    echo "Error: File does not exist"
    exit 1
fi

INSTALL_DIR="$HOME/.local/bin"
mkdir -p "$INSTALL_DIR"

if ! cp "$SCRIPT_FILE" "$INSTALL_DIR/log-archive"; then
    echo "Error: Copy failed"
    exit 1
fi

if ! chmod +x "$INSTALL_DIR/log-archive"; then
    echo "Error: Failed to set executable permission"
    exit 1
fi

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
	# Ghi lệnh cấu hình PATH vào .bashrc
	echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi

echo "Installation completed successfully"
