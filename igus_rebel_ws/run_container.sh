#!bin/bash

xhost +local:docker

docker run -it --rm \
    --net=host \
    --pid=host \
    --gpus all \
    --ipc=host \
    -e DISPLAY=${DISPLAY} \
    -e XDG_RUNTIME_DIR=/tmp/runtime-$UID \
    -v /tmp/.X11-unix:/tmp/.X11-unix:cached \
    -v /dev/dri:/dev/dri:cached \
    hoangfdungx/igus_rebel_jazzy
