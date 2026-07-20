# uv + ffmpeg Docker Image

基于 [`astral/uv`](https://hub.docker.com/r/astral/uv) 官方镜像，额外安装 `ffmpeg`，时区设为 `Asia/Shanghai`。

镜像通过 GitHub Actions 自动构建并推送到 [Docker Hub](https://hub.docker.com)。

## 版本 tag

| Tag | 基础镜像 | 说明 |
| --- | --- | --- |
| `python3.11-trixie` | `astral/uv:python3.11-trixie` | Python 3.11 + uv + ffmpeg |
| `python3.14-trixie` | `astral/uv:python3.14-trixie` | Python 3.14 + uv + ffmpeg |

推送到 `main`/`master` 时还会额外打上带 commit SHA 的 tag，例如：

- `python3.11-trixie-<sha>`
- `python3.14-trixie-<sha>`

打 `v*` 版本 tag（如 `v1.0.0`）时额外生成：

- `python3.11-trixie-1.0.0`
- `python3.14-trixie-1.0.0`

## 拉取镜像

将 `<dockerhub-user>` 替换为你的 Docker Hub 用户名：

```bash
docker pull <dockerhub-user>/uv-ffmpeg-image:python3.11-trixie
docker pull <dockerhub-user>/uv-ffmpeg-image:python3.14-trixie
```

## 本地构建

```bash
# Python 3.11
docker build --build-arg UV_TAG=python3.11-trixie -t uv-ffmpeg-image:python3.11-trixie .

# Python 3.14
docker build --build-arg UV_TAG=python3.14-trixie -t uv-ffmpeg-image:python3.14-trixie .
```

## Dockerfile

```dockerfile
ARG UV_TAG=python3.11-trixie
FROM astral/uv:${UV_TAG}

ENV TZ=Asia/Shanghai

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*
```

## 发布说明

- Workflow: `.github/workflows/docker-publish.yml`
- 触发条件：推送到 `main`/`master`、创建 `v*` tag、手动触发
- PR 仅构建不推送
- 仓库 Secrets 需配置：
  - `DOCKERHUB_USERNAME`：Docker Hub 用户名
  - `DOCKERHUB_TOKEN`：Docker Hub Access Token（[创建入口](https://hub.docker.com/settings/security)）
