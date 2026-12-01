# A Lamp for the Drowned: game brief

Status: design approved by the owner on 2026-11-25. Source of truth for every feature. Change
only with the owner's ok, and record the change in the log at the end.

## 1. One line
Seven nights alone in a lighthouse. Keep the lamp lit, read what the last keeper left behind,
and decide who the light is really for.

## 2. Facts
| Field | Value |
|---|---|
| Genre | single-screen survival / light management, story-driven, short (20-30 min) |
| Tone | melancholic folk mystery (Brazilian coastal/caiçara lore), quiet dread, no gore |
| Camera | top-down 3/4, whole island on one 320x180 screen (20x11 tiles of 16x16) |
| Engine | Godot 4.7, GL Compatibility (desktop + Web for itch.io) |
| Languages | English (default) + Brazilian Portuguese from v1; Spanish possible later. All text in `locale/strings.csv` |
| Platform target | itch.io: playable in the browser + Windows/macOS/Linux downloads |
| Input | keyboard (WASD/arrows + 2-3 keys) and gamepad |

## 3. Pillars (every feature must serve one)
1. **The light is the only warmth.** The world is dark; the beam reveals, protects and calls.
2. **Every trip is a bet.** One keeper, one beam, too many needs: each choice leaves something
   in the dark.
3. **The island remembers.** Story is found, not told: logbook, radio, bottles, changing props.

## 4. Premise
You are the new keeper of a lighthouse on a rocky islet. The previous keeper, Nazário, "left on
the supply boat"; the boat's manifest says otherwise. At night, shapes climb out of the sea
toward the light. They are not monsters: they are **the drowned of ships that never saw a
lighthouse**. The light guides ships home, and it also calls the drowned.

## 5. Core loop
```
DUSK (45 s, plan)  ->  NIGHT (100 s, act)  ->  DAWN (log + results)  -> next night
```
- **Central tension:** the beam points at one place only. It must hold back the drowned coming
  from the dark **and** guide passing ships, and oil can only be refilled at the base.
  Climbing up or down the stairs takes 3 s: every trip down is a bet.
- **Verbs (the whole set):** aim the beam · boost the beam · carry an oil barrel · wipe the lens ·
  fish · write the log · answer the radio.

## 6. Rules
### Oil (the only resource)
| Knob | Start value |
|---|---|
| Tank capacity | 100 |
| Idle burn | 1 / s |
| Boost (hold) | 3 / s, beam power x2 |
| Barrel | +25 (one carried at a time) |
| Oil at 0 | beam drops to weak power; **never** an instant loss |

### The beam
- In the lantern room the player aims it (stick/keys rotate). Leaving the room → beam
  auto-sweeps slowly at 25% power. The player is never idle, only choosing between a weak sweep
  and a job.
- A drowned shape held in the beam slows, then fades back to the sea. Nothing is killed.

### Integrity (the only fail state)
- Lighthouse has 5 hearts. A drowned that reaches the door takes 1. 0 hearts → the night is lost.
- Lost night → restart at that night's dawn with the same stock, in under 3 s.

### Dusk (45 s): 3 stations, time for about 2
- **Pier:** fishing timing mini-game (~8 s) → +1 oil barrel.
- **Workbench:** build a barricade (slows shapes on one path) or a ground lamp (small fixed safe
  circle that also burns oil), or install a ship part (see upgrades).
- **Lens & door:** wipe the lens / repair 1 heart.
- A tide chalkboard shows from which sides tonight's shapes come.

### Ships
- A ship needs N seconds of beam on its lane while it crosses.
- **Saved:** cargo washes up on the pier (oil barrel or a part) + a bottle with a story fragment.
- **Lost:** a wreck stays on the shore, the fragment is lost, lower stars. No game over, except
  the night 7 relief boat.

### Upgrades (diegetic, no menu screen)
Parts come from saved ships' cargo and are installed at the workbench. Each is a trade-off:
| Part | Gain | Cost |
|---|---|---|
| Wide lens | wider beam | weaker beam |
| Big tank | +30 capacity | slower refill |
| Double strap | carry 2 barrels | walk slower |

### Score
0-3 stars per night (integrity left, ships saved, oil left). End card: nights, ships saved,
stars, ending reached: made to be screenshotted and shared.

## 7. The seven nights (one new element per night)
| Night | New element | Story beat |
|---|---|---|
| 1 | Shapes from the east only. Teaches aim + oil | Arrival, empty log, first lighting ritual; a shape on the horizon only seen in the beam |
| 2 | Shapes from two sides. Teaches boost and the cost of splitting | Nazário's log: cheerful, tidy |
| 3 | First ship (fishing boat), needs 6 s on its lane | Radio: a ship's voice, then static repeating a call sign. First bottle, addressed to "the new one" |
| 4 | Salt moths dirty the lens (weaker beam until wiped, 2 s up top) | Storm warning; at dawn, wet footprints from the pier to the door |
| 5 | The one who waits: lurks on the dark edge, rushes when the beam leaves its sector | Nazário's logs turn short and shaky: he started dimming the light on purpose |
| 6 | Storm: beam range halved, two ships at once | The call sign matches a wreck on the cellar chart; shapes wear recognisable details (a cap, a lantern) |
| 7 | Fog. The Tide advances (the beam pushes it back) while the relief boat must cross | Nazário's last page: "if it goes dark, they rest. If it stays lit, the ships live." |

## 8. Endings (two, driven by how closely the player listened)
- **Keep the Light** (default): the relief boat passes, dawn comes, you sign the log. The last
  page is in Nazário's handwriting, which is now yours.
- **Let Them Rest** (only if the player read every bottle found and answered the radio each
  night): on night 7 you lower the lamp for the ship and light a hand lantern on the pier. The
  drowned walk past you into the water; the ship passes, guided by their quiet. The log ends
  with your name next to Nazário's.
Neither is "wrong".

## 9. Immersion toolkit (ranked by impact / cost)
1. Wind + waves loop, volume driven by weather and time.
2. Lamp sounds: hum, gear tick, oil hiss.
3. Palette per phase: dusk amber, night deep blue, dawn pale pink (palette swap, hand-picked).
4. The beam is the only strong light; the unlit world stays dim and the sweep reveals.
5. Dawn log ritual: 2-3 lines in a handwritten pixel font; 2 phrasings to pick.
6. Lighting ritual each night: climb, wind the gear, strike a match (short, unskippable).
7. Radio: 3-4 subtitled lines per night over static, blip per character.
8. Ships as small silhouettes on the horizon.
9. Props that change per night: footprints, a dropped cap, an extra chair.
10. Tension without screen shake: a music drone that detunes as oil drops; light flicker.

## 10. Art direction
- Rules: skill `pixel-art-16x16` (hand-drawn only, review loop with another agent).
- Palette: deep blue / slate grey / warm lamp yellow-amber + a few warm accents (rust, wood);
  24-32 colours, fixed before drawing (art bible, next design step).
- Beam: hand-drawn shape in 8 angles (no procedural light shader as the final look).
- v1 asset list (~150 sprites/frames): ~40 tiles (rock, sand, grass, pier, water x3 frames),
  keeper ~47 frames, more if a clip needs it (art-bible §3), lighthouse (32x64)
  + beam 8 angles, 4 drowned types x ~6 frames, 2 ships, ~10 props, ~10 UI icons.
- Audio: ~8 SFX + 2 loops (ambience, drone).

## 11. Scope
**v1 (itch release):** everything above.
**Cut from v1:** shop, money, wood, rain damage, daytime exploration, cat, garden, hand-lantern
combat, boss with its own patterns.
**Grow later:** endless mode, new islands, the lighthouse cat + cosmetics, more drowned types,
daily seeds, more story fragments, Spanish.

## 12. Build order (proposal)
1. Art bible (palette, light, keeper proportions) → owner ok.
2. Island screen + keeper walking (first hand-drawn art, review loop).
3. Beam aim + oil + one drowned type → night 1 playable (this is the first "is it fun?" test).
4. Dusk stations, ships, integrity, restart → nights 1-3.
5. Remaining nights, story layer (log, radio, bottles), endings.
6. Audio, palette per phase, title/menus, localisation pass, Web export, itch page.

## Change log
- 2026-11-25: brief created from the owner-approved design (tone, 2 endings, top-down,
  EN + PT-BR).
- 2026-11-25: keeper frame budget ~40 → ~47, and more frames allowed whenever a clip does not
  look good (owner: quality over count). Clip list in `art/art-bible.md` §3.
- 2026-12-01: island layout chosen by the owner: island in the centre of the screen, lighthouse in the
  middle, pier to the south, sea on all four sides (grid in `design/art/island-screen-plan.md`).
