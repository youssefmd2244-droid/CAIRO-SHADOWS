#!/usr/bin/env bash
set -euo pipefail

# Install only the curated upstream agent skill pack; this does not install
# desktop applications, paid plugins, AI models, or GPU drivers.
ROOT="${1:-$PWD}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if ! command -v git >/dev/null 2>&1; then
  echo "git is required" >&2
  exit 1
fi

git clone --depth 1 https://github.com/VisualxIntelligence/motion-tools-and-skills.git "$TMP/motion-tools-and-skills"
SRC="$TMP/motion-tools-and-skills"
DEST="$ROOT/.claude/skills"
mkdir -p "$DEST"

# Keep this focused starter set; add other folders from upstream only when needed.
for skill in cinetic product-launch-motion kinetic-reel kinetic-type-vault animated-diagrams blender-agent-skills blender-art-direction ai-camera-control lower-thirds video-production-skills; do
  if [ -d "$SRC/skills/$skill" ]; then
    rm -rf "$DEST/$skill"
    cp -R "$SRC/skills/$skill" "$DEST/$skill"
  fi
done

# Include the local orchestration skill already tracked in this repository.
echo "Installed selected upstream skills into $DEST"
echo "Review each copied folder's NOTES.md, LICENSE and NOTICE before commercial use."
echo "This script did not install Blender, Natron, EffectCraft, FFmpeg, or commercial plugins."
