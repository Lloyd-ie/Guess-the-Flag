extends Control
## Animated atlas background for the main menu (Godot 4).
## Attach to a Control node set to Full Rect, with the PNGs in res://assets/bg/

const DIR := "res://assets/background/bg/"
const MARGIN := Vector2(60, 60)   # the grid/land images are 120px bigger than the screen

var _grid: TextureRect
var _land: TextureRect
var _compass_big: TextureRect
var _compass_small: TextureRect
var _t := 0.0

func _ready() -> void:
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	# Layers are added from back to front.
	_make_layer("bg_base.png", Vector2.ZERO)
	_grid = _make_layer("bg_grid.png", -MARGIN)
	_land = _make_layer("bg_land.png", -MARGIN)
	_compass_big = _make_layer("bg_compass.png", Vector2(110, 610), true)
	_compass_small = _make_layer("bg_compass_small.png", Vector2(1180, 70), true)
	_make_layer("bg_overlay.png", Vector2.ZERO)

func _make_layer(file: String, pos: Vector2, centered := false) -> TextureRect:
	var rect := TextureRect.new()
	rect.texture = load(DIR + file)
	rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rect.stretch_mode = TextureRect.STRETCH_SCALE
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.size = rect.texture.get_size()
	rect.pivot_offset = rect.size / 2.0
	rect.position = pos - (rect.size / 2.0 if centered else Vector2.ZERO)
	add_child(rect)
	return rect

func _process(delta: float) -> void:
	_t += delta
	# Grid and land drift slowly in opposite directions (parallax feel).
	_grid.position = -MARGIN + Vector2(sin(_t * 0.15) * 30.0, cos(_t * 0.11) * 20.0)
	_land.position = -MARGIN + Vector2(-sin(_t * 0.10 + 1.0) * 45.0, cos(_t * 0.08 + 0.5) * 28.0)
	# Compasses sway like a real needle settling.
	_compass_big.rotation = sin(_t * 0.35) * 0.25
	_compass_small.rotation = -sin(_t * 0.30) * 0.25
