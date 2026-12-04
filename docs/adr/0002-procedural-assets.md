# ADR 0002: Every asset is generated in code

Status: proposed

## Context

The game must stay one file with no other dependencies, but it must look
striking: real rocks, a detailed sea, a lighthouse, ships. Models and
textures would be separate files, or large base64 blobs in the HTML.

## Decision

Generate everything at load time:

- **Rocks** from a subdivided icosahedron (detail 4, about 2,500
  triangles, for reefs and pads; detail 5 for the island's boulders;
  detail 6, about 40,000, for the island itself, the one rock seen up
  close) whose vertices are pushed out by
  layered 3D simplex noise: a broad shape, ridged noise for sharp crests,
  and fine detail, then flattened at the base and, for the island, at the
  summit. Vertices are merged before displacing so the surface has no
  cracks, and normals are smooth. Colour is per vertex, from height, slope
  and noise. Each rock gets its own seed, so no two are alike.
- **The sea** as a vertex-displaced plane in a custom shader (see
  ADR 0003), with the same wave function in JavaScript so ships ride it.
- **Lighthouse, ships, structures, harbour** from Three.js primitives
  (cylinders, lathes, boxes, extruded shapes), with standard materials.
- **Sound** from WebAudio noise and filters.
- **Reef layout** from a seeded random generator, with a fixed seed, so
  every night has the same reefs and the player can learn them. A fixed
  map also makes screenshots comparable from one change to the next.

## Consequences

- No asset files and no loading screen beyond the CDN.
- The rocks cost a little start-up time to build (well under a second).
- Detail is limited to what code can model: no hand-made ship models.
