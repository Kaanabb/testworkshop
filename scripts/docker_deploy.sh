#!/bin/bash

ID=$1

if [[ -z "$ID" ]]; then
  echo "ID değeri girilmedi."
  exit 1
fi

PROJECT_DIR=""
IMAGE_NAME=""

case "$ID" in
  1)
    echo "ID=1 → Proje1 seçildi"
    PROJECT_DIR="projects/project1"
    IMAGE_NAME="project1"
    ;;
  2)
    echo "ID=2 → Proje2 seçildi"
    PROJECT_DIR="projects/project2"
    IMAGE_NAME="project2"
    ;;
  3)
    echo "ID=3 → Proje3 seçildi"
    PROJECT_DIR="projects/project3"
    IMAGE_NAME="project3"
    ;;
  4)
    echo "ID=4 → Proje4 seçildi"
    PROJECT_DIR="projects/project4"
    IMAGE_NAME="project4"
    ;;
  5)
    echo "ID=5 → Proje5 seçildi"
    PROJECT_DIR="projects/project5"
    IMAGE_NAME="project5"
    ;;
  *)
    echo "Geçersiz ID: $ID"
    exit 1
    ;;
esac

docker ps
# Docker build, push ve run
echo "Docker image hazırlanıyor: $IMAGE_NAME"
cd "$PROJECT_DIR" || exit 1
docker build -t "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG" .
docker push "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"
docker run -d --name "$IMAGE_NAME" "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"
docker ps | grep "$IMAGE_NAME"
