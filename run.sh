#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: docker run <image> <image_url>"
  exit 1
fi

URL="$1"
cd /opt/darknet
rm -f input.jpg
wget -q -O input.jpg "$URL"

./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -thresh 0.25
