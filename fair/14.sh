#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Syntax: $0 <source file> <target file>"
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "$1 does not exist or is not an ordinary file"
    exit 2
fi

if [ -f "$2" ]; then
    echo "Target file exists. Write? (Y/N)"
    read ans

    if [ "$ans" = "n" ]; then
        exit 3
    fi
fi

cp "$1" "$2"

echo "File copied successfully"