#!/usr/bin/env bash
# Install Orbit from an extracted release or Git checkout; keep the folder after setup.
set -euo pipefail
cd -- "$(dirname -- "$0")"
project_dir=$(pwd -P)
if (( EUID == 0 )); then echo "Run bash install.sh as your desktop user, without sudo." >&2; exit 1; fi
[[ -f main.py && -f requirements.txt && -f start-linux.sh ]] || { echo "Put install.sh next to main.py in your Orbit folder." >&2; exit 1; }
command -v apt-get >/dev/null || { echo "This installer requires Ubuntu or Debian with apt-get." >&2; exit 1; }
packages=(python3-venv tshark libxcb-cursor0 libxkbcommon-x11-0 libegl1 libgl1 libxcb-icccm4 libxcb-keysyms1 libxcb-shape0 libxcb-xinerama0)
missing=()
for pkg in "${packages[@]}"; do
  if [[ $(dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null || true) != 'install ok installed' ]]; then missing+=("$pkg"); fi
done
if (( ${#missing[@]} )); then sudo apt-get update; sudo apt-get install -y "${missing[@]}"; fi
python3 -m venv .venv-linux
.venv-linux/bin/python -m pip install -r requirements.txt
cp requirements.txt .venv-linux/orbit-requirements
# The desktop entry uses a static command. The private launcher quotes the checkout path.
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications"
launcher="$HOME/.local/bin/orbit"
if [[ -e "$launcher" || -L "$launcher" ]]; then
  grep -Fxq '# Orbit desktop launcher' "$launcher" || { echo "Existing $launcher is not an Orbit launcher; leaving it unchanged." >&2; exit 1; }
fi
printf '#!/usr/bin/env bash\n# Orbit desktop launcher\nexec bash %q\n' "$project_dir/start-linux.sh" > "$launcher"
chmod 755 "$launcher"
cat > "$HOME/.local/share/applications/orbit-network-analyzer.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Orbit
Comment=Explore network packets and saved captures
Exec=/bin/sh -c "cd && exec ./.local/bin/orbit"
Icon=network-workgroup
Categories=Network;Education;
Terminal=false
DESKTOP
echo 'Installed. Open Orbit from Applications, or run ~/.local/bin/orbit.'
