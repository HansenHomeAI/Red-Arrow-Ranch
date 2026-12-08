#!/bin/sh
# Upload the rename-proof Red Arrow Ranch space to R2. NOT run by the migration lane.
# Object keys keep the per-segment URL encoding the page requests (the spaces-viewer worker
# looks up R2 with the still-encoded URL path), e.g. tapdots/Chicken%20Coop/1.jpg.
set -eu
here=$(cd "$(dirname "$0")" && pwd); repo=$(dirname "$here"); slug=red-arrow-ranch-7lyy
curl -sf -o /dev/null https://spcprt.com/assets/shared-icons/FigmaSVGButtons/NorthOutline.svg \
  || { echo "spcprt.com does not serve /assets/shared-icons yet: merge + deploy v0-spaceport-website first"; exit 1; }
cd "$repo/3D Model Folders"
find . -type f ! -name '.*' | sed 's#^\./##' | while IFS= read -r f; do
  key=$(python3 -c 'import sys,urllib.parse; print("/".join(urllib.parse.quote(s, safe="") for s in sys.argv[1].split("/")))' "$f")
  npx wrangler r2 object put "spaces-viewers/models/$slug/tapdots/$key" --remote --file "$f" --content-type image/jpeg
done
npx wrangler r2 object put "spaces-viewers/models/$slug/index.html" --remote \
  --file "$here/$slug/index.html" --content-type "text/html; charset=utf-8"
