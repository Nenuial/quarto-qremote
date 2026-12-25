#!/bin/sh
# Renders social-preview.html to social-preview.png (2400 x 1260) with Google Chrome on macOS.
# Then upload the PNG by hand: GitHub repository > Settings > General > Social preview (max. 1 MB).
set -e
cd "$(dirname "$0")"
"${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}" --headless=new --disable-gpu \
  --hide-scrollbars --allow-file-access-from-files --force-device-scale-factor=2 --window-size=1200,630 \
  --user-data-dir="$(mktemp -d)" --screenshot="$PWD/social-preview.png" "file://$PWD/social-preview.html"
# Lossless recompression, to stay well under 1 MB (needs Pillow)
python3 -c "from PIL import Image; Image.open('social-preview.png').convert('RGB').save('social-preview.png', optimize=True)" || true
