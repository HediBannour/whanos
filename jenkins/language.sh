#!/bin/bash

EXTENSIONS=("c:Makefile" "java:app/pom.xml" "javascript:package.json" "python:requirements.txt" "befunge:app/main.bf")

language=()

for ext in "${EXTENSIONS[@]}"; do
    lang="${ext%%:*}"
    file="${ext##*:}"
    if [ -f "$file" ]; then
        language+=("$lang")
    fi
done

if [ ${#language[@]} -eq 0 ]; then
    language+=("unknown")
    exit 1
fi

if [ ${#language[@]} -gt 1 ]; then
    language=("multilanguage")
    exit 1
fi

echo "${language[@]}"
