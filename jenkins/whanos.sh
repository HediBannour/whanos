#!/bin/bash

PROJECT_NAME="$1"
HASH_DIR="/usr/share/jenkins_hash"
HASH_FILE="$HASH_DIR/JENKINS_HASH_$PROJECT_NAME"
CURRENT_HASH=$(git rev-parse HEAD)

if [ -z "$PROJECT_NAME" ]; then
    echo "Usage: $0 <project_name>"
    exit 1
fi

LAST_HASH=""
if [ -f "$HASH_FILE" ]; then
    LAST_HASH=$(cat "$HASH_FILE")
fi

if [ "$LAST_HASH" != "$CURRENT_HASH" ]; then
    echo "new commit detected"

    LANGUAGE=$(/var/jenkins_home/language.sh)
    if [ $? -ne 0 ]; then
        echo "Failed to detect language"
        exit 1
    fi

    echo "language: $LANGUAGE"

    if [ -f "./Dockerfile" ]; then
        echo "Build with the Dockerfile of the project"
        docker build . -t whanos-project-"$PROJECT_NAME"
    else
        echo "Build with Whanos standalone image"
        docker build . -t whanos-project-"$PROJECT_NAME" -f /images/"$LANGUAGE"/Dockerfile.standalone
    fi

    docker tag whanos-project-"$PROJECT_NAME" localhost:5000/whanos-project-"$PROJECT_NAME"
    docker push localhost:5000/whanos-project-"$PROJECT_NAME"
    docker pull localhost:5000/whanos-project-"$PROJECT_NAME"
    docker rmi whanos-project-"$PROJECT_NAME"

    if [ -f "./whanos.yml" ]; then
        CONFIG_BASE64=$(base64 -w 0 ./whanos.yml)
        curl -s -H "Content-Type: application/json" \
             -X POST \
             -d "{\"image\":\"localhost:5000/whanos-project-$PROJECT_NAME\",\"config\":\"$CONFIG_BASE64\",\"name\":\"$PROJECT_NAME\"}" \
             http://localhost:3030/deployments \
             && echo "deployment requested"
    fi

    mkdir -p "$HASH_DIR"
    echo "$CURRENT_HASH" > "$HASH_FILE"
    echo "commit saved"

else
    echo "no new commit, no build"
fi
