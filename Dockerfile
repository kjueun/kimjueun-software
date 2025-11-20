FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# 기본 패키지 설치
RUN apt-get update && apt-get install -y \
    git wget build-essential pkg-config \
    libopencv-dev python3 python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Darknet 클론
RUN git clone https://github.com/pjreddie/darknet.git /darknet
WORKDIR /darknet

# (기본 설정: CPU 빌드, 필요 시 Makefile 수정 가능)
RUN make

# YOLOv3 weights 다운로드
RUN wget https://pjreddie.com/media/files/yolov3.weights

# 컨테이너 실행 시 URL로부터 이미지를 받아와 추론하는 스크립트
RUN echo '#!/bin/bash\n\
if [ $# -ne 1 ]; then\n\
  echo "Usage: /run_yolo.sh <image_url>"\n\
  exit 1\n\
fi\n\
wget -O input.jpg "$1"\n\
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show\n' \
> /run_yolo.sh

RUN chmod +x /run_yolo.sh

ENTRYPOINT ["/run_yolo.sh"]
