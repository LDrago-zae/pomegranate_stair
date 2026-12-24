class_name GodotBridgeNode
extends Node

## JSON command bus between Flutter and the playfield.
## Feature scripts call this autoload only. They never touch the Flutter singleton.

signal event_emitted(payload: String)
signal level_requested(level_id: String)
signal options_changed(options: Dictionary)

const _plugin_name: StringName = &"flutter_godot"
const _incoming_signal: StringName = &"get_string"

var _plugin: Object = null
var _last_event_name: String = ""


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if Engine.has_singleton(_plugin_name):
		_plugin = Engine.get_singleton(_plugin_name)
		var connect_error: Error = _plugin.connect(_incoming_signal, _on_flutter_command)
		if connect_error != OK:
			push_error("godot_bridge: failed to listen for Flutter commands")


func last_event_name() -> String:
	return _last_event_name


func handle_command(raw: String) -> void:
	print("godot_bridge command: %s" % raw)
	var parsed: Variant = JSON.parse_string(raw)
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("godot_bridge: command is not a JSON object")
		return
	var body: Dictionary = parsed
	var command_name := str(body.get("command", ""))
	match command_name:
		"start_level":
			var level_id := str(body.get("level_id", ""))
			_set_paused(false)
			level_requested.emit(level_id)
			_emit({"event": "ready", "level_id": level_id})
		"apply_booster":
			_emit({
				"event": "telemetry",
				"name": "booster_applied",
				"fields": {"booster_id": str(body.get("booster_id", ""))},
			})
		"set_options":
			options_changed.emit(body)
			_emit({"event": "telemetry", "name": "options_set", "fields": {}})
		"pause":
			_set_paused(true)
			_emit({"event": "telemetry", "name": "paused", "fields": {}})
		"resume":
			_set_paused(false)
			_emit({"event": "telemetry", "name": "resumed", "fields": {}})
		"set_skin":
			_emit({
				"event": "telemetry",
				"name": "skin_set",
				"fields": {"skin_id": str(body.get("skin_id", ""))},
			})
		_:
			push_error("godot_bridge: unknown command %s" % command_name)


func report_cleared(level_id: String, sparks: int) -> void:
	_emit({"event": "cleared", "level_id": level_id, "sparks": sparks})


func report_failed(level_id: String, reason: String) -> void:
	_emit({"event": "failed", "level_id": level_id, "reason": reason})


## The pause knob. Flutter shows the sheet.
func request_pause() -> void:
	if get_tree().paused:
		return
	_set_paused(true)
	_emit({"event": "pause_requested"})


func _on_flutter_command(data: String) -> void:
	handle_command(data)


func _set_paused(paused: bool) -> void:
	if is_inside_tree():
		get_tree().paused = paused


func _emit(body: Dictionary) -> void:
	var text := JSON.stringify(body)
	_last_event_name = str(body.get("event", ""))
	print("godot_bridge event: %s" % text)
	event_emitted.emit(text)
	if _plugin != null:
		_plugin.call(&"sendData", text)
