ARG UV_TAG=python3.11-trixie
FROM astral/uv:${UV_TAG}

ENV TZ=Asia/Shanghai

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*
