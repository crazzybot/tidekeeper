# ADR 0004: Ships steer with sight and steering forces

Status: accepted

## Context

The game's whole idea is that light lets ships see. Ships need a way to
move that makes the difference between lit and dark obvious, that the
player can predict, and that is cheap enough for 20 ships at once.

## Decision

Each ship has a **sight** value: 1 while it's lit (by the beam or a
beacon), falling to 0 over 4 seconds after.

Each frame, a ship adds up steering forces and turns toward their sum, at
most 50° a second (a ship can't turn on the spot):

- **Goal**: always toward the harbour mouth.
- **Avoidance**: for every obstacle (reef, pad or island) within 14 units
  ahead, a push away from it and to the side, stronger the closer it is.
  Each push is weighted by whether the ship can see that obstacle: the
  island always (the lighthouse marks it), a reef marked by a buoy
  always, any reef within 0.5 units of the hull (the lookout), and every
  other reef only as much as the ship's sight.
- **Current**: added to the ship's velocity, not its heading, so the storm
  drifts ships sideways and they have to correct for it.

A ship can see "a bit": sight between 0 and 1 scales the avoidance, so a
ship losing the light keeps a safe course for a moment.

The first version sent blind ships toward the lantern. The self-test
(`?selftest`, see gameplay.md) showed every unlit ship hitting the island:
a ship needed the beam for its whole trip round the island, so several
ships at once couldn't be saved. The island is now always seen. The
lookout distance was tuned with the same test: at 2.5 units no dark ship
wrecked, at 1 unit a third did, and at 0.5 about 60% do.

No path-finding: steering is enough for a convex island and scattered
reefs, and it reacts immediately to the beam, which path-finding with
re-planning wouldn't make clearer.

## Consequences

- The player can read a ship's state from its course: a lit ship bends
  around reefs, a blind one comes straight on for the harbour.
- A ship that can see can still be wrecked if it's lit too late, with a
  reef too close ahead to turn: steering has limits, which is fair.
- In rare layouts, steering can trap a ship between two reefs; the
  current usually pushes it out.
