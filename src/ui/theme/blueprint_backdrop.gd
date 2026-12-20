class_name BlueprintBackdrop
extends Control
## Blaupausen-Hintergrund: Raster, Crosshairs und wanderndes Wellenband.
## Nur für Menüs/Overlays. HUD nutzt die statische Variante (animate = false).

@export var grid_step: float = 40.0:
	set(new_value):
		grid_step = maxf(16.0, new_value)
		queue_redraw()
@export var animate: bool = true:
	set(new_value):
		animate = new_value
		set_process(animate)
		queue_redraw()
@export var wave_speed: float = 0.25:
	set(new_value):
		wave_speed = maxf(0.0, new_value)
@export var wave_amplitude: float = 18.0:
	set(new_value):
		wave_amplitude = maxf(0.0, new_value)
		queue_redraw()
## Mitte-90er Wave-Race-64-Variante (alle Menüs), statt Blaupausenraster.
@export var arcade: bool = false:
	set(new_value):
		arcade = new_value
		queue_redraw()
@export var show_waves: bool = true:
	set(new_value):
		show_waves = new_value
		queue_redraw()

## Globaler Motion-Schalter (reduce_motion aus MatchSettings).
static var motion_enabled: bool = true

var _time: float = 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_process(animate)


func _process(delta: float) -> void:
	if not motion_enabled or not is_visible_in_tree():
		return
	_time += delta * wave_speed
	queue_redraw()


func _draw() -> void:
	var s: Vector2 = size
	if s.x <= 0.0 or s.y <= 0.0:
		return
	if arcade:
		_draw_arcade(s)
		return

	draw_rect(Rect2(Vector2.ZERO, s), WlPalette.NAVY)
	var step: float = grid_step
	var x: float = 0.0
	while x <= s.x:
		var color: Color = WlPalette.GRID_STRONG if fmod(x, step * 5.0) < 0.5 else WlPalette.GRID
		draw_line(Vector2(x, 0.0), Vector2(x, s.y), color, 1.0, true)
		x += step
	var y: float = 0.0
	while y <= s.y:
		var color: Color = WlPalette.GRID_STRONG if fmod(y, step * 5.0) < 0.5 else WlPalette.GRID
		draw_line(Vector2(0.0, y), Vector2(s.x, y), color, 1.0, true)
		y += step

	_draw_crosshairs(s)

	if show_waves:
		for row: int in 3:
			var points: PackedVector2Array = PackedVector2Array()
			var base_y: float = s.y * (0.62 + row * 0.09)
			var i: int = 0
			while i <= 48:
				var px: float = s.x * float(i) / 48.0
				var py: float = base_y + sin(px * 0.008 + _time * 2.0 + float(row) * 1.1) * wave_amplitude
				points.append(Vector2(px, py))
				i += 1
			draw_polyline(points, WlPalette.alpha(WlPalette.CYAN, 0.16 - row * 0.035), 1.5, true)


## Sonnenuntergang, gestreifte Sonne, Palmen, Wellen und CRT-Scanlines.
func _draw_arcade(s: Vector2) -> void:
	var bands: Array[Color] = [
		WlPalette.SKY_PURPLE, Color(0.55, 0.16, 0.55),
		WlPalette.HOT_PINK, Color(0.11, 0.65, 0.72), Color(0.04, 0.43, 0.55)
	]
	var band_h: float = s.y / float(bands.size())
	for index: int in range(bands.size()):
		draw_rect(
			Rect2(0.0, float(index) * band_h, s.x, band_h + 1.0), bands[index]
		)
	var radius: float = minf(s.x, s.y) * 0.16
	var sun_center: Vector2 = Vector2(s.x * 0.78, s.y * 0.17)
	draw_circle(sun_center, radius, WlPalette.ORANGE)
	draw_circle(sun_center, radius * 0.86, WlPalette.SUN_YELLOW)
	var stripe_y: float = sun_center.y + radius * 0.25
	while stripe_y < sun_center.y + radius:
		var half_width: float = sqrt(maxf(radius * radius - pow(stripe_y - sun_center.y, 2.0), 0.0))
		draw_rect(
			Rect2(sun_center.x - half_width, stripe_y, half_width * 2.0, radius * 0.09),
			WlPalette.HOT_PINK
		)
		stripe_y += radius * 0.22

	_draw_palm(Vector2(s.x * 0.09, s.y), minf(s.x, s.y) * 0.0011)
	_draw_palm(Vector2(s.x * 0.91, s.y), minf(s.x, s.y) * 0.0011)

	if show_waves:
		for row: int in range(3):
			var points: PackedVector2Array = PackedVector2Array()
			var base_y: float = s.y * (0.62 + row * 0.11)
			var index: int = 0
			while index <= 32:
				var px: float = s.x * float(index) / 32.0
				var py: float = base_y + sin(px * 0.012 + _time * 2.0 + float(row)) * 12.0
				points.append(Vector2(px, py))
				index += 1
			points.append(Vector2(s.x, s.y))
			points.append(Vector2(0.0, s.y))
			var water_color: Color = Color(0.06, 0.45, 0.57).lerp(
				Color(0.37, 0.84, 0.82), float(row) / 3.0
			)
			draw_colored_polygon(points, water_color)

	var checker_size: float = 16.0
	var checker_y: float = s.y - checker_size
	var index_x: int = 0
	while index_x * checker_size < s.x:
		if index_x % 2 == 0:
			draw_rect(
				Rect2(float(index_x) * checker_size, checker_y, checker_size, checker_size),
				Color(1.0, 1.0, 1.0, 0.18)
			)
		index_x += 1

	var y: float = 0.0
	while y < s.y:
		draw_line(Vector2(0.0, y), Vector2(s.x, y), Color(0.0, 0.0, 0.0, 0.12), 1.0, true)
		y += 3.0


## Kleine Palm-Silhouette am unteren Rand (prozedural, kein Bildasset).
func _draw_palm(base: Vector2, scale: float) -> void:
	var color: Color = Color(0.05, 0.16, 0.28, 0.8)
	var trunk: PackedVector2Array = PackedVector2Array([
		base, base + Vector2(6.0 * scale, -60.0 * scale),
		base + Vector2(12.0 * scale, -110.0 * scale)
	])
	draw_polyline(trunk, color, maxf(2.0, 5.0 * scale), true)
	var crown: Vector2 = trunk[2]
	for angle: float in [-2.6, -1.9, -1.2, -0.5, 0.3, 1.0]:
		var tip: Vector2 = crown + Vector2(cos(angle), sin(angle)) * 34.0 * scale
		draw_polyline(
			PackedVector2Array([crown, crown.lerp(tip, 0.55) + Vector2(0.0, 8.0 * scale), tip]),
			color, maxf(1.5, 3.0 * scale), true
		)


func _draw_crosshairs(s: Vector2) -> void:
	var len: float = 14.0
	var pad: float = 18.0
	var color: Color = WlPalette.GRID_STRONG
	draw_line(Vector2(pad, 0.0), Vector2(pad, len), color, 1.0, true)
	draw_line(Vector2(0.0, pad), Vector2(len, pad), color, 1.0, true)
	draw_line(Vector2(s.x - pad, 0.0), Vector2(s.x - pad, len), color, 1.0, true)
	draw_line(Vector2(s.x, pad), Vector2(s.x - len, pad), color, 1.0, true)
	draw_line(Vector2(pad, s.y), Vector2(pad, s.y - len), color, 1.0, true)
	draw_line(Vector2(0.0, s.y - pad), Vector2(len, s.y - pad), color, 1.0, true)
	draw_line(Vector2(s.x - pad, s.y), Vector2(s.x - pad, s.y - len), color, 1.0, true)
	draw_line(Vector2(s.x, s.y - pad), Vector2(s.x - len, s.y - pad), color, 1.0, true)
