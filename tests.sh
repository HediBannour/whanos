#!/bin/bash
# Builds the standalone image of each language with its example and runs it.
# Usage: ./tests.sh [language...]

cd "$(dirname "$0")" || exit 1
languages=("$@")
[ $# -eq 0 ] && languages=(c java javascript python befunge)
failed=0

for language in "${languages[@]}"; do
    detected=$(cd "examples/$language" && ../../jenkins/language.sh)
    if [ "$detected" != "$language" ]; then
        echo "FAILED $language: detected as '$detected'"
        failed=1
        continue
    fi
    docker build -q -t "whanos-example-$language" \
        -f "images/$language/Dockerfile.standalone" "examples/$language" > /dev/null \
        && output=$(docker run --rm "whanos-example-$language")
    if [[ "$output" == "Hello from"* ]]; then
        echo "ok $language: $output"
    else
        echo "FAILED $language"
        failed=1
    fi
    output=""
done
exit $failed
