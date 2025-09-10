@echo off
SETLOCAL

:: 1️⃣ Check if Docker is installed
where docker >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo Docker not found. Installing Docker Desktop...
    echo Please download and install Docker Desktop from:
    echo https://www.docker.com/products/docker-desktop/
    pause
    exit /b 1
) ELSE (
    echo Docker is installed.
)

:: 2️⃣ Pull Docker image from Docker Hub
echo Pulling image iyashpatel/youtube-downloader:latest...
docker pull iyashpatel/youtube-downloader:latest

:: 3️⃣ Set Videos path
SET VIDEOS=%USERPROFILE%\Videos

:: 4️⃣ Run container interactively
echo Running YouTube Downloader...
docker run -it --rm -v "%VIDEOS%:/root/Videos" iyashpatel/youtube-downloader:latest

ENDLOCAL
pause