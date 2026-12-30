#!/bin/sh
# Export the Blood site to static HTML in public/ for Vercel.
# Vercel has no Blood toolchain, so the generated HTML is committed and
# served as-is. The server on $PORT must be running (./personal-site).
set -eu
PORT=${PORT:-8000}
BASE=http://localhost:$PORT
cd "$(dirname "$0")/.."
mkdir -p public/p
curl -fsS "$BASE/" -o public/index.html
curl -fsS "$BASE/nope" -o public/404.html
for slug in $(grep -o 'slug: "[^"]*"' main.blood | cut -d'"' -f2); do
  mkdir -p "public/p/$slug"
  curl -fsS "$BASE/p/$slug" -o "public/p/$slug/index.html"
done
cp avatar.jpg public/avatar.jpg
echo "exported static site to public/"
