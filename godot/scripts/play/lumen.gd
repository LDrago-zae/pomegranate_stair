class_name Lumen
extends CharacterBody2D

## Lumen's movement, jump, dash and spear. The origin is at the feet.

signal landed
signal jumped
signal dashed
signal swung

const RUN_SPEED: float = 320.0
const GRAVITY: float = 1800.0
const JUMP_VELOCITY: float = -760.0
const JUMP_CUT: float = 0.45
const COYOTE_TIME: float = 0.1
const BUFFER_TIME: float = 0.12
const DASH_SPEED: float = 760.0
const DASH_TIME: float = 0.16
const DASH_COOLDOWN: float = 0.4
const ATTACK_TIME: float = 0.28
const ATTACK_ACTIVE: float = 0.1
const REACH: float = 90.0
const INVULNERABLE_TIME: float = 1.0
const KNOCKBACK: float = 260.0
const KNOCKBACK_TIME: float = 0.18

var facing: int = 1
var freeze: float = 0.0
var jab_landed: bool = false
## After a fall, a held direction is ignored until it is let go.
var wait_for_release: bool = false

## 0 to 1: how tall the flame burns. Follows vigor.
var flame_size: float = 1.0

var _jump_queued: bool = false
var _dash_queued: bool = false
var _hit_queued: bool = false

var _coyote: float = 0.0
var _buffer: float = 0.0
var _dash: float = 0.0
var _dash_wait: float = 0.0
var _air_dash_used: bool = false
var _attack: float = 0.0
var _invulnerable: float = 0.0
var _knocked: float = 0.0
var _squash: Vector2 = Vector2.ONE
var _was_on_floor: bool = true


func _ready() -> void:
	var shape := RectangleShape2D.new()
	shape.size = Vector2(40, 56)
	var collider := CollisionShape2D.new()
	collider.shape = shape
	collider.position = Vector2(0, -28)
	add_child(collider)


func reset(start: Vector2) -> void:
	position = start
	velocity = Vector2.ZERO
	facing = 1
	freeze = 0.0
	jab_landed = false
	wait_for_release = false
	_jump_queued = false
	_dash_queued = false
	_hit_queued = false
	_coyote = 0.0
	_buffer = 0.0
	_dash = 0.0
	_dash_wait = 0.0
	_air_dash_used = false
	_attack = 0.0
	_invulnerable = 0.0
	_knocked = 0.0
	_squash = Vector2.ONE
	_was_on_floor = true
	modulate.a = 1.0
	queue_redraw()


func body_rect() -> Rect2:
	return Rect2(position + Vector2(-20, -56), Vector2(40, 56))


func spear_rect() -> Rect2:
	var left: float = 0.0 if facing > 0 else -REACH
	return Rect2(position + Vector2(left, -44), Vector2(REACH, 36))


func attack_active() -> bool:
	return _attack > ATTACK_TIME - ATTACK_ACTIVE


func is_dashing() -> bool:
	return _dash > 0.0


func is_invulnerable() -> bool:
	return _invulnerable > 0.0


func hurt(from_x: float) -> void:
	_invulnerable = INVULNERABLE_TIME
	_knocked = KNOCKBACK_TIME
	_dash = 0.0
	velocity = Vector2(KNOCKBACK if position.x >= from_x else -KNOCKBACK, -280.0)
	_squash = Vector2(1.25, 0.75)


func _physics_process(delta: float) -> void:
	# Presses are read first, so hit stop never swallows one.
	_jump_queued = _jump_queued or Input.is_action_just_pressed(&"jump")
	_dash_queued = _dash_queued or Input.is_action_just_pressed(&"dash")
	_hit_queued = _hit_queued or Input.is_action_just_pressed(&"hit")
	if freeze > 0.0:
		freeze -= delta
		return
	_tick(delta)
	var on_floor: bool = is_on_floor()
	if on_floor:
		_coyote = COYOTE_TIME
		_air_dash_used = false
	if _jump_queued:
		_buffer = BUFFER_TIME
	if _hit_queued and _attack <= 0.0:
		_attack = ATTACK_TIME
		jab_landed = false
		swung.emit()

	if _knocked > 0.0:
		velocity.y += GRAVITY * delta
	else:
		_control(delta, on_floor)
	_jump_queued = false
	_dash_queued = false
	_hit_queued = false
	move_and_slide()

	if is_on_floor() and not _was_on_floor:
		_squash = Vector2(1.2, 0.8)
		landed.emit()
	_was_on_floor = is_on_floor()
	queue_redraw()


func _tick(delta: float) -> void:
	_coyote -= delta
	# A dash is longer than the buffer, so a jump pressed during one waits.
	if _dash <= 0.0:
		_buffer -= delta
	_dash -= delta
	_dash_wait -= delta
	_attack -= delta
	_knocked -= delta
	_invulnerable -= delta
	_squash = _squash.lerp(Vector2.ONE, minf(1.0, delta * 12.0))
	modulate.a = 0.55 if _invulnerable > 0.0 else 1.0


func _control(delta: float, on_floor: bool) -> void:
	var direction: float = Input.get_axis(&"move_left", &"move_right")
	if wait_for_release:
		wait_for_release = direction != 0.0
		direction = 0.0
	if direction != 0.0:
		facing = 1 if direction > 0.0 else -1
	if _dash_queued and _dash_wait <= 0.0 and not _air_dash_used:
		_dash = DASH_TIME
		_dash_wait = DASH_COOLDOWN
		_air_dash_used = not on_floor
		dashed.emit()
	if _dash > 0.0:
		velocity = Vector2(DASH_SPEED * facing, 0.0)
		return
	velocity.x = direction * RUN_SPEED
	velocity.y += GRAVITY * delta
	if _buffer > 0.0 and _coyote > 0.0:
		velocity.y = JUMP_VELOCITY
		_buffer = 0.0
		_coyote = 0.0
		_squash = Vector2(0.8, 1.2)
		jumped.emit()
		if not Input.is_action_pressed(&"jump"):
			velocity.y *= JUMP_CUT
	elif Input.is_action_just_released(&"jump") and velocity.y < 0.0:
		velocity.y *= JUMP_CUT


func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(_squash.x * facing, _squash.y))
	var body := StyleBoxFlat.new()
	body.bg_color = Palette.TERRACOTTA
	body.border_color = Palette.NIGHT
	body.set_border_width_all(4)
	body.set_corner_radius_all(18)
	draw_style_box(body, Rect2(-22, -44, 44, 44))
	var tall: float = lerpf(-62.0, -88.0, flame_size)
	var flame := PackedVector2Array([Vector2(0, tall), Vector2(12, lerpf(-54.0, -68.0, flame_size)), Vector2(16, -52),
			Vector2(9, -42), Vector2(-9, -42), Vector2(-16, -52), Vector2(-12, lerpf(-54.0, -68.0, flame_size))])
	draw_colored_polygon(flame, Palette.GOLD)
	flame.append(flame[0])
	draw_polyline(flame, Palette.NIGHT, 4.0, true)
	draw_circle(Vector2(-7, -24), 4.0, Palette.NIGHT)
	draw_circle(Vector2(9, -24), 4.0, Palette.NIGHT)
	var tip: float = 84.0 if attack_active() else 46.0
	draw_line(Vector2(10, -18), Vector2(tip, -28), Palette.NIGHT, 5.0, true)
	var head := PackedVector2Array([Vector2(tip + 14, -30), Vector2(tip - 3, -36), Vector2(tip, -20)])
	draw_colored_polygon(head, Palette.PLASTER_BRIGHT)
	head.append(head[0])
	draw_polyline(head, Palette.NIGHT, 3.0, true)
