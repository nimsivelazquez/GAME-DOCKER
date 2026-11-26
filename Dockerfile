FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir pygame

WORKDIR /app
ENV SDL_VIDEODRIVER=dummy
COPY . .
CMD ["python", "game.py"]
