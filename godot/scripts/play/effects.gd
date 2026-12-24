class_name Effects
extends Node2D

## Flat clay particles, drawn in one node. Never more than MAX_PIECES.

const MAX_PIECES: int = 80

enum Kind { CHIP, PUFF, STAR, GHOST, SEED }


class Piece:
	var kind: Kind = Kind.CHIP
	var at: Vector2 = Vector2.ZERO
	var velocity: Vector2 = Vector2.ZERO
	var gravity: float = 0.0
	var age: float = 0.0
	var life: float = 0.5
	var size: float = 8.0
	var spin: float = 0.0
	var color: Color = Color.WHITE
	var homing: bool = false
	var from: Vector2 = Vector2.ZERO
	var target: Vector2 = Vector2.ZERO


var _pieces: Array[Piece] = []


func count() -> int:
	return _pieces.size()


func clear() -> void:
	_pieces.clear()
	queue_redraw()


func dust(at: Vector2, amount: int = 4) -> void:
	for i: int in amount:
		var side: float = -1.0 if i % 2 == 0 else 1.0
		var piece := _add(Kind.PUFF, at + Vector2(side * 10, -4), 0.35, Palette.PLASTER_WARM)
		piece.velocity = Vector2(side * randf_range(40, 110), randf_range(-50, -10))
		piece.size = randf_range(7, 12)


func streaks(at: Vector2, facing: int) -> void:
	for i: int in 3:
		var piece := _add(Kind.CHIP, at + Vector2(-facing * 24, -12 - i * 14), 0.25, Palette.SEA_GLASS)
		piece.velocity = Vector2(-facing * randf_range(160, 260), 0)
		piece.size = 7


func ghost(at: Vector2) -> void:
	_add(Kind.GHOST, at, 0.22, Palette.SEA_GLASS)


func star(at: Vector2) -> void:
	var piece := _add(Kind.STAR, at, 0.18, Palette.GOLD)
	piece.size = 46
	_burst(at, 3, Palette.TERRACOTTA, 220.0, 7.0)


func shards(at: Vector2, color: Color) -> void:
	_burst(at, 10, color, 340.0, 12.0)
	dust(at, 4)


func seeds(at: Vector2) -> void:
	for i: int in 5:
		var piece := _add(Kind.SEED, at, 0.6, Palette.POMEGRANATE)
		piece.velocity = Vector2.from_angle(randf_range(-PI, 0)) * randf_range(140, 260)
		piece.gravity = 800
		piece.size = 6


func petals(at: Vector2) -> void:
	for i: int in 12:
		var color: Color = [Palette.POMEGRANATE, Palette.GOLD, Palette.LAUREL][i % 3]
		var piece := _add(Kind.CHIP, at + Vector2(randf_range(-70, 70), randf_range(-20, 20)), 1.3, color)
		piece.velocity = Vector2(randf_range(-40, 40), randf_range(-60, 20))
		piece.gravity = 90
		piece.spin = randf_range(-4, 4)
		piece.size = 7


func sparks(at: Vector2, target: Vector2, amount: int) -> void:
	for i: int in amount:
		var piece := _add(Kind.SEED, at, 0.45 + i * 0.09, Palette.GOLD)
		piece.homing = true
		piece.from = at + Vector2(randf_range(-20, 20), randf_range(-20, 20))
		piece.target = target
		piece.size = 8


func _burst(at: Vector2, amount: int, color: Color, speed: float, size: float) -> void:
	for i: int in amount:
		var piece := _add(Kind.CHIP, at, randf_range(0.35, 0.6), color)
		piece.velocity = Vector2.from_angle(randf_range(-PI, 0)) * randf_range(0.5, 1.0) * speed
		piece.gravity = 900
		piece.spin = randf_range(-12, 12)
		piece.size = size * randf_range(0.6, 1.0)


func _add(kind: Kind, at: Vector2, life: float, color: Color) -> Piece:
	if _pieces.size() >= MAX_PIECES:
		_pieces.pop_front()
	var piece := Piece.new()
	piece.kind = kind
	piece.at = at
	piece.life = life
	piece.color = color
	_pieces.append(piece)
	return piece


func _process(delta: float) -> void:
	if _pieces.is_empty():
		return
	for piece: Piece in _pieces:
		piece.age += delta
		if piece.homing:
			var t: float = clampf(piece.age / piece.life, 0.0, 1.0)
			piece.at = piece.from.lerp(piece.target, t * t) + Vector2(0, -90 * sin(t * PI))
		else:
			piece.velocity.y += piece.gravity * delta
			piece.at += piece.velocity * delta
	_pieces = _pieces.filter(func(piece: Piece) -> bool: return piece.age < piece.life)
	queue_redraw()


func _draw() -> void:
	for piece: Piece in _pieces:
		var left: float = 1.0 - piece.age / piece.life
		var size: float = piece.size * (1.0 if piece.homing else minf(1.0, left * 2.0))
		match piece.kind:
			Kind.PUFF, Kind.SEED:
				draw_circle(piece.at, size + 2.0, Palette.NIGHT)
				draw_circle(piece.at, size, piece.color)
			Kind.STAR:
				var points := PackedVector2Array()
				for i: int in 8:
					var reach: float = size if i % 2 == 0 else size * 0.35
					points.append(piece.at + Vector2.from_angle(i * PI / 4) * maxf(reach, 2.0))
				_shape(points, piece.color)
			Kind.GHOST:
				draw_circle(piece.at + Vector2(0, -26), 24.0, Color(piece.color, 0.45 * left))
			Kind.CHIP:
				var turn: float = piece.spin * piece.age
				var points := PackedVector2Array()
				for corner: Vector2 in [Vector2(-1, -0.7), Vector2(0.8, -1), Vector2(1, 0.6), Vector2(-0.7, 1)]:
					points.append(piece.at + corner.rotated(turn) * maxf(size, 1.0))
				_shape(points, piece.color)


func _shape(points: PackedVector2Array, color: Color) -> void:
	draw_colored_polygon(points, color)
	points.append(points[0])
	draw_polyline(points, Palette.NIGHT, 2.5, true)
