FROM python:3.13-slim

WORKDIR /app

# System packages install (bina curl | sh ke)
RUN apt-get update -y \
    && apt-get install -y --no-install-recommends ffmpeg curl unzip git nodejs \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Deno aur uv ko official Docker images se direct copy karein
COPY --from=denoland/deno:bin /deno /usr/local/bin/deno
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

COPY pyproject.toml uv.lock ./

RUN uv sync --frozen \
    && uv pip install --upgrade --force-reinstall "yt-dlp[default] @ git+https://github.com/yt-dlp/yt-dlp.git" yt-dlp-ejs

COPY . .

CMD ["bash", "start"]
