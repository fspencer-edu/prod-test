#!/bin/bash

set -e

IMAGE_NAME=prod-test
REGISTRY=fionaspencer/prod-test
GIT_SHA=$(git rev-parse --short HEAD)

echo "Step 1: Build image"
docker build -t $IMAGE_NAME:$GIT_SHA .

echo "Step 2: Run tests in container"
docker run --rm $IMAGE_NAME:$GIT_SHA pytest

echo "Step 3: Tag image"
docker tag $IMAGE_NAME:$GIT_SHA $REGISTRY:$GIT_SHA
docker tag $IMAGE_NAME:$GIT_SHA $REGISTRY:latest

echo "Step 4: Push image to Docker Hub"
docker push $REGISTRY:$GIT_SHA
docker push $REGISTRY:latest

echo "Build successful"