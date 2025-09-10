# YouTube Downloader (Dockerized)

This project allows you to download YouTube videos or playlists using a **Dockerized Python script** with `yt-dlp`. It works on **Windows, Linux, and macOS**.

You can use the provided **Windows batch script** (`run_downloader.bat`) or **Linux/macOS shell script** (`run_downloader.sh`) to automatically:

1. Check if Docker is installed (and prompt installation if needed)
2. Pull the Docker image from Docker Hub: `iyashpatel/youtube-downloader:latest`
3. Run the interactive YouTube downloader
4. Save downloads to your **Videos/YouTube** folder

---

## 📁 Files

| File                    | Description                                                                                |
| ----------------------- | ------------------------------------------------------------------------------------------ |
| `run_downloader.bat`    | Windows batch script to install Docker (if needed), pull the image, and run the downloader |
| `run_downloader.sh`     | Linux/macOS shell script to do the same                                                    |
| `youtube_downloader.py` | Python script inside Docker image for interactive video/playlist downloading               |
| `requirements.txt`      | Python dependencies (`yt-dlp`)                                                             |
| `Dockerfile`            | Dockerfile to build the downloader image                                                   |

---

## ⚙️ Usage

### Windows

1. Ensure you have **Windows PowerShell**.
2. Double-click `run_downloader.bat` **or** run in PowerShell:

```powershell
run_downloader.bat
```

3. If Docker is not installed, the script will prompt you to download **Docker Desktop** from [Docker Hub](https://www.docker.com/products/docker-desktop/).

4. The script will pull the Docker image and run the downloader.

5. Follow the interactive menu to:

   * Choose **Video** or **Playlist**
   * Enter the **YouTube link**
   * Select **Quality** (Best, 1080p, 720p, 360p, Audio Only)

6. Videos are saved to:

```
C:\Users\<YourUsername>\Videos\YouTube
```

---

### Linux / macOS

1. Open a terminal.
2. Make the shell script executable (if not already):

```bash
chmod +x run_downloader.sh
```

3. Run the script:

```bash
./run_downloader.sh
```

4. The script will:

   * Install Docker (if missing)
   * Pull the Docker image `iyashpatel/youtube-downloader:latest`
   * Run the interactive downloader

5. Follow the interactive menu as in Windows.

6. Videos are saved to:

```
~/Videos/YouTube
```

---

## ⚡ Notes

* **Docker is required** to run the downloader.
* The scripts automatically pull the latest image from Docker Hub, so no manual build is needed.
* `yt-dlp` handles YouTube videos, playlists, shorts, and audio downloads.
* Make sure your YouTube links are **in quotes** in PowerShell if they contain special characters (`&`, `?`, etc.).

---

## 🏆 Example Flow

1. Run the script:

```
$ ./run_downloader.sh
```

2. Menu prompts:

```
=== 🎬 YouTube Downloader ===
1. Download Single Video
2. Download Playlist
Enter choice (1/2):
```

3. Enter YouTube link:

```
Enter YouTube link: "https://www.youtube.com/playlist?list=PLxxxx"
```

4. Choose quality:

```
Choose quality:
1. Best video + audio
2. 1080p
3. 720p
4. 360p
5. Audio only (mp3)
Enter choice (1-5):
```

5. Download progress is shown in terminal.
6. Video/playlist is saved to **Videos/YouTube**.

---

This README.md can be included in your project so users have **step-by-step instructions** for using the batch and shell scripts with the Dockerized downloader.

---