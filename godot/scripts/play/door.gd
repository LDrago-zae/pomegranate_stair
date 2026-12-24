class_name Door
extends Node2D

## The clay arch. Sealed until the sprite breaks. The origin is at the feet.

signal entered

var is_open: bool = false

var _font: Font = ThemeDB.fallback_font


func _ready() -> void:
	if ResourceLoader.exists("res://assets/fonts/SpaceMono-Bold.ttf"):
		_font = load("res://assets/fonts/SpaceMono-Bold.ttf")


func reset() -> void:
	is_open = false
	scale = Vector2.ONE
	queue_redraw()


func open() -> void:
	is_open = true
	queue_redraw()
	scale = Vector2(1.0, 0.85)
	create_tween().tween_property(self, ^"scale", Vector2.ONE, 0.28) \
			.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _draw() -> void:
	_arch(Vector2(75, 190), Palette.TERRACOTTA)
	_arch(Vector2(46, 140), Palette.GOLD if is_open else Palette.NIGHT)
	var label: String = "OPEN" if is_open else "SEALED"
	draw_rect(Rect2(-40, -62, 80, 24), Palette.PLASTER_WARM)
	draw_string(_font, Vector2(-40, -44), label, HORIZONTAL_ALIGNMENT_CENTER, 80, 18, Palette.NIGHT)


func _arch(half_and_height: Vector2, color: Color) -> void:
	var half: float = half_and_height.x
	var spring: float = -half_and_height.y + half
	var points := PackedVector2Array([Vector2(-half, 0)])
	for i: int in 17:
		var angle: float = PI + PI * i / 16.0
		points.append(Vector2(cos(angle) * half, spring + sin(angle) * half))
	points.append(Vector2(half, 0))
	draw_colored_polygon(points, color)
	draw_polyline(points, Palette.NIGHT, 4.0, true)
