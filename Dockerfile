FROM python:3.12-slim@sha256:d348349087e79cfc52b4a3eda389c62ff9cee8f71f01cafb9e0f4e3e7eb70c14 AS base
WORKDIR /app
ENV PYTHONUNBUFFERED=1
RUN pip install --no-cache-dir fastapi==0.133.0 "uvicorn[standard]==0.34.0"
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY dongle_server ./dongle_server
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD python -c "import urllib.request,sys; sys.exit(0 if urllib.request.urlopen('http://localhost:8000/health', timeout=3).status==200 else 1)"
CMD ["uvicorn", "dongle_server.main:app", "--host", "0.0.0.0", "--port", "8000"]
