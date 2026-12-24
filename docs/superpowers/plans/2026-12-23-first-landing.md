# First Playable Landing Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** One playable Reed Shore landing in landscape on Android, with HUD, touch controls, and pause, win and death sheets.

**Architecture:** Godot owns the landing, HUD and controls and draws everything as vector shapes. Flutter owns the climb phase and draws the three sheets in `GodotShell`, above the Godot view. They talk only through the JSON bridge.

**Tech Stack:** Godot 4.7 (typed GDScript, Mobile renderer), Flutter 3.47, Riverpod, go_router, `flutter_godot` 0.0.3.

**Spec:** `docs/superpowers/specs/2026-12-23-first-landing-design.md` (layout reference: `stitch_pomegranate_stair_ui_prototype/landscape_climb_hud/code.html`)

## Global Constraints

- `AGENTS.md` holds: JSON bridge only; Godot never writes the save; never dispose the Godot view; feature GDScript talks to the `GodotBridge` autoload only.
- Godot warns as error on untyped declarations: type everything.
- Viewport 1280x720, landscape, `stretch/aspect="expand"` (a 20:9 phone shows 1600x720).
- Vigor 5. Sprite touch and pit each cost 1. Sprite breaks after 2 hits.
- Colors: plaster `#F6E7D4`, plaster-warm `#EFE0CE`, plaster-bright `#FEEFDB`, night-clay `#2A211C`, terracotta `#E07A4C`, sea-glass `#3EAEA0`, laurel `#7BA85A`, pomegranate `#C23B4A`, gold `#E2B657`.
- Fonts: Fraunces 700 (titles), Capriola (buttons, body), Space Mono 700 (labels).
- Copy: "Keep climbing", "Climb again", "Wake in the Root House", "The stair gave way.", "Landing cleared", "Climb paused". Never "Level 1".
- Commit only if the user has asked for commits; if so, work on a branch `first-landing`.

## Review Focus

1. Play is pressed before Godot has loaded: the climb still starts (Task 3).
2. The app is backgrounded mid-climb: it returns paused (Task 3).
3. Leave a climb and press Play again: fresh landing, running, no old sheet (Tasks 1 and 3).
4. A direction is held when the climb pauses or ends: Lumen does not keep running afterwards (Task 2).
5. Death and door happen together: exactly one outcome (Task 1).

## Files

| File | Responsibility |
| --- | --- |
| `godot/scripts/play/landing.gd`, `scenes/play/landing.tscn` | Level layout, vigor, sparks, outcome, reset |
| `godot/scripts/play/lumen.gd` | Movement, jump, dash, spear |
| `godot/scripts/play/kiln_sprite.gd` | Patrol, hits, break |
| `godot/scripts/play/door.gd` | Sealed/open, entry |
| `godot/scripts/play/palette.gd` | Colors as constants |
| `godot/scripts/ui/hud.gd`, `scenes/ui/hud.tscn` | HUD and touch knobs |
| `godot/scripts/play/check_landing.gd` | Headless tests |
| `app/lib/features/play/play_notifier.dart` | Climb phase |
| `app/lib/features/play/play_overlay.dart` | Three sheets |

Delete `play_room.tscn`, `play_room.gd`, `body.gd` (and their `.uid` files).

---

### Task 1: The landing and its rules

**Files:** Create `landing.gd`, `landing.tscn`, `lumen.gd`, `kiln_sprite.gd`, `door.gd`, `palette.gd`, `check_landing.gd`. Modify `godot_bridge.gd`, `project.godot`, `export_presets.cfg` (exclude `scripts/play/check_landing.*`). Delete the old room files.

**Interfaces — Produces:**
- `GodotBridgeNode`: `signal level_requested(level_id: String)`; `report_cleared(level_id: String, sparks: int)`; `report_failed(level_id: String, reason: String)`; `request_pause()` (pauses the tree, emits `{"event":"pause_requested"}`). `start_level` unpauses, emits `level_requested`, then `ready`.
- `Landing`: `signal vigor_changed(value: int)`, `signal sparks_changed(value: int)`; `vigor: int`, `sparks: int`, `lumen: Lumen`, `sprite: KilnSprite`, `door: Door`; `reset() -> void`; `damage(from_x: float) -> void`; `fall() -> void`.
- `KilnSprite.take_hit() -> void`, `signal broken`. `Door.open() -> void`, `is_open: bool`, `signal entered`.
- Input actions: `move_left`, `move_right`, `jump`, `dash`, `hit` (keys A/D/Space/K/J). Remove `move_up`, `move_down`.

**Layout and tuning:**
- Floor top y=600. Left ledge x -400..530, pit 530..750, right ledge 750..1680. Stepping platform x 545..740, top y=456. Invisible walls at x=0 and x=1280. Camera fixed at (640,360).
- Lumen starts (200, 600); door at x=1200; sprite patrols x 850..1050 at 80 px/s.
- Run 320 px/s; gravity 1800; jump velocity -760, releasing jump while rising multiplies it by 0.45; coyote 0.1 s; jump buffer 0.12 s.
- Dash 760 px/s for 0.16 s, cooldown 0.4 s, once per airtime.
- Spear: active 0.1 s, total 0.28 s, reach 90 px in facing direction, one hit per jab.
- Hit stop 0.06 s; squash on hit and landing; 6 clay chips on break.
- Damage: knockback 260 px/s away from `from_x`, 1.0 s invulnerable (blink). `fall()` costs 1 and puts Lumen at the last ledge stood on.
- Breaking the sprite adds 3 sparks and opens the door.
- Vigor 0 → `report_failed("room_0", "vigor")`. Entering the open door → `report_cleared("room_0", sparks)`. After either, the tree pauses and no second outcome is reported.
- Level id stays `room_0`.

- [ ] **Step 1: Write `check_landing.gd`** (`extends SceneTree`; instantiates `landing.tscn`, drives `Input.action_press`, awaits `physics_frame`, prints each failure, `quit(1)` on any). Cases:
  - `jump_clears_platform`: from the floor, holding jump reaches y ≤ 456.
  - `tap_jumps_lower`: a 2-frame press peaks higher in y than a held one.
  - `coyote` and `buffer`: jump still fires 0.08 s after leaving a ledge, and when pressed 0.08 s before landing.
  - `two_hits_open_door`: one `take_hit()` leaves `door.is_open == false`; two give `true` and `sparks == 3`.
  - `damage_and_grace`: two `damage()` calls in one frame leave `vigor == 4`.
  - `fall_returns`: `fall()` gives `vigor == 4` and Lumen on a ledge.
  - `one_outcome`: at `vigor == 1`, `damage()` then `door.entered` yields only `failed`.
  - `reset_is_total`: after damage, break and pause, `start_level` gives `vigor == 5`, `sparks == 0`, door sealed, sprite alive, Lumen at (200, 600), tree unpaused.
- [ ] **Step 2: Run, expect failure** — `/Applications/Godot.app/Contents/MacOS/Godot --headless --path godot --script res://scripts/play/check_landing.gd`; non-zero exit.
- [ ] **Step 3: Implement** the files above; set `run/main_scene` to the landing and the display settings from Global Constraints (`window/handheld/orientation=4`, sensor landscape). Shapes are drawn in `_draw()` following the mockup SVGs.
- [ ] **Step 4: Run, expect exit 0** (same command), then `check_bridge.gd` the same way, exit 0.
- [ ] **Step 5: Commit** (if asked).

### Task 2: HUD and touch controls

**Files:** Create `hud.gd`, `hud.tscn`, `godot/assets/fonts/*.ttf` (from the google/fonts repository, with their `OFL.txt`). Modify `landing.tscn`, `check_landing.gd`.

**Interfaces — Consumes:** `Landing` signals and `GodotBridgeNode.request_pause()`. **Produces:** `Hud.release_all() -> void`.

- [ ] **Step 1: Add failing cases:** `hud_tracks_state` (vigor and sparks labels follow the signals); `held_input_released` (with `move_right` pressed, `request_pause()` leaves `Input.is_action_pressed("move_right") == false`).
- [ ] **Step 2: Run, expect failure** (command from Task 1).
- [ ] **Step 3: Implement** a `CanvasLayer` anchored to the viewport edges: vigor seeds and gold spark pill top-left; "LANDING 3 · REED SHORE" with four empty sockets top-center; laurel pause knob top-right; move pad bottom-left; Dash, Hit, Jump bottom-right. Knobs are `TouchScreenButton`s with `action` set (multi-touch), at least 96 px in viewport units, squishing 4 px when pressed. Release all actions on pause and on outcome.
- [ ] **Step 4: Run, expect exit 0.**
- [ ] **Step 5: Commit** (if asked).

### Task 3: Climb phase and sheets in Flutter

**Files:** Create `play_overlay.dart`, `app/test/play_overlay_test.dart`, `app/assets/fonts/*.ttf`. Modify `messages.dart` (+ generated), `play_notifier.dart`, `play_screen.dart`, `godot_shell.dart`, `main.dart`, `AndroidManifest.xml` (`android:screenOrientation="sensorLandscape"`), `pubspec.yaml`, `contracts/bridge.md`, `messages_test.dart`, `bridge_round_trip_test.dart` if affected.

**Interfaces — Produces:**
- `BridgeEvent.cleared({required String levelId, required int sparks})`, `BridgeEvent.pauseRequested()`.
- `enum PlayPhase { starting, climbing, paused, cleared, failed }`; `PlayState({PlayPhase phase, int sparks})`.
- `Play` (keepAlive): `startLevel()`, `pause()`, `resume()`, `leave()`.
- `PlayOverlay` widget.

The overlay must live in `GodotShell`'s `Stack` above `GodotPlayfield`: a route or modal sheet from the navigator would be painted underneath the Godot view. It needs its own `Material` and an opaque-to-touch scrim, and leaves via `ref.read(appRouterProvider).pop()`.

- [ ] **Step 1: Write failing tests** with a recording transport and `playfieldHostProvider` overridden (the Godot view itself stubbed by overriding a new `godotViewProvider`, a `Provider<Widget>`):
  - `resends_start_until_ready`: no `ready` → `start_level` sent again every 500 ms; stops after `ready`.
  - `pause_event_shows_sheet`: `pause_requested` shows "Climb paused"; "Keep climbing" sends `resume`.
  - `cleared_shows_sparks`: `{"event":"cleared","level_id":"room_0","sparks":3}` shows "Landing cleared" and "3".
  - `failed_shows_sheet`: shows "The stair gave way."; "Climb again" sends `start_level`.
  - `background_pauses`: lifecycle `inactive` while climbing sends `pause`.
  - `back_button_pauses`: back while climbing sends `pause` and stays on `/play`.
  - `wake_then_play_again`: "Wake in the Root House" returns home; Play again sends `start_level` and shows no sheet.
- [ ] **Step 2: Run, expect failure** — `cd app && flutter test test/play_overlay_test.dart`.
- [ ] **Step 3: Implement.** Also set immersive sticky system UI in `main.dart`, update the two message contracts in `contracts/bridge.md`, and run `dart run build_runner build`.
- [ ] **Step 4: Run** `flutter test && flutter analyze` — all pass, no issues.
- [ ] **Step 5: Commit** (if asked).

### Task 4: On the Pixel 9

**Files:** Modify `app/assets/godot/game.pck` (generated).

- [ ] **Step 1:** `tools/export_pck.sh` → "Wrote …/game.pck".
- [ ] **Step 2:** `cd app && flutter run -d 46261FDAQ00236` (full rebuild, no hot restart).
- [ ] **Step 3:** Check on the device: landscape full screen; move plus jump/dash/hit together; each sheet appears above the game and takes taps; background and return; leave and replay twice without a crash. Screenshot with `adb exec-out screencap -p` and compare with the mockup.
- [ ] **Step 4:** Report what passed and what only the user can judge (game feel).
