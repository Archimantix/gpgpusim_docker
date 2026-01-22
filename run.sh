#!/bin/bash
set -e

# Usage: ./run.sh [workspace_path] [--detach]
WORKSPACE="${1:-$HOME/sim-workspace}"
DETACH=0

if [ "$2" == "--detach" ] || [ "$1" == "--detach" ]; then
    DETACH=1
fi

IMAGE_NAME="gpgpusim:latest"
CONTAINER_NAME="gpgpusim_container"

mkdir -p "$WORKSPACE"

USER_ID=$(id -u)
GROUP_ID=$(id -g)
USER_NAME=$(id -un)
GROUP_NAME=$(id -gn)

echo "Running container as UID:GID = ${USER_ID}:${GROUP_ID}"
echo "Workspace: $WORKSPACE"

if command -v nvidia-smi &> /dev/null; then
    echo "NVIDIA GPU detected — enabling GPU support"
    GPU_ARGS="--gpus all"
else
    echo "No NVIDIA GPU detected — running in CPU-only mode"
    GPU_ARGS=""
fi

if [ $DETACH -eq 1 ]; then
    INTERACTIVE_ARGS="-d"
    CMD="tail -f /dev/null"
else
    INTERACTIVE_ARGS="-it"
    CMD=""
    echo "Starting container in interactive mode..."
fi

docker run \
  $INTERACTIVE_ARGS \
  --name $CONTAINER_NAME \
  $GPU_ARGS \
  -e USER_ID=${USER_ID} \
  -e GROUP_ID=${GROUP_ID} \
  -e USER_NAME=${USER_NAME} \
  -e GROUP_NAME=${GROUP_NAME} \
  -v "$WORKSPACE:/workspace" \
  -w /workspace \
  $IMAGE_NAME \
  $CMD
