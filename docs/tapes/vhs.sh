#!/usr/bin/env bash
# Record the VHS tapes one at a time, then convert MP4→GIF.
#
# The tapes are recorded one after another: recorded in parallel, VHS
# drops frames, and a recording comes out at about 60% of the time its
# tape takes, too quick to follow. GIF generation is done separately via
# ffmpeg because VHS's built-in GIF output is unreliable in Docker on
# macOS.
#
# Each tape is recorded on a dark and on a light background: NAME-light is
# NAME.tape with its theme replaced by the one in theme-light.
#
# Usage: vhs.sh [-e KEY=VAL ...] [NAME ...]
#   NAME  a recording: a tape without .tape (demo, ...), or its light one
#         (demo-light, ...); all when none
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VHS_IMAGE="naminator-vhs"
FFMPEG_IMAGE="jrottenberg/ffmpeg:7-alpine"

docker_flags=()
names=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    -e)
      docker_flags+=("$1" "$2")
      shift 2
      ;;
    *)
      if [[ ! -f "$SCRIPT_DIR/${1%-light}.tape" ]]; then
        echo "No tape for $1 (looked for $SCRIPT_DIR/${1%-light}.tape)" >&2
        exit 2
      fi
      names+=("$1")
      shift
      ;;
  esac
done

if [[ ${#names[@]} -eq 0 ]]; then
  for tape in "$SCRIPT_DIR"/*.tape; do
    name="$(basename "$tape" .tape)"
    names+=("$name" "$name-light")
  done
fi

# The tape of a light recording, written for as long as it is recorded
light_tape="$SCRIPT_DIR/.light.tape"
trap 'rm -f "$light_tape"' EXIT

# Build the image with tree, and python3 for mock-exiftool, installed (cached after the first build)
docker build -q -t "$VHS_IMAGE" "$SCRIPT_DIR"

echo "Recording ${#names[@]} tapes ..."

failures=0
for name in "${names[@]}"; do
  tape="$name.tape"
  if [[ "$name" == *-light ]]; then
    tape="$(basename "$light_tape")"
    sed -e "/^Set Theme /{r $SCRIPT_DIR/theme-light
d;}" -e "s/^Output .*/Output $name.mp4/" "$SCRIPT_DIR/${name%-light}.tape" > "$light_tape"
  fi
  echo "  ▶ $name"
  if docker run --rm \
    --memory=2g --cpus=2 \
    -v "$SCRIPT_DIR":/data \
    -w /data \
    ${docker_flags[@]+"${docker_flags[@]}"} \
    "$VHS_IMAGE" "$tape"; then
    echo "  ✓ $name"
  else
    echo "  ✗ $name"
    failures=$((failures + 1))
  fi
done

if [[ $failures -gt 0 ]]; then
  echo "ERROR: $failures tape(s) failed" >&2
  exit 1
fi

# Re-generate GIFs from MP4 sequentially
echo "Converting MP4 → GIF ..."
for name in "${names[@]}"; do
  mp4="$SCRIPT_DIR/$name.mp4"
  if [[ -f "$mp4" && "$(stat -f%z "$mp4" 2>/dev/null || stat -c%s "$mp4")" -gt 0 ]]; then
    echo "  ▶ $name.gif"
    docker run --rm -v "$SCRIPT_DIR":/data -w /data "$FFMPEG_IMAGE" \
      -y -i "$name.mp4" \
      -vf "fps=10,scale=1200:-1:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=256[p];[s1][p]paletteuse=dither=sierra2_4a" \
      "$name.gif" > /dev/null 2>&1
    echo "  ✓ $name.gif"
  fi
done

echo "${#names[@]} tape(s) recorded."
