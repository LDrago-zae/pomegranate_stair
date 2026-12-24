class_name Sfx
extends Node

## Plays the landing's sounds and light haptics. Both can be switched off.

const NAMES: Array[StringName] = [&"jump", &"land", &"dash", &"swing", &"hit", &"break",
		&"spark", &"hurt", &"door", &"clear", &"fail"]

var sound_on: bool = true
var haptics_on: bool = true
var last: StringName = &""

var _players: Dictionary[StringName, AudioStreamPlayer] = {}


func _ready() -> void:
	# The win and death sounds start as the tree pauses.
	process_mode = Node.PROCESS_MODE_ALWAYS
	for sound: StringName in NAMES:
		var player := AudioStreamPlayer.new()
		player.stream = load("res://assets/sounds/%s.wav" % sound)
		player.volume_db = -4.0
		add_child(player)
		_players[sound] = player


func play(sound: StringName) -> void:
	if not sound_on:
		return
	last = sound
	var player: AudioStreamPlayer = _players[sound]
	player.pitch_scale = randf_range(0.95, 1.05)
	player.play()


func buzz(milliseconds: int) -> void:
	if haptics_on and OS.has_feature("mobile"):
		Input.vibrate_handheld(milliseconds, 0.4)
