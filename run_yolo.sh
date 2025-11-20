#!/bin/bash

# 본인 Docker Hub ID로 수정
IMAGE_NAME="automotivejjb/yolo"

if [ $# -ne 1 ]; then
    echo "Usage: $0 <image_url>"
    echo "예시: $0 https://upload.wikimedia.org/..."
    exit 1
fi

IMAGE_URL="$1"

# 컨테이너 실행
sudo docker run --rm "$IMAGE_NAME" "$IMAGE_URL"
