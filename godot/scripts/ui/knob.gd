class_name Knob
extends TouchScreenButton

## One ceramic touch knob. The origin is its center.

var size: Vector2 = Vector2(108, 108)
var fill: Color = Palette.PLASTER_BRIGHT
var ink: Color = Palette.NIGHT
var label: String = ""
var icon: String = ""
var font: Font = ThemeDB.fallback_font


func _ready() -> void:
	var rect := RectangleShape2D.new()
	rect.size = size
	shape = rect
	shape_centered = true
	shape_visible = false
	pressed.connect(queue_redraw)
	released.connect(queue_redraw)


func _draw() -> void:
	var down: float = 4.0 if is_pressed() else 0.0
	var box := StyleBoxFlat.new()
	box.set_corner_radius_all(int(minf(size.x, size.y) / 2.0))
	box.bg_color = Palette.NIGHT
	draw_style_box(box, Rect2(-size / 2 + Vector2(0, 6), size))
	box.bg_color = fill
	box.border_color = Palette.NIGHT
	box.set_border_width_all(4)
	draw_style_box(box, Rect2(-size / 2 + Vector2(0, down), size))
	var lift: float = -10.0 if label != "" else 0.0
	_draw_icon(Vector2(0, lift + down))
	if label != "":
		draw_string(font, Vector2(-size.x / 2, 30 + down), label,
				HORIZONTAL_ALIGNMENT_CENTER, size.x, 18, ink)


func _draw_icon(at: Vector2) -> void:
	var lines: Array = []
	match icon:
		"left": lines = [[Vector2(8, -18), Vector2(-10, 0), Vector2(8, 18)]]
		"right": lines = [[Vector2(-8, -18), Vector2(10, 0), Vector2(-8, 18)]]
		"jump": lines = [[Vector2(0, 16), Vector2(0, -16)], [Vector2(-13, -3), Vector2(0, -16), Vector2(13, -3)]]
		"dash": lines = [[Vector2(-18, -8), Vector2(12, -8)], [Vector2(-10, 2), Vector2(18, 2)], [Vector2(-18, 12), Vector2(6, 12)]]
		"hit": lines = [[Vector2(-14, 14), Vector2(14, -14)], [Vector2(14, 14), Vector2(-14, -14)]]
		"pause": lines = [[Vector2(-8, -14), Vector2(-8, 14)], [Vector2(8, -14), Vector2(8, 14)]]
	for points: Array in lines:
		var line := PackedVector2Array()
		for point: Vector2 in points:
			line.append(at + point)
		draw_polyline(line, ink, 6.0, true)
