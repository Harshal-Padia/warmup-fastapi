FROM python:3.13-slim

WORKDIR /app

# Install dependencies first so Docker caches this layer when only app code changes
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Create a non-root user (good security habit for Kubernetes later)
RUN useradd --create-home --uid 10001 appuser

COPY app/ ./app/
USER 10001

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
