FROM python:3.13-slim

WORKDIR /app

RUN apt-get update -y \
    && apt-get install -y --no-install-recommends ffmpeg curl unzip nodejs \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN curl -Ls https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:${PATH}"

COPY pyproject.toml uv.lock ./

RUN uv sync --frozen \
    && uv pip install --upgrade --pre "yt-dlp[default]" yt-dlp-ejs

COPY . .

CMD ["bash", "start"]
