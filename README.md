# Orbit
A beginner-friendly Linux dashboard for viewing network traffic, following connections and recovering images from HTTP packet captures.

## Install on Ubuntu or Debian desktop
With Git installed, paste this line into Terminal. When prompted, paste the HTTPS address of this GitHub repository (the address from **Code → HTTPS**).

```bash
read -rp "Orbit GitHub URL: " repo && git clone -- "$repo" "$HOME/orbit" && bash "$HOME/orbit/install.sh"
```

If Terminal says Git is missing, run `sudo apt update && sudo apt install git` first. If you already cloned or extracted Orbit, open Terminal in the folder containing `main.py` and run **`bash install.sh`**. The installer needs internet access, and may ask for your Linux password to install missing system packages. Run it as your regular desktop user.

Open **Applications → Orbit**, or run `~/.local/bin/orbit`. Keep the project folder in place. To update a cloned copy, run `git pull --ff-only && bash install.sh` from that folder.

## First test: three pictures, no adapter required
Choose Capture options → Recover HTTP images. Leave Use TLS key log unchecked. Choose Open capture → examples → Orbit-Three-Pictures.pcap. Wait for complete, then View recovered images. Look for planet.png, rocket.png and star.png.

## Optional live demonstration
On Ubuntu/Debian, if you want live capture, allow non-root capture when the tshark installer asks. If you skipped the prompt, run sudo dpkg-reconfigure wireshark-common and choose Yes. Then run:
```sh
sudo usermod -aG wireshark "$USER"
```
Sign out of Linux completely and sign back in. Run dumpcap -D and look for lo. In Orbit select lo (loopback), turn on Recover HTTP images, Start live, Send a demo picture, wait two seconds, Stop session, then View recovered images → orbit.png. The simulated Run demo button has no image traffic.

Windows Defender history and Windows download-origin records are Windows-only. The packet dashboard, saved capture reader, image gallery and conversation reports use TShark and Qt on Linux.
