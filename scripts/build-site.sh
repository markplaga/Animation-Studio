#!/bin/sh
# Wraps index.html (written as an artifact body) in a full HTML document for static hosting.
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">\n<style>html,body{margin:0}img{max-width:100%%}</style>\n<title>Animation Studio</title>\n<link rel="manifest" href="manifest.webmanifest">\n<meta name="theme-color" content="#141317">\n<link rel="icon" type="image/png" sizes="32x32" href="icons/favicon-32.png">\n<link rel="icon" type="image/png" sizes="192x192" href="icons/icon-192.png">\n<link rel="apple-touch-icon" href="icons/apple-touch-icon.png">\n<meta name="mobile-web-app-capable" content="yes">\n<meta name="apple-mobile-web-app-capable" content="yes">\n<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">\n<meta name="apple-mobile-web-app-title" content="Anim Studio">\n</head>\n<body>\n'
  cat index.html
  printf '\n</body>\n</html>\n'
} > dist/index.html
cp help.html dist/help.html
cp manifest.webmanifest sw.js dist/
mkdir -p dist/icons && cp icons/*.png dist/icons/
cp settings-hub-loader.js dist/settings-hub-loader.js
mkdir -p dist/examples/builtin && cp examples/builtin/* dist/examples/builtin/
cp examples/bear/bruno-hello.mp4 dist/examples/ 2>/dev/null || true
# Version stamp: every publish gets a new service-worker cache name, so installed copies refresh their offline files.
VERSION="${GITHUB_SHA:-$(git rev-parse HEAD 2>/dev/null || date +%s)}"; VERSION=$(printf %s "$VERSION" | cut -c1-7)
BUILT=$(date -u +%Y-%m-%d)
sed -i "s/const CACHE = 'animstudio-v1';/const CACHE = 'animstudio-$VERSION';/" dist/sw.js
sed -i "s#</head>#<meta name=\"app-version\" content=\"$VERSION $BUILT\">\n</head>#" dist/index.html
echo "built dist/index.html (version $VERSION, $BUILT)"
