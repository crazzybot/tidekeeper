# Spec: Gameplay

Status: implemented

What the player does in Tidekeeper, and the rules the game runs on. The
look is in [look-and-feel.md](look-and-feel.md); how ships steer is in
[ADR 0004](../adr/0004-ship-navigation-model.md).

## Premise

You keep a lighthouse on a rocky island, at night, in a storm. Ships come
in from the open sea through a field of reefs, making for the harbour on
the island's south shore. Every ship can see the island, because the
lighthouse marks it, but no ship can see the reefs in the dark. Where your
beam falls, they can see, and they pick a safe way between the reefs. A saved
ship brings supplies; you spend them on structures that help the next
ships. A wreck damages the harbour. Keep the harbour standing until dawn.

## The night

- A night lasts **5 minutes** of play, counted down on screen as the time
  to dawn. Five minutes is long enough for three or four rounds of
  building, and short enough to replay at once.
- The game is won at dawn, if the harbour still stands. The score is the
  number of ships saved; the end screen shows saved, wrecked and supplies
  left.
- The game is lost when the harbour's integrity reaches 0.
- The first ship spawns already part-way in, and two more follow within
  seconds, so there's something to do from the first moment.
- After that, a ship spawns every 9 seconds at first, down to every
  4 seconds in the last minute: the storm gets busier as the night goes
  on, and the structures you've built by then are what let you keep up.

## The beam

- The lighthouse's beam turns toward the point on the sea under the mouse
  cursor. It turns at most **110° a second**, so it has weight: you can't
  flick it across the sea, and two ships on opposite sides are a real
  choice.
- The beam lights a wedge of sea **18° wide and 62 units long** (the reef
  field ends at about 60 units from the lighthouse).
- A ship inside the beam is *lit*. A lit ship keeps its sight for
  **4 seconds** after the beam leaves it, so a sweep that passes over a
  ship helps it, and you don't have to hold the beam on one ship. With a
  2.5-second hold, a beam turning by itself saved under a third of the
  ships; with 4 seconds it saves about half. Aiming is still worth
  doing, but it isn't frantic.

## Flares

Late in the night ships come every 4 seconds, from every side, and one
beam turning at 110° a second can't reach them all. Structures help only
where they're built. Flares are the answer for the ship the beam can't
reach *right now*, wherever it is.

- **F** fires a flare at the point on the sea under the cursor (or a
  click on the Flare card, then a click on the sea). It bursts high over
  that point and falls slowly, lighting the sea within **14 units** for
  **8 seconds**. Ships inside are lit, exactly as in the beam, so they
  also keep their sight for 4 seconds after it burns out.
- A flare reaches at most **72 units** from the lighthouse; aimed
  further, it bursts at 72 on the same bearing.
- Flares are **free**, rationed by charges instead: the keeper holds at
  most **3**, starts the night with **1**, and gets one back every
  **15 seconds** at first, **down to every 8 seconds** in the last
  minute. The recharge follows the spawn rate (9 s down to 4 s), so
  flares keep pace with the storm rather than being one more cost in
  supplies, which go to repairs and building. Holding three lets a keeper
  save them for a busy moment.
- At most three flares burn at once (one per charge).
- Why a flare and not something else: a flare keeps the beam the one
  thing the player aims, adds no second control to steer, and uses the
  rule that's already there (light lets a ship see). A second beam, or
  blind ships slowing down by themselves, would make the beam matter
  less, not help where it isn't.
- Tuning, with `?selftest` (a greedy keeper fires each flare at the blind
  ship outside the light with an unmarked reef closest ahead): an
  11-unit, 6-second flare recharging every 20 s took wrecks on the
  repairing nights only from 9 and 15 to 8 and 7. At 14 units and
  8 seconds, recharging from 20 s down to 8 s, the repairing nights
  wrecked 5 and 7 (saving 36 and 35 ships against 31 and 30), and the
  nights without repairs were lost at 4:53 and 2:38 instead of 3:16 and
  2:23. Recharging from **15 s** instead, the keeper fires 26 flares a
  night rather than 23; the repairing nights wreck **6 and 7** (saving
  31 and 38), and the nights without repairs last to **4:46 and 3:44**:
  the early flares now help the night that used to be lost early.

## Ships

- The sea has **22 reefs**, some with a smaller rock beside them, placed
  21 to 61 units out, never in the harbour's approach.
- Ships spawn at 78 units from the lighthouse, on any bearing except the
  harbour's own sector (the 70° to the south), so every ship has to come
  past the reefs.
- A ship sails at 2.6 units a second when it can see, and at 70% of that
  when blind: a blind captain goes carefully, which gives you time to
  reach them.
- Every ship steers for the harbour mouth, and around the island and
  any reef marked by a buoy. A ship that can see also steers around every
  other reef. A blind ship sees an unmarked reef only from its lookout,
  0.5 units off its hull: enough to graze past a reef, too late to turn
  away from one dead ahead.
- An earlier version had blind ships steer for the lantern. Every unlit
  ship then hit the island, so a ship had to be held in the beam all the
  way round to the harbour, and two ships at once couldn't both be
  saved. Making the island always visible keeps the reefs as the one
  danger the beam answers.
- The storm's current pushes every ship sideways at 0.55 units a second,
  in a direction that turns slowly through the night.
- A ship whose hull touches a reef or the island's rocks is wrecked.
- A ship that reaches the harbour mouth is saved: it sails in, ties up at
  the pier, and brings **2 supplies**.

## The harbour

- The harbour starts at **100 integrity**. Each wreck takes **20**, so five
  wrecks without repairs lose the game. Losing within the night is a real
  threat, and **repairs** are the way back.
- **Repair** (key **R**, or its card on the build bar) spends
  **4 supplies** to mend **20 integrity**, which undoes one wreck, up to
  100. Two saved ships pay for one repair, so a keeper who saves more than
  they lose can keep the harbour standing, at the cost of not building.
- In a simulated night (`?selftest`), a keeper who only aims the beam and
  builds nothing wrecks 7 to 15 of about 45 ships. Without repairs it lost
  at 2:23 and 3:16. Repairing whenever it could, it lasted to dawn both
  times, mending 9 and 15 wrecks. So repairs make aiming alone
  survivable, and building is what lets the supplies go further.
- The damage shows on the harbour itself: its five houses go dark one by
  one, one for every 20 integrity lost, and light again as it's repaired.

## Building

The island has **8 pads**: 3 on its shore, 5 on rock outcrops among the
reefs. Each pad takes one structure. A structure can be **demolished**
for half its cost back, rounded down (beacon 2, buoy 1, breakwater 2),
which frees the pad. A wrong choice can be corrected mid-night, but it
costs: half a structure is lost each time.

| Structure  | Cost | Effect                                                                                                                   |
|------------|------|--------------------------------------------------------------------------------------------------------------------------|
| Beacon     | 4    | A fire that lights the sea within 13 units, all night: ships inside it are lit, like in the beam.                         |
| Buoy       | 2    | Marks every reef within 14 units: blind ships steer around those reefs too.                                               |
| Breakwater | 5    | Calms the sea within 12 units: no current, flatter waves, and a ship that hits a reef there runs aground and backs off instead of wrecking. |

- The player starts with **5 supplies**: enough for one beacon or two
  buoys, but not a breakwater, so the first choice is between light and
  marks.
- The three structures answer three different problems: a beacon covers a
  sector the beam can't hold, a buoy makes a reef cluster safe even in the
  dark, and a breakwater is a safety net where reefs are thickest.

### Upgrades

Each structure can be upgraded **once**, for its cost again. An upgrade
adds a new effect rather than more range, so it's a different tool from
a second structure, not just a bigger one:

| Upgrade                         | Cost | New effect                                                                                       |
|---------------------------------|------|--------------------------------------------------------------------------------------------------|
| Beacon → **Watchfire**          | 4    | A ship that passes through its light keeps its sight for **12 seconds** after, instead of 4: the fire guides it on through the next reefs. |
| Buoy → **Bell buoy**            | 2    | Ships within its 14 units sail at **half speed**, blind or not, which gives the beam time to reach them. |
| Breakwater → **Lifeboat station** | 5  | A wreck within **24 units** costs the harbour **10** instead of 20: the crew is brought in.       |

- Each upgrade answers what its structure can't: a beacon only helps
  inside its light, a buoy only for its own reefs, and a breakwater only
  inside its calm.
- Demolishing an upgraded structure gives back half of everything spent
  on it (beacon 4, buoy 2, breakwater 5).
- Upgrades came from the review: asked whether structures should level
  up, the choice was an upgrade with a new effect over one that only
  widens the range.

## Controls

- **Mouse** aims the beam.
- **1 / 2 / 3**, or a click on the build bar, picks a beacon, buoy or
  breakwater. The pads you can build on light up, and the pad under the
  cursor shows the structure's range. **Click** a pad to build there.
  **Esc** or a right click cancels.
- **F** fires a flare at the cursor, at once, without picking anything
  first: late in the night there's no time for two clicks.
- **R** repairs the harbour.
- **U**, or the Upgrade card, picks upgrading: the structures not yet
  upgraded light up, the one under the cursor shows the range of its new
  effect, and a **click** upgrades it.
- **X**, or the Demolish card, picks demolishing: the built pads light up
  red, and a **click** on one takes its structure down. **Esc** or a
  right click cancels.
- **Q / E** turn the view round the island in 90° steps, and the **mouse
  wheel** zooms (see look-and-feel.md, Camera).
- **Space** pauses.
- The title screen starts the game on a click, which also starts the
  sound (browsers only play audio after a gesture).
- On a phone or tablet, fingers do all of this: touch the sea to aim,
  double-tap the sea for a flare, tap a card and then press and lift on
  a pad to build, pinch to zoom,
  twist to turn, and a pause button stands in for Space. See
  [touch.md](touch.md).

## Debug parameters

For screenshots and testing, the game reads its URL query:

- `?play` skips the title screen.
- `?shot=wide|beam|harbour` puts the camera at a fixed view.
- `?demo` aims the beam by itself, sweeping, and gives 30 supplies with a
  beacon, a buoy and a breakwater already built.
- `?beam=<degrees>` holds the beam at one bearing (0 is east, 90 south).
- `?skip=<seconds>` fast-forwards the night, with the beam sweeping.
- `?flash` brings the first lightning forward to 3 seconds in.
- `?raze=<pad>` demolishes the structure on a pad at the start (with
  `?demo`, pads 3, 4 and 5 are built).
- `?up=<pad>,<pad>…` upgrades the structures on those pads at the start.
- `?flare=<bearing>,<distance>` fires a flare at the start, at that
  bearing (degrees, as for `?beam`) and distance from the lighthouse.
- `?touch` uses the touch layout on any device (touch.md).
- `?debug` puts the game's state on `window.TK`, for test scripts.
- `?selftest` renders nothing and prints the navigation test: ships that
  are always lit, always dark, or under a turning beam, and eight whole
  nights with a greedy keeper aiming the beam (two seeds each: plain,
  with repairs, with flares, with repairs and flares). The balance
  numbers in this spec come from it.
