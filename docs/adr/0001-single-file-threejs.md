# ADR 0001: One HTML file, Three.js from a CDN

Status: proposed

## Context

The game must be one file, `game/index.html`, with no build step and no
other dependencies. It's a 3D scene with custom shaders, shadows and
post-processing (bloom), which is a lot to write on raw WebGL.

## Decision

- Three.js **0.187.0**, the latest release (30 October 2026), loaded
  from jsDelivr through an import map: `three` for the core and
  `three/addons/` for `EffectComposer`, `UnrealBloomPass`, `OutputPass`
  and `BufferGeometryUtils`. The version is pinned so a new release can't
  change the game under us; moving to a new one is a deliberate change,
  checked with screenshots and `?selftest`.
- Moving from 0.170.0 to 0.187.0 changed two things in the code:
  `THREE.Clock` is deprecated, so the main loop uses `THREE.Timer`, fed
  the frame's timestamp; and `PCFSoftShadowMap` was removed, so shadows
  use `PCFShadowMap`, which looked the same in the screenshots.
- All game code is one `<script type="module">` in the file, with CSS and
  HTML for the interface in the same file.
- The code is organised in sections in the file (noise, sea, rocks,
  island, lighthouse, beam and rain, ships, structures, game rules,
  interface, sound, main loop), each a set of plain functions and objects.
  No classes hierarchy or framework: one file reads best top to bottom.

## Consequences

- Opening the file in a browser runs the game; nothing to install.
- The game needs the network on first load, for the CDN.
- One long file: the sections and their headings are what keep it
  navigable.
