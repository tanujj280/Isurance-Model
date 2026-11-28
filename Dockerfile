# Python 3.10 on Debian bookworm (buster is end-of-life and its apt repos are gone)
FROM python:3.10-slim-bookworm

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Install dependencies first so Docker caches this layer until requirements change
COPY requirements.txt setup.py pyproject.toml ./
COPY src/__init__.py ./src/__init__.py
RUN pip install -r requirements.txt

# Copy the rest of the application
COPY . /app

EXPOSE 5000

# Container is "healthy" only if the app answers on /health
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD python -c "import urllib.request,sys; sys.exit(0 if urllib.request.urlopen('http://localhost:5000/health', timeout=4).status==200 else 1)"

CMD ["python3", "app.py"]
