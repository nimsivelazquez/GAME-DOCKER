FROM python:3.11-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    libglib2.0-0 \
    libsdl2-2.0-0 \
    libsdl2-mixer-2.0-0 \
    libsdl2-image-2.0-0 \
    && rm -rf /var/lib/apt/lists/*


WORKDIR /app


RUN pip install --no-cache-dir pygame

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY game.py .
COPY Media ./Media

CMD ["python", "game.py"]