#!/bin/sh
# Wraps index.html (written as an artifact body) in a full HTML document for static hosting.
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">\n<style>html,body{margin:0}img{max-width:100%%}</style>\n</head>\n<body>\n'
  cat index.html
  printf '\n</body>\n</html>\n'
} > dist/index.html
cp help.html dist/help.html
mkdir -p dist/examples && cp examples/bear/bruno-hello.mp4 examples/bear/bear-full.png examples/lab/cutout-green.png examples/bear/forest-16x9.png examples/lab/bg-cabin-16x9.png dist/examples/ 2>/dev/null || true
echo "built dist/index.html"
