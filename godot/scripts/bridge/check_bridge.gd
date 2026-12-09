extends SceneTree

## Headless check: feed start_level and require a ready event.
## Optional user arg (after --) replaces the default command JSON.

func _initialize() -> void:
	var bridge := root.get_node_or_null(^"GodotBridge") as GodotBridgeNode
	if bridge == null:
		bridge = GodotBridgeNode.new()
		root.add_child(bridge)
	var args := OS.get_cmdline_user_args()
	var command := '{"command":"start_level","level_id":"room_0"}'
	if args.size() > 0:
		command = args[0]
	bridge.handle_command(command)
	quit(0 if bridge.last_event_name() == "ready" else 1)
