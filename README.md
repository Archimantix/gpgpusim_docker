# GPGPU-Sim Docker

A Docker for **GPGPU-Sim development and Simulation** with full CUDA, cuBLAS, and cuDNN support to compile the benchmarks.

The Docker image includes all required system dependencies and NVIDIA libraries but does not hard-code any specific GPGPU-Sim implementation. Simulator source code is externalized into a host-mounted workspace, enabling easy modification, versioning, and comparison of different implementations.

## Build the Image

Build the Docker image locally using:

```bash
docker build -t gpgpusim:latest .
```

## Run the Container

A helper script (`run.sh`) is provided to simplify running the Docker container with the correct user permissions and workspace setup.

```bash
chmod +x run.sh
```

The script accepts:
- A workspace path (host directory to be used as the GPGPU-Sim workspace)
- A `--detach` flag to run the container in background

If no argument is provided, the workspace defaults to `~/sim-workspace`.

### Usage

Interactive mode (default):

```bash
./run.sh ~/gpgpusim_workspace
```

Detached mode (background, long simulations):

```bash
./run.sh ~/gpgpusim_workspace --detach
```

### On first run:
On the first execution, if the workspace directory does not already contain a GPGPU-Sim repository, the container automatically clones the [official GPGPU-Sim distribution](https://github.com/gpgpu-sim/gpgpu-sim_distribution) into `~/gpgpusim_workspace`

### Reproducibility Notes:

- The Docker image contains only dependencies, not simulator source code.
- Multiple GPGPU-Sim versions or forks can be evaluated by launching the container with different workspace directories.
- GPU support is optional and automatically enabled if NVIDIA GPUs are available.


## Build GPGPU-Sim
Once inside the container, build GPGPU-Sim as follows:

```bash
  cd /workspace/gpgpu-sim_distribution
  source setup_environment release
  make -j$(nproc)
```

The resulting binaries and build artifacts are stored in the workspace and persist across container runs.

## Switching Implementations

To evaluate a modified version or a different fork of GPGPU-Sim, simply launch the container with a different workspace directory containing the desired implementation.

Example:

```bash
./run.sh ~/my-custom-gpgpusim
```

## Running Long Simulations

For long-running simulations, the container can be detached and reconnected later.

### Detach from container

If started interactively, press `Ctrl + P, Ctrl + Q` to leave it running in the background.

### Reconnect to a detached container

```bash
docker exec -it gpgpusim_container /bin/bash
```

Replace gpgpusim_container with the container name or ID if different.

### Stop or remove the container

```bash
docker stop gpgpusim_container
docker rm gpgpusim_container
```