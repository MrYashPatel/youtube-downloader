import os
from pathlib import Path
from yt_dlp import YoutubeDL

def get_videos_folder():
    """Return Videos/YouTube path and create if missing."""
    home = Path.home()
    videos_dir = home / "Videos" / "YouTube"
    videos_dir.mkdir(parents=True, exist_ok=True)
    return str(videos_dir)

def choose_quality():
    print("\nChoose quality:")
    print("1. Best video + audio")
    print("2. 1080p (if available)")
    print("3. 720p")
    print("4. 360p")
    print("5. Audio only (mp3)")
    choice = input("Enter choice (1-5): ").strip()

    if choice == "1":
        return "bestvideo+bestaudio/best"
    elif choice == "2":
        return "bestvideo[height<=1080]+bestaudio/best"
    elif choice == "3":
        return "bestvideo[height<=720]+bestaudio/best"
    elif choice == "4":
        return "bestvideo[height<=360]+bestaudio/best"
    elif choice == "5":
        return "bestaudio"
    else:
        print("Invalid choice, using best available.")
        return "bestvideo+bestaudio/best"

def download(url, quality, output_path):
    opts = {
        'format': quality,
        'outtmpl': os.path.join(output_path, '%(title)s.%(ext)s'),
        'progress_hooks': [lambda d: print(f"\rDownloading: {d.get('_percent_str','0%')} Status: {d.get('status','')} ", end='')],
        'noplaylist': False,  # yt-dlp handles playlists automatically
    }
    with YoutubeDL(opts) as ydl:
        ydl.download([url])
    print("\n✅ Download finished.\n")

def main():
    print("=== 🎬 YouTube Downloader ===")
    print("1. Download Single Video")
    print("2. Download Playlist")
    choice = input("Enter choice (1/2): ").strip()
    url = input("Enter YouTube link: ").strip().strip('"').strip("'")
    output_path = get_videos_folder()
    quality = choose_quality()

    if choice == "1":
        download(url, quality, output_path)
    elif choice == "2":
        download(url, quality, output_path)
    else:
        print("❌ Invalid choice")

if __name__ == "__main__":
    main()
