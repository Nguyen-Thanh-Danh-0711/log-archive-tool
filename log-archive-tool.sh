#!/bin/bash

log="$1"

if [ "$#" -eq 0 ]; then
    echo "Error: No parameters provided"
    exit 1
fi

if [ ! -e "$log" ]; then
    echo "Error: Path "$log" does not exist"
    exit 1
fi

if [ ! -d "$log" ]; then   
    echo "Error: Path "$log" is not a directory"
    exit 1
fi

prefix="log-archive"
file_archive="${prefix}_$(date +%Y%m%d)_$(date +%H%M%S).tar.gz"

# Nén thư mục nguồn thành archive
if tar -czf "$file_archive" "$log"; then
    if tar -tf "$file_archive"; then
        echo "$file_archive"
    fi
else
    echo "Error: Failed to create archive"
fi
