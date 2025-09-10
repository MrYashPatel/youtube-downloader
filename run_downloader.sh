#!/bin/bash
set -e

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# 1️⃣ Install Docker if missing
if ! command_exists docker; then
    echo "Docker not found. Installing Docker..."

    # Linux (Debian/Ubuntu)
    if [ -f /etc/debian_version ]; then
        sudo apt-get update
        sudo apt-get install -y ca-certificates curl gnupg lsb-release
        curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
        echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] \
        https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
        sudo apt-get update
        sudo apt-get install -y docker-ce docker-ce-cli containerd.io
    fi

    # macOS (using brew)
    if command_exists brew; then
        brew install --cask docker
        echo "Please start Docker Desktop manually."
    fi
fi

# 2️⃣ Pull Docker image from Docker Hub
echo "Pulling image iyashpatel/youtube-downloader:latest..."
docker pull iyashpatel/youtube-downloader:latest

# 3️⃣ Ensure Videos folder exists
VIDEOS_DIR="$HOME/Videos"
mkdir -p "$VIDEOS_DIR"

# 4️⃣ Run Docker container interactively
echo "Running YouTube Downloader..."
docker run -it --rm -v "$VIDEOS_DIR:/root/Videos" iyashpatel/youtube-downloader:latest
