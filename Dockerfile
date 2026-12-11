FROM python:3.12-slim-bookworm

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    libmagic1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

RUN python -c "import magic; print(magic.from_buffer(b'Hello world'))" \
    && ffmpeg -version

COPY . .

EXPOSE 3010

CMD ["gunicorn", "main:app", "-c", "gunicorn.conf.py"]
