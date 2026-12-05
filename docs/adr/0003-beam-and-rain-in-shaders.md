# ADR 0003: The beam, rain and sea light are drawn in shaders

Status: accepted

## Context

The beam has to be visible in the air and in the rain, and has to light
the sea where it falls. Real volumetric light (ray-marching a fog volume
with shadows) looks best but is expensive, and Three.js has no built-in
volumetric lighting. A plain `SpotLight` lights surfaces only: on its own,
the beam would be invisible in the air.

## Decision

Draw the beam in four parts that agree on one set of uniforms (lamp
position, beam direction, half-angle, range):

1. **The shaft**: three nested open cones from the lantern (a bright
   core, the beam itself, a faint halo), with an additive shader. Brightness falls off with distance along the cone and toward
   its edge, which is measured from the view angle against the surface
   normal, so the cone looks like a soft solid shaft from any side rather
   than a hollow shell. A slow noise ripples through it.
   Every `smoothstep` in these shaders is written with its edges in
   order (`1. - smoothstep(a, b, x)` for a falling edge): GLSL leaves
   reversed edges undefined, and SwiftShader, which the screenshot tool
   uses, lit the whole sea with one beacon's pool because of it.
2. **The rain**: several thousand line segments animated entirely in the
   vertex shader (falling and wrapping in a box around the scene), so
   rain costs no JavaScript per frame. Each streak tests itself against the
   beam cone and is drawn many times brighter inside it. This is what makes
   the beam visible *in the rain*.
3. **The sea**: the sea's own shader computes the beam's light on the
   water analytically (the same cone test, in the horizontal plane), plus
   warm pools for beacons and cold ones for flares, so the lit wedge
   matches the gameplay wedge exactly. Flares also have one point light
   per slot (three), made at load: adding lights mid-game would make
   Three.js recompile every material, a visible hitch.
4. **Rocks and ships**: one `SpotLight` aimed along the beam, with
   shadows, lights the meshes with standard materials.

A bloom pass makes the lantern and the brightest part of the shaft glow.

## Consequences

- Cheap enough to run in a software renderer, which matters because the
  screenshot tool renders with SwiftShader.
- The shaft doesn't show shadows of rocks in the air; ray-marched shadows
  are given up.
- The beam's numbers live in one place in JavaScript and are passed to
  every shader, so the parts can't drift apart.
