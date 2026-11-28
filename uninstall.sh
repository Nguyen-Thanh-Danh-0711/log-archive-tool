#!/bin/bash

if [ ! -f "$HOME/.local/bin/log-archive" ]; then
    echo "Error: File not found"
    exit 1
fi

if rm "$HOME/.local/bin/log-archive"; then
    echo "Tool deleted successfully"
else
    echo "Error: Failed to delete tool"
    exit 1
fi
