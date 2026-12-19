#!/bin/sh
set -e

IMAGE_NAME="hugo_relearn:latest"

# Build the image if it does not exist yet
if ! docker image inspect "$IMAGE_NAME" >/dev/null 2>&1; then
    echo "Building Docker image $IMAGE_NAME ..."
    docker build -t "$IMAGE_NAME" . || { echo "Docker build failed"; exit 1; }
fi

# Run Hugo dev server inside the container
docker run -it -p 8080:8080 --rm --volume "${PWD}":/src "$IMAGE_NAME" \
    bash -c "cd /src ; rm -rf public ; hugo serve -p 8080 --bind 0.0.0.0 $1"
