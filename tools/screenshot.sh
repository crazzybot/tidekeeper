#!/bin/sh
# Screenshots the game in headless Chrome, so the agent can see what it
# changed. Usage: sh tools/screenshot.sh [name] [query] [size]
#   name   the PNG's name in .shots/ (default: game)
#   query  added to the game's URL, for example "?play"
#   size   the window as width,height (default 1600,1000); a phone held
#          sideways is about 844,390. Add "&touch" to the query for its layout.
# The game runs for a few seconds first, so the scene has settled.
cd "$(dirname "$0")/.." || exit 1
mkdir -p .shots
out="$PWD/.shots/${1:-game}.png"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu-sandbox --use-angle=swiftshader \
  --enable-unsafe-swiftshader --hide-scrollbars --mute-audio \
  --window-size=${3:-1600,1000} --virtual-time-budget=6000 \
  --user-data-dir="$(mktemp -d)" \
  --screenshot="$out" "file://$PWD/game/index.html${2:-}" 2>/dev/null
test -s "$out" && echo "$out"
