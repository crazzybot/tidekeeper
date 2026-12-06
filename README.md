# Tidekeeper

A 3D lighthouse game in one HTML file.

https://github.com/user-attachments/assets/ddfa7125-ac68-42f3-90bc-8651b10bd4c6

You keep a lighthouse on a rocky island, at night, in a storm. Ships come
in from the open sea through a field of reefs, making for the harbour.
They can see the island, but not the reefs: only where your beam falls
can they pick a safe way through. A saved ship brings supplies, which you
spend on beacons, buoys and breakwaters around the island. A wreck
damages the harbour. Keep the harbour standing until dawn.

## Play

Play it at <https://crazzybot.github.io/tidekeeper/>, or open
`game/index.html` in a browser. There's nothing to install or build:
Three.js loads from a CDN.

| Input | Action |
|---|---|
| Mouse | Aim the beam |
| 1 / 2 / 3, click a pad | Build a beacon, buoy or breakwater |
| F | Fire a flare at the cursor |
| R | Repair the harbour |
| U / X | Upgrade / demolish a structure |
| Q / E, mouse wheel | Turn the view, zoom |
| Space | Pause |

## How it was made

Tidekeeper is a demo of spec-driven development with
[Folio](https://github.com/crazzybot/folio), a reader for a project's
Markdown documents where you review them with notes on their passages,
and a coding agent (Claude Code) addresses the notes.

The game was built spec-first, but without stopping for the specs:

1. **One prompt.** The agent built the game and wrote its design docs as it
   went: two specs and four ADRs, each decision recorded with its reason.
   It left a note on the passage for each choice the author might want to
   change.
2. **Review in Folio.** The author read the docs while the game was being
   built, and answered the agent's notes in place.
3. **Changes as notes.** After playing, each change (the camera, the
   rules for ships, repairs, flares, upgrades) was written as a note on
   the passage it concerns. The agent changed the spec and the game
   together, and kept earlier decisions unless the note reversed them.
4. **New sessions pick up from the docs.** A fresh agent session reads the
   specs and ADRs first, so the reasons behind the rules survive between
   sessions, not only the code.

The process is shown in this video: <https://youtu.be/xQj0-o_Pwek>.

## The documents

- [docs/specs/gameplay.md](docs/specs/gameplay.md): the rules, the
  numbers and why they are what they are.
- [docs/specs/look-and-feel.md](docs/specs/look-and-feel.md): camera, sea,
  rocks, beam, weather, interface and sound.
- [docs/adr/](docs/adr/): the architecture decisions: one HTML file with
  Three.js, every asset generated in code, the beam and rain in shaders,
  how ships steer, and publishing on GitHub Pages.

[CLAUDE.md](CLAUDE.md) holds the working rules the agent follows,
including the spec lifecycle (`draft`, `accepted`, `implemented`).

## Testing

`sh tools/screenshot.sh [name] [query]` renders the game in headless
Chrome and prints the PNG's path. The game reads debug parameters from
its URL, for example `?play` to skip the title screen, or `?selftest` to
simulate whole nights and print the numbers the balance comes from. The
full list is at the end of the gameplay spec.
