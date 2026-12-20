class_name WlFrameStyle
extends StyleBox
## Custom StyleBox mit abgeschrägten Ecken, Glow-Kante und Innenlinie.
##
## Wird von WlPanel und WlButton genutzt. Da StyleBox die Layout-Margins
## selbst liefert, bleiben PanelContainer/Button-Layouts intakt — es werden
## keine zusätzlichen Node-Ebenen oder .tscn-Dateien benötigt.

@export var fill_color: Color = WlPalette.NAVY_PANEL_SOLID
@export var accent: Color = WlPalette.CYAN
@export var bevel: float = 8.0
@export var border_width: float = 1.0
@export var inner_line: bool = true
@export var crosshairs: bool = false
@export var glow: bool = true
@export var arcade: bool = false
@export var fill_secondary: Color = WlPalette.PASTEL_CYAN
@export var shadow_color: Color = WlPalette.BLACK
@export var padding: float = 20.0:
	set(value):
		padding = maxf(0.0, value)
		content_margin_left = padding
		content_margin_right = padding
		content_margin_top = padding
		content_margin_bottom = padding


func _init() -> void:
	padding = 20.0


## Eckpunkte eines abgeschrägten Rechtecks im Uhrzeigersinn.
static func bevel_points(rect: Rect2, cut: float) -> PackedVector2Array:
	var c: float = clampf(cut, 0.0, minf(rect.size.x, rect.size.y) * 0.5)
	var x: float = rect.position.x
	var y: float = rect.position.y
	var w: float = rect.size.x
	var h: float = rect.size.y
	var points: PackedVector2Array = PackedVector2Array()
	points.append(Vector2(x + c, y))
	points.append(Vector2(x + w - c, y))
	points.append(Vector2(x + w, y + c))
	points.append(Vector2(x + w, y + h - c))
	points.append(Vector2(x + w - c, y + h))
	points.append(Vector2(x + c, y + h))
	points.append(Vector2(x, y + h - c))
	points.append(Vector2(x, y + c))
	return points


## Abgerundetes Rechteck mit mehreren Segmenten pro Ecke (90er-Plastik-Look).
static func rounded_points(rect: Rect2, radius: float) -> PackedVector2Array:
	var r: float = clampf(radius, 2.0, minf(rect.size.x, rect.size.y) * 0.5)
	var points: PackedVector2Array = PackedVector2Array()
	var corners: Array[Vector2] = [
		Vector2(rect.position.x + rect.size.x - r, rect.position.y + r),
		Vector2(rect.position.x + rect.size.x - r, rect.position.y + rect.size.y - r),
		Vector2(rect.position.x + r, rect.position.y + rect.size.y - r),
		Vector2(rect.position.x + r, rect.position.y + r)
	]
	var start_angles: Array[float] = [-PI * 0.5, 0.0, PI * 0.5, PI]
	for index: int in range(corners.size()):
		var center: Vector2 = corners[index]
		var start: float = start_angles[index]
		for step: int in range(7):
			var angle: float = start + float(step) * (PI * 0.5) / 6.0
			points.append(center + Vector2(cos(angle), sin(angle)) * r)
	return points


static func closed(points: PackedVector2Array) -> PackedVector2Array:
	var result: PackedVector2Array = points.duplicate()
	if result.size() > 0:
		result.append(result[0])
	return result


static func colors(count: int, color: Color) -> PackedColorArray:
	var result: PackedColorArray = PackedColorArray()
	for i: int in count:
		result.append(color)
	return result


func _draw(to_canvas_item: RID, rect: Rect2) -> void:
	if rect.size.x <= 2.0 or rect.size.y <= 2.0:
		return
	if arcade:
		_draw_arcade(to_canvas_item, rect)
		return

	var r: Rect2 = rect.grow(-0.5)
	var points: PackedVector2Array = bevel_points(r, bevel)
	RenderingServer.canvas_item_add_polygon(
		to_canvas_item, points, colors(points.size(), fill_color)
	)

	if glow:
		var glow_points: PackedVector2Array = closed(points)
		RenderingServer.canvas_item_add_polyline(
			to_canvas_item, glow_points,
			colors(glow_points.size(), WlPalette.alpha(accent, 0.18)),
			border_width * 3.0, true
		)

	var outline: PackedVector2Array = closed(points)
	RenderingServer.canvas_item_add_polyline(
		to_canvas_item, outline, colors(outline.size(), accent), border_width, true
	)

	if inner_line:
		var inner: Rect2 = r.grow(-4.0)
		if inner.size.x > bevel * 2.0 and inner.size.y > bevel * 2.0:
			var inner_points: PackedVector2Array = closed(
				bevel_points(inner, maxf(2.0, bevel * 0.6))
			)
			RenderingServer.canvas_item_add_polyline(
				to_canvas_item, inner_points,
				colors(inner_points.size(), WlPalette.alpha(accent, 0.35)), 1.0, true
			)

	if crosshairs:
		_draw_crosshairs(to_canvas_item, r)


## Chunkiger 90er-Arcade-Rahmen: harter Schlagschatten, Verlaufsfuellung,
## dicke Akzentkante und eine weisse Innenkante oben.
func _draw_arcade(item: RID, rect: Rect2) -> void:
	var shadow: Rect2 = Rect2(
		rect.position + Vector2(0.0, 4.0),
		Vector2(rect.size.x, maxf(rect.size.y - 4.0, 2.0))
	)
	RenderingServer.canvas_item_add_rect(item, shadow, shadow_color)
	var r: Rect2 = rect.grow(-1.0)
	var points: PackedVector2Array = rounded_points(r, 14.0)
	var vertex_colors: PackedColorArray = PackedColorArray()
	for index: int in range(points.size()):
		var top: bool = index < 7 or index >= points.size() - 7
		vertex_colors.append(fill_secondary if top else fill_color)
	RenderingServer.canvas_item_add_polygon(item, points, vertex_colors)
	if glow:
		RenderingServer.canvas_item_add_polyline(
			item, closed(points),
			colors(points.size() + 1, WlPalette.alpha(accent, 0.25)),
			border_width * 2.5, true
		)
	RenderingServer.canvas_item_add_polyline(
		item, closed(points), colors(points.size() + 1, accent), border_width, true
	)
	var highlight_from: Vector2 = r.position + Vector2(18.0, 4.0)
	var highlight_to: Vector2 = Vector2(r.end.x - 18.0, r.position.y + 4.0)
	if highlight_to.x > highlight_from.x:
		RenderingServer.canvas_item_add_line(
			item, highlight_from, highlight_to,
			Color(1.0, 1.0, 1.0, 0.45), 2.0, true
		)


func _draw_crosshairs(item: RID, r: Rect2) -> void:
	var s: float = 7.0
	var color: Color = WlPalette.GRID_STRONG
	var positions: Array[Vector2] = [
		r.position,
		Vector2(r.end.x, r.position.y),
		Vector2(r.position.x, r.end.y),
		r.end,
	]
	for pos: Vector2 in positions:
		var dx: float = -1.0 if pos.x > r.position.x + r.size.x * 0.5 else 1.0
		var dy: float = -1.0 if pos.y > r.position.y + r.size.y * 0.5 else 1.0
		RenderingServer.canvas_item_add_line(
			item, pos + Vector2(dx * 6.0, 0.0), pos + Vector2(dx * (6.0 + s), 0.0), color, 1.0, true
		)
		RenderingServer.canvas_item_add_line(
			item, pos + Vector2(0.0, dy * 6.0), pos + Vector2(0.0, dy * (6.0 + s)), color, 1.0, true
		)


func _get_minimum_size() -> Vector2:
	return Vector2(bevel * 2.0 + padding * 2.0, bevel * 2.0 + padding * 2.0)
