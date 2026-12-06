# ADR 0005: Publish the game on GitHub Pages

Status: accepted

## Context

The game should be playable from a link, without cloning the repo. It is
one static file, `game/index.html`, that loads everything else from CDNs
(ADR 0001), so any static host will do. The repo is public on GitHub.

## Decision

- GitHub Pages, deployed by the workflow `.github/workflows/pages.yml`
  on every push to `main` that touches `game/`, or by hand from the
  Actions tab.
- The workflow publishes the `game/` folder as the site's root, so
  <https://crazzybot.github.io/tidekeeper/> opens the game itself, with
  no redirect page and no copy of the file elsewhere in the repo.
- The repo's Pages source is set to "GitHub Actions".

## Consequences

- The published game is always `main`; a branch is played locally.
- Debug parameters work on the site too, e.g. `?play` or `?selftest`.
- The specs and ADRs are not on the site; they stay on GitHub.
- If the game ever loads a file next to it, that file must live in
  `game/` to be published.
