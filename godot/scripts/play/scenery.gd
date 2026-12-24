class_name Scenery
extends Node2D

## Static Reed Shore backdrop, spike pit and plaster ledges.

const PLATFORM := Rect2(545, 456, 195, 34)


func _draw() -> void:
	draw_rect(Rect2(-600, -400, 2500, 1600), Palette.PLASTER)
	for x: float in [120.0, 440.0, 780.0, 1100.0]:
		draw_circle(Vector2(x + 85, 225), 85.0, Palette.PLASTER_WARM)
		draw_rect(Rect2(x, 225, 170, 500), Palette.PLASTER_WARM)
	draw_rect(Rect2(530, 640, 220, 200), Palette.NIGHT)
	var reeds := PackedVector2Array([Vector2(530, 642)])
	for i: int in 6:
		reeds.append(Vector2(530 + 220.0 / 6 * (i + 0.5), 618))
		reeds.append(Vector2(530 + 220.0 / 6 * (i + 1), 642))
	draw_colored_polygon(reeds, Palette.LAUREL)
	draw_polyline(reeds, Palette.NIGHT, 4.0, true)
	for ledge: Rect2 in [Rect2(-600, 600, 1130, 600), Rect2(750, 600, 1130, 600), PLATFORM]:
		draw_rect(ledge, Palette.PLASTER_BRIGHT)
		draw_rect(ledge, Palette.NIGHT, false, 4.0)
