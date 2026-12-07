# Tidekeeper

A 3D isometric browser game, built spec-first. Specs go in `docs/specs/`,
decisions in `docs/adr/` (copy `0000-template.md`), each with a
`Status:` line. The game goes in `game/`: one file, `game/index.html`, with Three.js
loaded from a CDN through an import map. No build step, no other
dependencies. To see the game after a visual change, run
`sh tools/screenshot.sh [name] [query] [size]` and read the PNG it prints.
Every decision is made in the specs and ADRs: questions that come up
while implementing go on the spec's passage in Folio.

A spec's `Status:` is one of:

- `draft`: still being written or reviewed.
- `accepted`: agreed, but the code does not fully match it yet.
- `implemented`: the code matches the spec as it reads now.

A spec with unanswered questions or decisions stays `draft`.

The status describes the spec as it stands. Changing an implemented
spec sets it back to `draft` while the change is worked out, then
`accepted`, then `implemented` once the code catches up.
