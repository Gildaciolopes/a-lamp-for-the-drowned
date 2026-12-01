# Island screen plan (build order step 2, brief §12)

Layout chosen by the owner on 2026-12-01: island in the centre, lighthouse in the middle, pier to the
south, sea on all four sides. Grid 20x11 tiles of 16 px (320x176 + 4 px).

```
~~~~~~~~~~~~~~~~~~~~      ~ sea        . sand / rock      " grass
~~~~~~~..""""..~~~~~      LL lighthouse (2 tiles wide, 4 tall; door DD on row 5)
~~~~~.."""LL""..~~~~      PP pier      T tide chalkboard  W workbench   B oil barrels
~~~~..""""LL"""..~~~
~~~~.."T""LL""W..~~~
~~~~..""""DD""B..~~~
~~~~~..""..""..~~~~~
~~~~~~~...PP..~~~~~~
~~~~~~~~~~PP~~~~~~~~
~~~~~~~~~~PP~~~~~~~~
~~~~~~~~~~~~~~~~~~~~
```

## Units, in order
1. Base ground tiles: grass, sand, sea (day/dusk and night). Draft: `design/art/bible/ground-base.aseprite`,
   evidence `production/qa/evidence/art-bible/ground-base-*.png`. Night grass colour is not in the art bible
   §1 table yet (draft uses `#3d4a3a` with `#1b2438` tufts): owner decision.
2. Edge tiles: grass on sand (13 pieces), sand to sea with a foam line and the rocky shadow side (13 pieces),
   sea animation (3 frames, brief §10).
3. Pier (wood planks, posts in the water), lighthouse ground shadow sprite.
4. TileMap scene in Godot with the layout above; lighthouse A placed; evidence screenshot.
5. Keeper walk: 4 frames x 3 directions (art bible §3), player movement in data-driven speed, unit tests for
   pure logic, in-game GIF.
Every art unit goes through the pixel-art-reviewer before the owner sees it. Deferred checks that this
screen unblocks: drowned and lighthouse in game, beam bands, cast shadows.

## Owner request, 2026-12-01: more life on the island
Bushes, a few trees and rocks (refs in `design/art/refs/16x16/island/`, notes in the refs README).
New unit between 2 and 3: nature props: bush, small tree, big rock, small rock, sea rock with foam.
Draft: `design/art/bible/island-props.aseprite`, evidence `production/qa/evidence/art-bible/island-props-*.png`.
Open point: the palette has only two greens (`#3d4a3a`, `#5f6e48`), so foliage has no highlight tone and
its lit side equals the grass floor. A third green is a palette change: owner decision.
