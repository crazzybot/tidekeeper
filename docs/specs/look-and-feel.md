# Spec: Look and feel

Status: draft

How Tidekeeper looks and sounds. The rules are in
[gameplay.md](gameplay.md); how the beam and rain are drawn is in
[ADR 0003](../adr/0003-beam-and-rain-in-shaders.md).

## Direction

A storm at night, lit almost only by the lighthouse. The palette is
near-black blue-green, with two warm lights: the beam's pale gold and the
fires of beacons and harbour windows. Everything the player needs is
picked out by light against dark, so the beam is both the main control
and the main image. The reference is a film still, not a board game: few
colours, deep shadows, one strong light source.

## Camera

- A high three-quarter view from the south-east, about 38° above the sea,
  with a narrow 34° field of view. The narrow lens flattens the view
  toward isometric, so the whole reef field fits and distances read
  clearly, while still keeping depth and perspective in the rain.
- The camera is never quite still: it drifts slowly on a small orbit (±6°)
  and breathes in and out, like a hand-held shot from a boat. The drift is
  slow enough that aiming doesn't suffer.
- The title screen is a low, slow orbit around the lighthouse, close to
  the sea, with the beam sweeping by itself. When the game starts, the
  camera rises and pulls back into the play view over 3 seconds.
- A wreck shakes the camera briefly; thunder shakes it less.
- The player can orbit and zoom. The mouse wheel zooms between 62 and
  175 units from the island (the starting view is 142). Dragging with the
  right button turns the view, and tilts it between 22° and 62° above the
  sea; Q and E turn it by 30°. A right click without a drag still cancels
  building. The camera eases to where it's put rather than jumping, and
  the drift goes on on top, so it keeps its hand-held feel. Closer in, the
  view looks higher, up to the lighthouse's mid-height, so the tower and
  beam stay in frame. Aiming isn't affected: the beam follows the point on
  the sea under the cursor from any view. The low views are where the
  beam in the rain looks best, which is the reason to allow them.
- For screenshots, `?zoom=<distance>` and `?turn=<degrees>` set the view
  directly.

## The sea

- A large sea surface moving with several layered waves, rolling in from
  the storm's direction. Ships ride the same waves: they rise, fall,
  pitch and roll with the water under them.
- Dark, with a cold sky reflection at grazing angles, and white foam on
  wave crests, around the island's shore and around every reef, so reefs
  show as pale rings in the beam and are hard to see outside it.
- Where the beam falls, the sea lights up in a long gold wedge with
  glints on the waves. Beacons light warm pools.
- Breakwaters flatten the waves and foam around them, so their effect is
  visible.

## Rocks

- The island and the reefs are real-looking rocks: dense meshes shaped by
  layered 3D noise, with ridges, overhangs and flat ledges, not spheres or
  boxes. Each rock is different.
- Colour follows height and slope: black and wet at the waterline,
  grey-brown basalt above, dark moss on flat tops.
- The island is a high main rock with a flattened summit for the
  lighthouse, and smaller rocks around it.

## The lighthouse and its beam

- A white tower with red bands, a gallery, a glass lantern room that glows
  gold, and a dark cap.
- The beam is a long visible cone of light, brightest at the lantern and
  fading with distance, with soft edges, tilted slightly down so it skims
  the sea.
- Rain is visible everywhere as faint streaks, and **brightly inside the
  beam**: the drops that cross the beam light up, so the beam reads as a
  shaft of light in falling rain.
- The beam lights the rocks and ships it falls on, and casts their shadows.
- A bright glow and bloom around the lantern.

## Weather

- Rain blows across the whole scene, slanted by the wind.
- Lightning every 6 to 16 seconds: the sky flashes, the scene lights up
  cold blue-white for a moment, and thunder follows a moment later.
- Fog thickens with distance, so ships come out of the dark.
- A heavy sky with slow-moving clouds.

## Ships and structures

- Ships are small sailing ships with a dark hull, a mast and a pale sail,
  and a warm lantern so they can be seen in the dark before the beam finds
  them.
- A wreck: the ship lurches, rolls over and sinks, debris spreads on the
  water.
- A saved ship sails into the harbour and fades out at the pier.
- A beacon is a stone pillar with a fire on top; a buoy is a red-and-white
  float with a blinking green light; a breakwater is an arc of heavy
  concrete blocks.
- An upgraded structure gets a gold ring round its pad, and shows its new
  effect: the watchfire has a wider crown and a taller, brighter fire; the
  bell buoy carries a bronze bell on a frame; the lifeboat station has a
  red-and-white lifeboat on its platform and a red flag. Six cards now
  share the build bar (build ×3, upgrade, repair, demolish), so cards are
  narrower and their lines shorter.
- Pads are flat stone platforms with a faint ring, which glows when a
  structure is picked to build.

## Interface

- Minimal: a few lines of type in the corners, and a build bar at the
  bottom. Serif type (Cormorant Garamond, falling back to Georgia) in a pale
  warm white, small caps for labels: the feel of a keeper's logbook rather
  than a game HUD.
- Top left: time to dawn, harbour integrity as a thin bar, ships saved
  and wrecked. Top right: supplies.
- Bottom centre: the three structures as cards with their key, name and
  cost; cards you can't afford are dimmed.
- Events float as short lines of text over the scene where they happen
  ("+2 supplies", "Wrecked").
- The title screen: the game's name in wide-spaced capitals over the
  storm, one line of premise, and "click to light the lamp".

## Sound

Made in the browser, with no audio files: rain as filtered noise, wind as
a slow swell of low noise, and thunder as a low rumble after each flash.
Generating it keeps the game a single file.
