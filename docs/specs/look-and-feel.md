# Spec: Look and feel

Status: implemented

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
- The player can turn the view round the island in **90° steps**, with Q
  and E, so the island can be seen from all four sides. There's no drag
  or free tilt. The camera eases round over about a second rather than
  jumping, and the drift goes on on top. Aiming isn't affected: the beam
  follows the point on the sea under the cursor from any side. (Free
  orbit, tilt and zoom were built for one round of review, then set aside
  for these steps.)
- The **mouse wheel zooms** between 52 and 175 units from the island (the
  starting view is 142, and shows the whole reef field). Zooming in also
  brings the view down, from 38° to 16° above the sea, and raises it to
  look at the tower's upper half, so the closest view sees the lamp and
  the beam crossing the rain against the sky, like the `beam` shot. This
  is the reason to allow it: that is where the beam in the rain looks
  best. Close in, much of the reef field is out of view, which is the
  player's trade. The camera eases to the distance it's given.
- On touch, a pinch zooms and a two-finger twist turns the view by the
  same 90° steps ([touch.md](touch.md)).
- For screenshots, `?turn=<degrees>` sets the view's bearing directly
  (35 is the starting view), and `?zoom=<distance>` its distance.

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
  red-and-white lifeboat on its platform and a red flag. Seven cards now
  share the build bar (flare, build ×3, upgrade, repair, demolish), so
  cards are narrower and their lines shorter. The Flare card comes first,
  and shows its charges ("2 of 3 ready") or, with none left, the time to
  the next one.
- A flare is a cold white star that bursts high over the sea and sinks
  slowly, flickering, with a pale halo, lighting a round white pool on
  the water and catching the foam. It's the one cold light the keeper
  makes, so it can't be mistaken for a beacon's warm fire, and dimmer
  than the beam's wedge, which stays the main image. While the Flare
  card is picked, the range ring follows the cursor on the sea.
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
- On a small screen (a phone held sideways) the corners shrink, the cards
  share the width and drop their descriptions, and the help is hidden;
  see [touch.md](touch.md), The small-screen layout.

## Sound

Made in the browser, with no audio files: rain as filtered noise, wind as
a slow swell of low noise, and thunder as a low rumble after each flash.
Generating it keeps the game a single file.
