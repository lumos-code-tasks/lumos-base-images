FROM python:3.12-slim-bookworm

# Toolchain for expert Python tasks: build essentials, git + LFS for data,
# make as the local convenience entrypoint. No Lumos IP — this image is public.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        git \
        git-lfs \
        jq \
        make \
    && rm -rf /var/lib/apt/lists/* \
    && git lfs install --system

RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# Non-root user matching the devcontainer convention.
RUN useradd --create-home --shell /bin/bash vscode
USER vscode
WORKDIR /workspace
