# 1️⃣ Use official Python slim image (smaller footprint)
FROM python:3.12-slim

# 2️⃣ Set working directory
WORKDIR /app

# 3️⃣ Install ffmpeg and essential packages in one layer
RUN apt-get update && \
    apt-get install -y --no-install-recommends ffmpeg ca-certificates curl && \
    rm -rf /var/lib/apt/lists/*

# 4️⃣ Copy only requirements first to leverage Docker cache
COPY requirements.txt .

# 5️⃣ Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 6️⃣ Copy the main script
COPY youtube_downloader.py .

# 7️⃣ Default command
CMD ["python", "youtube_downloader.py"]