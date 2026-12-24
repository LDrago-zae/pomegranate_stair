class_name Hud
extends CanvasLayer

## Top HUD and touch knobs, pinned to the screen edges.

const ACTIONS: Array[StringName] = [&"move_left", &"move_right", &"jump", &"dash", &"hit"]

var shown_vigor: int:
	get:
		return _panel.vigor
var shown_sparks: int:
	get:
		return _panel.sparks

var _panel := HudPanel.new()
var _edges := Panel.new()
var _left: Knob
var _right: Knob
var _dash: Knob
var _hit: Knob
var _jump: Knob
var _pause: Knob
var _bridge: GodotBridgeNode


func _ready() -> void:
	var mono: Font = load("res://assets/fonts/SpaceMono-Bold.ttf")
	_panel.font = mono
	var frame := StyleBoxFlat.new()
	frame.draw_center = false
	frame.border_color = Color(Palette.POMEGRANATE, 0.55)
	frame.border_blend = true
	frame.set_border_width_all(70)
	_edges.add_theme_stylebox_override(&"panel", frame)
	_edges.set_anchors_preset(Control.PRESET_FULL_RECT)
	_edges.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_edges.modulate.a = 0.0
	add_child(_edges)
	add_child(_panel)
	_left = _knob("left", &"move_left", Vector2(108, 108), Palette.PLASTER_BRIGHT, "", mono)
	_right = _knob("right", &"move_right", Vector2(108, 108), Palette.PLASTER_BRIGHT, "", mono)
	_left.passby_press = true
	_right.passby_press = true
	_dash = _knob("dash", &"dash", Vector2(112, 112), Palette.SEA_GLASS, "DASH", mono)
	_hit = _knob("hit", &"hit", Vector2(128, 128), Palette.POMEGRANATE, "HIT", mono)
	_hit.ink = Color.WHITE
	_jump = _knob("jump", &"jump", Vector2(112, 176), Palette.PLASTER_BRIGHT, "JUMP", mono)
	_pause = _knob("pause", &"", Vector2(96, 96), Palette.LAUREL, "", mono)
	_pause.pressed.connect(_on_pause_pressed)

	_bridge = get_node_or_null(^"/root/GodotBridge") as GodotBridgeNode
	if _bridge != null:
		_bridge.event_emitted.connect(_on_bridge_event)
	get_viewport().size_changed.connect(_layout)
	_layout()


func show_vigor(value: int) -> void:
	_panel.vigor = value
	_panel.queue_redraw()


func show_sparks(value: int) -> void:
	_panel.sparks = value
	_panel.queue_redraw()


func spark_counter() -> Vector2:
	return Vector2(_panel.left + 253, 52)


## A soft red edge after a hit. Skipped when motion is reduced.
func flash_edges(reduce_motion: bool) -> void:
	if reduce_motion:
		return
	_edges.modulate.a = 1.0
	create_tween().tween_property(_edges, ^"modulate:a", 0.0, 0.45)


func release_all() -> void:
	for action: StringName in ACTIONS:
		Input.action_release(action)


func _knob(icon: String, action: StringName, size: Vector2, fill: Color, label: String, font: Font) -> Knob:
	var knob := Knob.new()
	knob.icon = icon
	knob.action = action
	knob.size = size
	knob.fill = fill
	knob.label = label
	knob.font = font
	add_child(knob)
	return knob


func _layout() -> void:
	var screen: Vector2 = get_viewport().get_visible_rect().size
	var floor_y: float = screen.y - 28
	var insets: Vector2 = side_insets(DisplayServer.get_display_safe_area(),
			DisplayServer.window_get_size(), screen.x)
	var right: float = screen.x - insets.y
	_panel.left = insets.x
	_panel.width = screen.x
	_panel.queue_redraw()
	_left.position = Vector2(insets.x + 104, floor_y - 58)
	_right.position = Vector2(insets.x + 232, floor_y - 58)
	_jump.position = Vector2(right - 96, floor_y - 92)
	_hit.position = Vector2(right - 236, floor_y - 68)
	_dash.position = Vector2(right - 376, floor_y - 60)
	_pause.position = Vector2(right - 80, 66)


## Left and right margins, in viewport units, that clear notches and corners.
func side_insets(safe: Rect2i, window: Vector2i, view_width: float) -> Vector2:
	if safe.size.x <= 0 or window.x <= 0:
		return Vector2.ZERO
	var unit: float = view_width / window.x
	return Vector2(maxf(0.0, safe.position.x), maxf(0.0, window.x - safe.end.x)) * unit


func _on_pause_pressed() -> void:
	if _bridge != null:
		_bridge.request_pause()


func _on_bridge_event(payload: String) -> void:
	var parsed: Variant = JSON.parse_string(payload)
	if typeof(parsed) != TYPE_DICTIONARY:
		return
	var body: Dictionary = parsed
	var event := str(body.get("event", ""))
	var paused_now: bool = event == "telemetry" and str(body.get("name", "")) == "paused"
	if paused_now or event in ["pause_requested", "cleared", "failed"]:
		release_all()
