#!/bin/bash

if [[ ! -f result.txt ]]; then
  echo "result.txt bulunamadı."
  exit 1
fi

RESULT=$(cat result.txt)
echo "Sonuç: $RESULT"

if (( RESULT >= 0 )); then
  echo -e "Sonuç Pozitif (\033[0;32m$RESULT\033[0m)"
else
  echo -e "Sonuç Negatif (\033[0;31m$RESULT\033[0m)"
fi

PROJECT_DIR=""
IMAGE_NAME=""

case 1 in
  $(( RESULT > 1000 )))
    echo "Sonuç 1000’den büyük → Proje1 seçildi"
    PROJECT_DIR="projects/project1"
    IMAGE_NAME="project1"
    ;;
  $(( RESULT > 0 && RESULT <= 1000 )))
    echo "Sonuç 0 ile 1000 arasında → Proje2 seçildi"
    PROJECT_DIR="projects/project2"
    IMAGE_NAME="project2"
    ;;
  $(( RESULT == 0 )))
    echo "Sonuç tam olarak 0 → Proje3 seçildi"
    PROJECT_DIR="projects/project3"
    IMAGE_NAME="project3"
    ;;
  $(( RESULT < 0 && RESULT >= -1000 )))
    echo "Sonuç 0 ile -1000 arasında → Proje4 seçildi"
    PROJECT_DIR="projects/project4"
    IMAGE_NAME="project4"
    ;;
  $(( RESULT < -1000 )))
    echo "Sonuç -1000’den küçük → Proje5 seçildi"
    PROJECT_DIR="projects/project5"
    IMAGE_NAME="project5"
    ;;
  *)
    echo "Hiçbir koşul eşleşmedi."
    exit 1
    ;;
esac

# Docker build, push ve run
#echo "Docker image hazırlanıyor: $IMAGE_NAME"
#cd "$PROJECT_DIR" || exit 1
#docker build -t "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG" .
#docker push "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"
#docker run -d --name "$IMAGE_NAME" "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"
#docker ps | grep "$IMAGE_NAME"