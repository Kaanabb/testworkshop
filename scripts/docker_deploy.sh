# #!/bin/bash

# ID=$1

# if [[ -z "$ID" ]]; then
#   echo "ID değeri girilmedi."
#   exit 1
# fi

# PROJECT_DIR=""
# IMAGE_NAME=""

# case "$ID" in
#   1)
#     echo "ID=1 → Proje1 seçildi"
#     PROJECT_DIR="projects/project1"
#     IMAGE_NAME="project1"
#     ;;
#   2)
#     echo "ID=2 → Proje2 seçildi"
#     PROJECT_DIR="projects/project2"
#     IMAGE_NAME="project2"
#     ;;
#   3)
#     echo "ID=3 → Proje3 seçildi"
#     PROJECT_DIR="projects/project3"
#     IMAGE_NAME="project3"
#     ;;
#   4)
#     echo "ID=4 → Proje4 seçildi"
#     PROJECT_DIR="projects/project4"
#     IMAGE_NAME="project4"
#     ;;
#   5)
#     echo "ID=5 → Proje5 seçildi"
#     PROJECT_DIR="projects/project5"
#     IMAGE_NAME="project5"
#     ;;
#   *)
#     echo "Geçersiz ID: $ID"
#     exit 1
#     ;;
# esac

# docker ps
# # Docker build, push ve run
# echo "Docker image hazırlanıyor: $IMAGE_NAME"
# cd "$PROJECT_DIR" || exit 1
# docker build -t "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG" .
# docker push "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"
# docker run -d --name "$IMAGE_NAME" "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"
# docker ps | grep "$IMAGE_NAME"

#!/bin/bash
ID=$1

if [[ -z "$ID" ]]; then
  echo "Hata: GitLab Project ID verilmedi!"
  echo "Kullanım: ./docker_deploy.sh <ID>"
  exit 1
fi

# ID -> Repo URL eşleştirmesi
case "$ID" in
  74356636)
    REPO_URL="https://gitlab.com/kaanabb/knative-vertx-app.git"
    ;;
  74442938)
    REPO_URL="https://gitlab.com/kaanabb/random-generate.git"
    ;;
  3)
    REPO_URL="https://gitlab.com/mygroup/project3.git"
    ;;
  4)
    REPO_URL="https://gitlab.com/kaanabb/getting-started-app.git"
    ;;
  5)
    REPO_URL="https://gitlab.com/keeneproject/example-projects/hello-world-docker.git"
    ;;
  *)
    echo "Geçersiz ID: $ID"
    exit 1
    ;;
esac

# WORKDIR="repo_$ID"
# rm -rf "$WORKDIR"

# echo "[$ID] numaralı projeyi klonluyorum: $REPO_URL"
# git clone "$REPO_URL" "$WORKDIR"
# cd "$WORKDIR" || exit 1

# # Docker image oluşturuluyor
# IMAGE_NAME="project_$ID"
# echo "Docker image build ediliyor: $IMAGE_NAME"

# docker build -t "$IMAGE_NAME:$IMAGE_TAG" .
# #docker push "$REGISTRY/$IMAGE_NAME:$IMAGE_TAG"

# # Container çalıştır
# echo "Container başlatılıyor..."
# docker run -d --name "$IMAGE_NAME" "$IMAGE_NAME:$IMAGE_TAG"

# # Son durumda çalışan containerları göster
# docker ps --filter "name=$IMAGE_NAME"

IMAGE_NAME="project_$ID"
BASE_DIR=$(pwd) 
WORKDIR="$BASE_DIR/repo_$ID" # proje dizini
rm -rf "$WORKDIR" 

git clone "$REPO_URL" "$WORKDIR"

cd "$WORKDIR" || exit 1
echo "Şu anki dizin: $(pwd)"

docker build \
      --build-arg http_proxy=$HTTP_PROXY \
      --build-arg https_proxy=$HTTPS_PROXY \
      -t "$IMAGE_NAME:latest" .
#docker run -d -p 127.0.0.1:3000:3000 getting-started
docker run -d --name "test$IMAGE_NAME_""$ID" "$IMAGE_NAME:latest"
docker ps


