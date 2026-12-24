extends SceneTree

## Headless rules check for the first landing.

var _failures: int = 0
var _events: Array[String] = []
var _bridge: Node
var _landing: Node


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	await process_frame
	_bridge = root.get_node(^"GodotBridge")
	_bridge.connect(&"event_emitted", func(payload: String) -> void:
		_events.append(str((JSON.parse_string(payload) as Dictionary).get("event", ""))))
	var scene: PackedScene = load("res://scenes/play/landing.tscn")
	if scene == null:
		quit(1)
		return
	_landing = scene.instantiate()
	root.add_child(_landing)
	for case: StringName in [&"jump_clears_platform", &"tap_jumps_lower", &"coyote", &"buffer",
			&"jab_hits_sprite", &"two_hits_open_door", &"damage_and_grace", &"fall_returns",
			&"one_outcome", &"reset_is_total", &"hud_tracks_state", &"held_input_released",
			&"press_in_hit_stop", &"fall_needs_a_new_press", &"hud_clears_the_notch",
			&"effects_stay_capped", &"reduce_motion_stops_shake", &"hurt_fade_is_steady",
			&"sounds_follow_play", &"dash_keeps_a_jump", &"buffered_tap_is_short"]:
		if not has_method(case):
			continue
		await _restart()
		await call(case)
		print("checked %s" % case)
	print("failures: %d" % _failures)
	quit(1 if _failures > 0 else 0)


func _restart() -> void:
	for action: StringName in [&"move_left", &"move_right", &"jump", &"dash", &"hit"]:
		Input.action_release(action)
	_bridge.call(&"handle_command", '{"command":"start_level","level_id":"room_0"}')
	_bridge.call(&"handle_command",
			'{"command":"set_options","sound":true,"haptics":false,"reduce_motion":false}')
	_events.clear()
	await _frames(5)


func _frames(count: int) -> void:
	for i: int in count:
		await physics_frame


func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		printerr("FAIL: %s" % message)


func _peak(hold_frames: int) -> float:
	var best: float = 600.0
	Input.action_press(&"jump")
	for i: int in 60:
		if i == hold_frames:
			Input.action_release(&"jump")
		await physics_frame
		best = minf(best, _landing.lumen.position.y)
	return best


func jump_clears_platform() -> void:
	var peak: float = await _peak(60)
	_expect(peak <= 456.0, "held jump peaks at %s, needs <= 456" % peak)


func tap_jumps_lower() -> void:
	var tap: float = await _peak(2)
	await _restart()
	var held: float = await _peak(60)
	_expect(tap > held + 40.0, "tap %s should be lower than held %s" % [tap, held])


func coyote() -> void:
	_landing.lumen.position = Vector2(520, 600)
	await _frames(3)
	Input.action_press(&"move_right")
	for i: int in 30:
		await physics_frame
		if not _landing.lumen.is_on_floor():
			break
	await _frames(4)
	Input.action_press(&"jump")
	await _frames(2)
	_expect(_landing.lumen.velocity.y < 0.0, "no jump just after leaving a ledge")


func buffer() -> void:
	_landing.lumen.position = Vector2(200, 560)
	_landing.lumen.velocity = Vector2.ZERO
	await _frames(9)
	Input.action_press(&"jump")
	await _frames(8)
	_expect(_landing.lumen.velocity.y < 0.0, "early press was forgotten")


func jab_hits_sprite() -> void:
	_landing.sprite.position.x = 950.0
	_landing.sprite.speed = 0.0
	_landing.lumen.position = Vector2(880, 600)
	_landing.lumen.facing = 1
	Input.action_press(&"hit")
	await _frames(30)
	_expect(_landing.sprite.hp == 1, "one jab should leave hp 1, got %s" % _landing.sprite.hp)
	_landing.sprite.speed = 80.0


func two_hits_open_door() -> void:
	_landing.sprite.take_hit()
	_expect(not _landing.door.is_open, "door opened after one hit")
	_landing.sprite.take_hit()
	_expect(_landing.door.is_open, "door stayed sealed")
	_expect(_landing.sparks == 3, "sparks %s, want 3" % _landing.sparks)


func damage_and_grace() -> void:
	_landing.damage(400.0)
	_landing.damage(400.0)
	_expect(_landing.vigor == 4, "vigor %s, want 4" % _landing.vigor)


func fall_returns() -> void:
	_landing.lumen.position = Vector2(640, 700)
	await _frames(5)
	_expect(_landing.vigor == 4, "pit vigor %s, want 4" % _landing.vigor)
	var x: float = _landing.lumen.position.x
	_expect(x < 530.0 or x > 750.0, "Lumen was not returned to a ledge: %s" % x)


func one_outcome() -> void:
	_landing.sprite.take_hit()
	_landing.sprite.take_hit()
	_landing.vigor = 1
	_landing.damage(400.0)
	_landing.door.entered.emit()
	_expect(_events.has("failed"), "no failed event")
	_expect(not _events.has("cleared"), "cleared reported after death")
	_expect(paused, "tree should pause on an outcome")


func reset_is_total() -> void:
	_landing.damage(400.0)
	_landing.sprite.take_hit()
	_landing.sprite.take_hit()
	paused = true
	await _restart()
	_expect(_landing.vigor == 5 and _landing.sparks == 0, "vigor or sparks not reset")
	_expect(not _landing.door.is_open and _landing.sprite.alive, "door or sprite not reset")
	_expect(_landing.lumen.position.distance_to(Vector2(200, 600)) < 2.0, "Lumen not at start")
	_expect(not paused, "tree still paused")


func hud_tracks_state() -> void:
	_landing.damage(400.0)
	_landing.sprite.take_hit()
	_landing.sprite.take_hit()
	_expect(_landing.hud.shown_vigor == 4, "HUD vigor %s, want 4" % _landing.hud.shown_vigor)
	_expect(_landing.hud.shown_sparks == 3, "HUD sparks %s, want 3" % _landing.hud.shown_sparks)


func held_input_released() -> void:
	Input.action_press(&"move_right")
	_bridge.call(&"request_pause")
	_expect(not Input.is_action_pressed(&"move_right"), "move_right still held after pause")
	_expect(_events.has("pause_requested"), "no pause_requested event")


func press_in_hit_stop() -> void:
	_landing.lumen.freeze = 0.06
	await _frames(1)
	Input.action_press(&"jump")
	await _frames(8)
	_expect(_landing.lumen.position.y < 590.0, "jump pressed during hit stop was dropped")


func fall_needs_a_new_press() -> void:
	Input.action_press(&"move_right")
	await _frames(240)
	_expect(_landing.vigor == 4, "holding into the pit drained vigor to %s" % _landing.vigor)
	Input.action_release(&"move_right")
	await _frames(30)
	var x: float = _landing.lumen.position.x
	Input.action_press(&"move_right")
	await _frames(10)
	_expect(_landing.lumen.position.x > x, "a new press should move Lumen again")


func hud_clears_the_notch() -> void:
	# iPhone-like: 2622x1206 screen with 186 px insets, 1565 units wide.
	var insets: Vector2 = _landing.hud.side_insets(
			Rect2i(186, 0, 2250, 1206), Vector2i(2622, 1206), 1565.0)
	_expect(absf(insets.x - 111.0) < 1.0 and absf(insets.y - 111.0) < 1.0, "insets %s" % insets)
	_expect(_landing.hud.side_insets(Rect2i(), Vector2i(2424, 1080), 1616.0) == Vector2.ZERO,
			"no safe area should mean no insets")


func effects_stay_capped() -> void:
	for i: int in 40:
		_landing.effects.shards(Vector2(600, 500), Color.RED)
	_expect(_landing.effects.count() <= 80, "%s particles, cap is 80" % _landing.effects.count())
	_expect(_landing.effects.count() > 0, "no particles at all")
	await _restart()
	_expect(_landing.effects.count() == 0, "effects survived a restart")


func reduce_motion_stops_shake() -> void:
	_landing.sprite.take_hit()
	_landing.sprite.take_hit()
	await _frames(1)
	_expect(_landing.shake > 0.0, "breaking a sprite should shake")
	await _restart()
	_bridge.call(&"handle_command", '{"command":"set_options","reduce_motion":true}')
	_landing.sprite.take_hit()
	_landing.sprite.take_hit()
	_landing.damage(400.0)
	await _frames(1)
	_expect(_landing.shake == 0.0, "shake with reduce motion on")


func hurt_fade_is_steady() -> void:
	_landing.damage(400.0)
	await _frames(8)
	var alphas: Dictionary = {}
	for i: int in 40:
		await physics_frame
		alphas[_landing.lumen.modulate.a] = true
	_expect(alphas.size() == 1 and _landing.lumen.modulate.a < 1.0, "hurt fade flickers: %s" % [alphas.keys()])


func sounds_follow_play() -> void:
	Input.action_press(&"jump")
	await _frames(4)
	_expect(_landing.sfx.last == &"jump", "last sound %s, want jump" % _landing.sfx.last)
	_bridge.call(&"handle_command", '{"command":"set_options","sound":false}')
	_landing.sfx.last = &""
	_landing.damage(400.0)
	_expect(_landing.sfx.last == &"", "sound played while off")


func dash_keeps_a_jump() -> void:
	Input.action_press(&"dash")
	await _frames(1)
	Input.action_press(&"jump")
	await _frames(20)
	_expect(_landing.lumen.position.y < 590.0, "jump at the start of a dash was lost")


func buffered_tap_is_short() -> void:
	_landing.lumen.position = Vector2(200, 560)
	_landing.lumen.velocity = Vector2.ZERO
	await _frames(8)
	Input.action_press(&"jump")
	await _frames(1)
	Input.action_release(&"jump")
	var best: float = 600.0
	for i: int in 50:
		await physics_frame
		if i > 6:
			best = minf(best, _landing.lumen.position.y)
	_expect(best > 520.0 and best < 595.0, "buffered tap peaked at %s" % best)
