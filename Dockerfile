FROM nvidia/cuda:11.8.0-devel-ubuntu20.04

ENV DEBIAN_FRONTEND=noninteractive

# System dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    xutils-dev \
    bison \
    flex \
    zlib1g-dev \
    libglu1-mesa-dev \
    libxi-dev \
    libxmu-dev \
    freeglut3-dev \
    git \
    cmake \
    wget \
    python3 \
    python3-pip \
    python3-numpy \
    python3-matplotlib \
    python3-ply \
    libpng-dev \
    doxygen \
    graphviz \
    && rm -rf /var/lib/apt/lists/*

# Python dependency for AerialVision
RUN pip3 install pmw

# CUDA environment
ENV CUDA_INSTALL_PATH=/usr/local/cuda
ENV PATH=$CUDA_INSTALL_PATH/bin:$PATH
ENV LD_LIBRARY_PATH=$CUDA_INSTALL_PATH/lib64:$LD_LIBRARY_PATH

# cuDNN (CUDA 11.8 compatible)
RUN apt-get update && apt-get install -y --no-install-recommends \
    libcudnn8=8.9.1.*-1+cuda11.8 \
    libcudnn8-dev=8.9.1.*-1+cuda11.8 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["/bin/bash"]
