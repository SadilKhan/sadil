#!/usr/bin/env bash
# Build the site with a pinned Hugo version, so every host builds exactly what was tested locally.
# Render: set the static site's Build Command to `bash build.sh` (Publish Directory stays `public`).
# Keep HUGO_VERSION in sync with netlify.toml.
set -euo pipefail

HUGO_VERSION="${HUGO_VERSION:-0.161.1}"

if command -v hugo >/dev/null 2>&1 && hugo version | grep -q "v${HUGO_VERSION}"; then
  HUGO=hugo
else
  # The theme compiles SCSS, so the "extended" build is required.
  mkdir -p .hugo-bin
  curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz" \
    | tar -xz -C .hugo-bin hugo
  HUGO=./.hugo-bin/hugo
fi

"$HUGO" version
"$HUGO" --environment production --gc --cleanDestinationDir
