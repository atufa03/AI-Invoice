# backend/Dockerfile
# ====================
# Multi-stage Docker build for the FastAPI backend.
# Install Tesseract OCR + poppler-utils (for pdf2image) in the image.

FROM python:3.11-slim

# Install system dependencies:
#   tesseract-ocr  — OCR engine
#   poppler-utils  — needed by pdf2image to convert PDFs
#   libgl1-mesa-glx — needed by some Pillow operations
RUN apt-get update && apt-get install -y \
    tesseract-ocr \
    poppler-utils \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy and install Python dependencies first (better Docker layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Create logs directory
RUN mkdir -p logs

# Expose the API port
EXPOSE 8000

# Run the FastAPI app with uvicorn
# --host 0.0.0.0 makes it accessible from outside the container
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
