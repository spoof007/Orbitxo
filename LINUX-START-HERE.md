# Orbit on Ubuntu or Debian desktop
Extract the archive into your home folder, then open a terminal in the extracted orbit folder.

Install the desktop libraries and packet reader:
```sh
sudo apt update
sudo apt install python3-venv tshark libxcb-cursor0 libxkbcommon-x11-0 libegl1 libgl1 libxcb-icccm4 libxcb-keysyms1 libxcb-shape0 libxcb-xinerama0
bash start-linux.sh
```
The first launch downloads the pinned Python packages to a private environment. Use the same launch command next time. Use a normal desktop login; do not run the dashboard with sudo.

## First test: three pictures, no adapter required
Choose Capture options → Recover HTTP images. Leave Use TLS key log unchecked. Choose Open capture → examples → Orbit-Three-Pictures.pcap. Wait for complete, then View recovered images. Look for planet.png, rocket.png and star.png.

## Optional live demonstration
On Ubuntu/Debian, if you want live capture, allow non-root capture when the tshark installer asks. If you skipped the prompt, run sudo dpkg-reconfigure wireshark-common and choose Yes. Then run:
```sh
sudo usermod -aG wireshark "$USER"
```
Sign out of Linux completely and sign back in. Run dumpcap -D and look for lo. In Orbit select lo (loopback), turn on Recover HTTP images, Start live, Send a demo picture, wait two seconds, Stop session, then View recovered images → orbit.png. The simulated Run demo button has no image traffic.

Windows Defender history and Windows download-origin records are Windows-only. The packet dashboard, saved capture reader, image gallery and conversation reports use TShark and Qt on Linux.
