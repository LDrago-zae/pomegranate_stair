class_name KilnSprite
extends Node2D

## A patrolling clay jar. Two hits break it. The origin is at the feet.

signal broken

const PATROL_LEFT: float = 850.0
const PATROL_RIGHT: float = 1050.0
const SPEED: float = 80.0
const MAX_HP: int = 2

var speed: float = SPEED
var hp: int = MAX_HP
var alive: bool = true
var freeze: float = 0.0

var _direction: float = -1.0
var _squash: Vector2 = Vector2.ONE


func reset() -> void:
	position = Vector2(PATROL_RIGHT, 600)
	speed = SPEED
	hp = MAX_HP
	alive = true
	freeze = 0.0
	visible = true
	_direction = -1.0
	_squash = Vector2.ONE
	queue_redraw()


func body_rect() -> Rect2:
	return Rect2(position + Vector2(-28, -60), Vector2(56, 60))


func take_hit() -> void:
	if not alive:
		return
	hp -= 1
	_squash = Vector2(1.35, 0.7)
	queue_redraw()
	if hp <= 0:
		alive = false
		visible = false
		broken.emit()


func _physics_process(delta: float) -> void:
	if not alive:
		return
	if freeze > 0.0:
		freeze -= delta
		return
	position.x += _direction * speed * delta
	if position.x <= PATROL_LEFT:
		_direction = 1.0
	elif position.x >= PATROL_RIGHT:
		_direction = -1.0
	_squash = _squash.lerp(Vector2.ONE, minf(1.0, delta * 10.0))
	queue_redraw()


func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, _squash)
	draw_circle(Vector2(0, -30), 30.0, Palette.TERRACOTTA)
	draw_arc(Vector2(0, -30), 30.0, 0.0, TAU, 40, Palette.NIGHT, 4.0, true)
	draw_rect(Rect2(-13, -70, 26, 14), Palette.PLASTER_WARM)
	draw_rect(Rect2(-13, -70, 26, 14), Palette.NIGHT, false, 4.0)
	draw_circle(Vector2(-10, -34), 4.5, Palette.NIGHT)
	draw_circle(Vector2(10, -34), 4.5, Palette.NIGHT)
