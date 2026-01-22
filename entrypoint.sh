#!/bin/bash
set -e

echo "Using workspace: /workspace"

if [ ! -d "/workspace/gpgpu-sim_distribution" ]; then
    echo "Cloning GPGPU-Sim..."
    git clone https://github.com/gpgpu-sim/gpgpu-sim_distribution.git
else
    echo "GPGPU-Sim already present."
fi

exec "$@"

