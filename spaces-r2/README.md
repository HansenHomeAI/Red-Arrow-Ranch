# Red Arrow Ranch on spcprt.com: rename-proof R2 page (not published)

The customer link https://spcprt.com/spaces/red-arrow-ranch-7lyy is an HTML file in R2
(`spaces-viewers/models/red-arrow-ranch-7lyy/index.html`), byte-identical to this repo's
`main:index.html` as of Dec 8 2026. It loaded its icons and tap-dot photos from
raw.githubusercontent.com/<old-owner>/..., which breaks when the GitHub account is renamed.

`red-arrow-ranch-7lyy/index.html` is that page with only two changes:
- icons -> `/assets/shared-icons/...` (served by spcprt.com itself once v0-spaceport-website
  branch `agent-12082026-rename-v0-spaceport-website` is merged and deployed)
- tap-dot photo base -> `/spaces/red-arrow-ranch-7lyy/tapdots` (the 44 photos from
  `3D Model Folders/`, uploaded next to the page by `publish.sh`)

Publish (needs Gabriel's go, wrangler logged in): `./publish.sh`. It uploads the photos
first, then the page. Rollback: `~/migration-work/sweep-dec8/r2-backup/red-arrow-ranch-7lyy.html`
on Pluto is the pre-change page.
