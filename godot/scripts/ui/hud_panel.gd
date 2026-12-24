class_name HudPanel
extends Node2D

## The two top pills: vigor with sparks, and the landing name with sockets.

var vigor: int = 5
var sparks: int = 0
var width: float = 1280.0
var left: float = 0.0
var font: Font = ThemeDB.fallback_font


func _draw() -> void:
	_pill(Rect2(left + 28, 24, 270, 56))
	for i: int in 5:
		var at := Vector2(left + 62 + i * 33, 52)
		draw_circle(at, 12.0, Palette.POMEGRANATE if i < vigor else Palette.PLASTER_WARM)
		draw_arc(at, 12.0, 0.0, TAU, 24, Palette.NIGHT, 3.0, true)
	_pill(Rect2(left + 222, 34, 62, 36), Palette.GOLD)
	_text(Vector2(left + 222, 59), str(sparks), 62)

	var middle: float = width / 2 - 230
	_pill(Rect2(middle, 24, 460, 56))
	_text(Vector2(middle + 16, 58), "LANDING 3 · REED SHORE", 290)
	for i: int in 4:
		var at := Vector2(middle + 336 + i * 32, 52)
		draw_circle(at, 12.0, Palette.PLASTER_WARM)
		draw_arc(at, 12.0, 0.0, TAU, 24, Palette.NIGHT, 3.0, true)


func _pill(rect: Rect2, color: Color = Palette.PLASTER_BRIGHT) -> void:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.border_color = Palette.NIGHT
	box.set_border_width_all(4)
	box.set_corner_radius_all(int(rect.size.y / 2))
	draw_style_box(box, rect)


func _text(at: Vector2, value: String, box_width: float) -> void:
	draw_string(font, at, value, HORIZONTAL_ALIGNMENT_CENTER, box_width, 20, Palette.NIGHT)
