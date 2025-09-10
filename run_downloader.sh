#!/bin/bash
set -e

echo "=== 🚀 YouTube Downloader (Dockerized) ==="

# 1️⃣ Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker not found."

    # Linux: Try to install Docker
    if [ -f /etc/debian_version ]; then
        echo "🔄 Installing Docker on Ubuntu/Debian..."
        sudo apt-get update
        sudo apt-get install -y ca-certificates curl gnupg lsb-release

        # Add Docker GPG key
        sudo mkdir -p /etc/apt/keyrings
        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
        sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

        # Add Docker repository
        echo \
        "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
        https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
        sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

        sudo apt-get update
        sudo apt-get install -y docker-ce docker-ce-cli containerd.io

        echo "✅ Docker installed successfully."
    else
        echo "⚠️ Please install Docker manually (https://docs.docker.com/get-docker/)"
        exit 1
    fi
else
    echo "✅ Docker is installed."
fi

# 2️⃣ Pull the latest Docker image
echo
echo "🔄 Pulling latest Docker image: iyashpatel/youtube-downloader:latest ..."
docker pull iyashpatel/youtube-downloader:latest

# 3️⃣ Ensure YouTube folder exists in ~/Videos
VIDEOS_DIR="$HOME/Videos/YouTube"
if [ ! -d "$VIDEOS_DIR" ]; then
    echo "📂 Creating YouTube folder at $VIDEOS_DIR"
    mkdir -p "$VIDEOS_DIR"
else
    echo "📂 YouTube folder already exists at $VIDEOS_DIR"
fi

# 4️⃣ Run the container interactively
echo
echo "▶️ Running YouTube Downloader..."
docker run -it --rm -v "$VIDEOS_DIR:/root/Videos/YouTube" iyashpatel/youtube-downloader:latest

echo
echo "✅ All downloads saved in: $VIDEOS_DIR"