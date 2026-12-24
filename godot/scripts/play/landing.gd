class_name Landing
extends Node2D

## One Reed Shore landing: layout, vigor, sparks, outcome and reset.

signal vigor_changed(value: int)
signal sparks_changed(value: int)

const LEVEL_ID: String = "room_0"
const START := Vector2(200, 600)
const MAX_VIGOR: int = 5
const DROP_SPARKS: int = 3
const HIT_STOP: float = 0.06
const FALL_Y: float = 630.0
const VIEW_CENTER := Vector2(640, 420)
const SHAKE_DECAY: float = 30.0

var vigor: int = MAX_VIGOR
var sparks: int = 0
var lumen: Lumen
var sprite: KilnSprite
var door: Door
var hud: Hud
var effects: Effects
var sfx: Sfx
var shake: float = 0.0
var reduce_motion: bool = false

var _over: bool = false
var _safe_spot: Vector2 = START
var _bridge: GodotBridgeNode
var _camera: Camera2D
var _ghost_wait: float = 0.0


func _ready() -> void:
	add_child(Scenery.new())
	_solid(Rect2(-600, 600, 1130, 400))
	_solid(Rect2(750, 600, 1130, 400))
	_solid(Scenery.PLATFORM)
	_solid(Rect2(-60, -600, 60, 1300))
	_solid(Rect2(1280, -600, 60, 1300))
	door = Door.new()
	door.position = Vector2(1200, 600)
	add_child(door)
	sprite = KilnSprite.new()
	add_child(sprite)
	lumen = Lumen.new()
	add_child(lumen)
	effects = Effects.new()
	add_child(effects)
	sfx = Sfx.new()
	add_child(sfx)
	var camera := Camera2D.new()
	# Below center, so the floor sits above the touch knobs.
	camera.position = VIEW_CENTER
	add_child(camera)
	camera.make_current()
	_camera = camera

	hud = Hud.new()
	add_child(hud)
	vigor_changed.connect(hud.show_vigor)
	sparks_changed.connect(hud.show_sparks)

	sprite.broken.connect(_on_sprite_broken)
	door.entered.connect(_on_door_entered)
	_bridge = get_node_or_null(^"/root/GodotBridge") as GodotBridgeNode
	if _bridge == null:
		push_error("landing: GodotBridge autoload is missing")
	else:
		_bridge.level_requested.connect(_on_level_requested)
		_bridge.options_changed.connect(_on_options_changed)
	lumen.jumped.connect(func() -> void: _puff(&"jump"))
	lumen.landed.connect(func() -> void: _puff(&"land"))
	lumen.swung.connect(func() -> void: sfx.play(&"swing"))
	lumen.dashed.connect(_on_dashed)
	reset()


func reset() -> void:
	_over = false
	_safe_spot = START
	vigor = MAX_VIGOR
	sparks = 0
	lumen.reset(START)
	sprite.reset()
	door.reset()
	effects.clear()
	shake = 0.0
	_camera.position = VIEW_CENTER
	lumen.flame_size = 1.0
	vigor_changed.emit(vigor)
	sparks_changed.emit(sparks)


func damage(from_x: float) -> void:
	if _over or lumen.is_invulnerable():
		return
	lumen.hurt(from_x)
	_hit_stop()
	_lose_vigor()


func fall() -> void:
	if _over:
		return
	lumen.position = _safe_spot
	lumen.velocity = Vector2.ZERO
	lumen.hurt(_safe_spot.x)
	lumen.velocity = Vector2.ZERO
	lumen.wait_for_release = true
	_lose_vigor()


func _physics_process(delta: float) -> void:
	_move_effects(delta)
	if _over:
		return
	if lumen.position.y > FALL_Y:
		fall()
		return
	if lumen.is_on_floor() and is_equal_approx(snappedf(lumen.position.y, 1.0), 600.0):
		var x: float = lumen.position.x
		_safe_spot = Vector2(minf(x, 490.0) if x < 640.0 else maxf(x, 790.0), 600)
	if sprite.alive:
		if lumen.attack_active() and not lumen.jab_landed \
				and lumen.spear_rect().intersects(sprite.body_rect()):
			lumen.jab_landed = true
			_hit_stop()
			effects.star(sprite.position + Vector2(-24 * lumen.facing, -32))
			sfx.play(&"hit")
			sfx.buzz(15)
			sprite.take_hit()
		if sprite.alive and lumen.body_rect().intersects(sprite.body_rect()):
			damage(sprite.position.x)
	if door.is_open and lumen.is_on_floor() and absf(lumen.position.x - door.position.x) < 30.0:
		door.entered.emit()


func _lose_vigor() -> void:
	effects.seeds(lumen.position + Vector2(0, -30))
	hud.flash_edges(reduce_motion)
	sfx.play(&"hurt")
	sfx.buzz(40)
	_shake(4.0)
	vigor -= 1
	lumen.flame_size = float(vigor) / MAX_VIGOR
	vigor_changed.emit(vigor)
	if vigor > 0:
		return
	_over = true
	sfx.play(&"fail")
	if _bridge != null:
		_bridge.report_failed(LEVEL_ID, "vigor")
	get_tree().paused = true


func _hit_stop() -> void:
	lumen.freeze = HIT_STOP
	sprite.freeze = HIT_STOP


func _on_sprite_broken() -> void:
	var at: Vector2 = sprite.position + Vector2(0, -30)
	effects.shards(at, Palette.TERRACOTTA)
	effects.sparks(at, _spark_counter(), DROP_SPARKS)
	effects.petals(door.position + Vector2(0, -190))
	for sound: StringName in [&"break", &"spark", &"door"]:
		sfx.play(sound)
	sfx.buzz(40)
	_shake(5.0)
	sparks += DROP_SPARKS
	sparks_changed.emit(sparks)
	door.open()


func _on_door_entered() -> void:
	if _over or not door.is_open:
		return
	_over = true
	sfx.play(&"clear")
	if _bridge != null:
		_bridge.report_cleared(LEVEL_ID, sparks)
	get_tree().paused = true


func _on_level_requested(_level_id: String) -> void:
	reset()


func _on_options_changed(options: Dictionary) -> void:
	sfx.sound_on = bool(options.get("sound", sfx.sound_on))
	sfx.haptics_on = bool(options.get("haptics", sfx.haptics_on))
	reduce_motion = bool(options.get("reduce_motion", reduce_motion))


func _on_dashed() -> void:
	effects.streaks(lumen.position, lumen.facing)
	sfx.play(&"dash")


func _puff(sound: StringName) -> void:
	effects.dust(lumen.position)
	sfx.play(sound)


func _shake(strength: float) -> void:
	if not reduce_motion:
		shake = maxf(shake, strength)


func _move_effects(delta: float) -> void:
	shake = maxf(0.0, shake - SHAKE_DECAY * delta)
	_camera.position = VIEW_CENTER + Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
	_ghost_wait -= delta
	if lumen.is_dashing() and _ghost_wait <= 0.0:
		_ghost_wait = 0.05
		effects.ghost(lumen.position)


## The spark counter's place on screen, in world units.
func _spark_counter() -> Vector2:
	return get_viewport().get_canvas_transform().affine_inverse() * hud.spark_counter()


func _solid(rect: Rect2) -> void:
	var shape := RectangleShape2D.new()
	shape.size = rect.size
	var collider := CollisionShape2D.new()
	collider.shape = shape
	var body := StaticBody2D.new()
	body.position = rect.get_center()
	body.add_child(collider)
	add_child(body)

