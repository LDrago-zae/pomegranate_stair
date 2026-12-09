extends Node2D

@onready var _body: CharacterBody2D = %Body
@onready var _camera: Camera2D = $Camera


func _ready() -> void:
	_camera.make_current()
	var bridge := get_node_or_null(^"/root/GodotBridge") as GodotBridgeNode
	if bridge == null:
		push_error("play room: GodotBridge autoload is missing")
		return
	bridge.event_emitted.connect(_on_bridge_event)


func _on_bridge_event(payload: String) -> void:
	var parsed: Variant = JSON.parse_string(payload)
	if typeof(parsed) != TYPE_DICTIONARY:
		return
	var body: Dictionary = parsed
	if str(body.get("event", "")) != "ready":
		return
	_body.position = Vector2(0, 160)
	_body.velocity = Vector2.ZERO
