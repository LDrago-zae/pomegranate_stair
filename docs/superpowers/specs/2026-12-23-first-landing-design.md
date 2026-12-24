# First playable landing: design

Status: awaiting approval.

## Intent

Turn the current test room into one real Reed Shore landing on an Android phone, to find out whether moving and fighting feel good before building the run loop on top.

## What you play

Landscape, full screen, laid out like `landscape_climb_hud`.

1. Press Play on Home. Lumen starts on the left ledge.
2. Run left and right, jump, and dash. A stepping platform sits above a spike pit in the middle.
3. On the right ledge a kiln-sprite patrols in front of a door marked SEALED.
4. Jab it with the short spear. Two hits break it, it drops sparks, and the door unseals.
5. Walk into the door to win.

Lumen has 5 vigor. Touching the sprite costs 1, with a knockback and a short safe period. Falling in the pit costs 1 and returns Lumen to the last ledge. At 0 vigor the climb ends.

## Screens

| Screen | Drawn by | Contents |
| --- | --- | --- |
| HUD and controls | Godot | Vigor, sparks, landing name, empty patron sockets, pause, move pad, Dash, Hit, Jump |
| Pause | Flutter sheet | Keep climbing, Wake in the Root House |
| Landing cleared | Flutter sheet | Sparks collected, Climb again, Wake in the Root House |
| Death | Flutter sheet | "The stair gave way.", Climb again, Wake in the Root House |

"Wake in the Root House" returns to the current Home screen.

## Goals

- Controls respond at once, and holding a direction while pressing Jump, Dash or Hit works (multi-touch).
- Forgiving jumps: a short grace period after leaving a ledge, an early press is remembered, and a tap jumps lower than a hold.
- Hits have weight: brief hit stop, squash, and a few clay chips.
- Smooth on the Pixel 9.

## Not in this slice

Door choice, boons, patrons, ash, saving, other weapons, areas and the boss, restyled menus, sound and haptics, ads, purchases, and iOS.

## Constraints

`AGENTS.md` holds: Flutter and Godot exchange only JSON; Godot owns the playfield and never writes the save; the Godot view stays mounted between climbs.

## Approaches to the art

- **Vector shapes drawn in Godot (chosen).** Matches the mockups, stays sharp at any size, needs no image files. Animation is limited to squash, stretch and tweens.
- **Sprite sheets.** Richer animation, but there are no drawings to make them from.

The choice of this slice over menus-first and run-loop-first was made in conversation.

## Technical calls

- The app is locked to landscape; the Godot viewport becomes 1280x720 and widens on taller phones.
- One new event, `pause_requested`, tells Flutter the pause knob was pressed. `start_level`, `pause`, `resume`, `cleared` and `failed` already exist. `start_level` resets the landing completely.
- `cleared` gains a `sparks` count, so the Flutter sheet can show it.
- The Android back button pauses the climb.
- Colors come from the design system. Its three fonts (Fraunces, Capriola, Space Mono, all open-licensed) are downloaded and bundled.

## How it is checked

- Headless Godot tests for jumping, damage, the door unsealing and reset.
- Flutter tests for the bridge messages and the three sheets.
- A build run on the Pixel 9. Whether it feels good is your call after playing it.
