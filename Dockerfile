FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends \
    git build-essential wget ca-certificates pkg-config && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt
RUN git clone https://github.com/pjreddie/darknet && \
    cd darknet && \
    sed -i 's/^GPU=1/GPU=0/' Makefile || true && \
    sed -i 's/^OPENCV=1/OPENCV=0/' Makefile && \
    make -j"$(nproc)" && \
    wget https://data.pjreddie.com/files/yolov3.weights

WORKDIR /opt/darknet
COPY run.sh /usr/local/bin/run.sh
RUN chmod +x /usr/local/bin/run.sh
ENTRYPOINT ["/usr/local/bin/run.sh"]
