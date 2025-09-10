@echo off
SETLOCAL ENABLEDELAYEDEXPANSION

echo === 🚀 YouTube Downloader (Dockerized) ===

:: 1️⃣ Check if Docker is installed
where docker >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo ❌ Docker not found!
    echo Please install Docker Desktop manually from: https://www.docker.com/products/docker-desktop/
    pause
    exit /b 1
) ELSE (
    echo ✅ Docker is installed.
)

:: 2️⃣ Pull the latest Docker image
echo.
echo 🔄 Pulling latest Docker image: iyashpatel/youtube-downloader:latest ...
docker pull iyashpatel/youtube-downloader:latest

:: 3️⃣ Ensure YouTube folder exists inside Videos
SET VIDEOS=%USERPROFILE%\Videos
SET YT_FOLDER=%VIDEOS%\YouTube

IF NOT EXIST "%YT_FOLDER%" (
    echo 📂 Creating YouTube folder at "%YT_FOLDER%"
    mkdir "%YT_FOLDER%"
) ELSE (
    echo 📂 YouTube folder already exists at "%YT_FOLDER%"
)

:: 4️⃣ Run the container interactively
echo.
echo ▶️ Running YouTube Downloader...
docker run -it --rm -v "%YT_FOLDER%:/root/Videos/YouTube" iyashpatel/youtube-downloader:latest

echo.
echo ✅ All downloads saved in: %YT_FOLDER%
pause
ENDLOCAL