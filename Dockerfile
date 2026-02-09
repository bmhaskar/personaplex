ARG BASE_IMAGE="nvcr.io/nvidia/cuda"
ARG BASE_IMAGE_TAG="12.4.1-runtime-ubuntu22.04"

FROM ${BASE_IMAGE}:${BASE_IMAGE_TAG} AS base

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    pkg-config \
    libopus-dev \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app/moshi/

COPY moshi/ /app/moshi/
RUN uv venv /app/moshi/.venv --python 3.12
RUN uv pip install -p /app/moshi/.venv --upgrade pip
RUN uv pip install -p /app/moshi/.venv --prerelease=allow -i https://download.pytorch.org/whl/cu130  torch==2.9.0 torchvision==0.24.0 torchaudio==2.9.0
RUN uv sync
ENV TORCH_USE_CUDA_DSA=1

# Copy entrypoint script
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

EXPOSE 8998

ENTRYPOINT ["/app/entrypoint.sh"]
