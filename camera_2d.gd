extends Camera2D

@export var pan_speed: float = 300.0
@export var edge_scroll_speed: float = 200.0
@export var edge_margin: float = 50.0
@export var zoom_speed: float = 0.1
@export var min_zoom: float = 0.1
@export var max_zoom: float = 1.0

var is_dragging: bool = false
var drag_start_pos: Vector2 = Vector2.ZERO
var camera_start_pos: Vector2 = Vector2.ZERO

func _ready():
	global_position = Vector2.ZERO

func _process(delta):
	var input_direction = Vector2.ZERO
	
	# Arrow key input
	if Input.is_action_pressed("ui_right"):
		input_direction.x += 1
	if Input.is_action_pressed("ui_left"):
		input_direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		input_direction.y += 1
	if Input.is_action_pressed("ui_up"):
		input_direction.y -= 1
	
	# Edge scrolling
	var mouse_pos = get_global_mouse_position()
	var viewport_size = get_viewport().get_visible_rect().size
	var camera_zoom_factor = 1.0 / zoom.x
	var viewport_half = viewport_size * camera_zoom_factor * 0.5
	var adjusted_edge_speed = edge_scroll_speed / zoom.x
	
	if mouse_pos.x < global_position.x - viewport_half.x + edge_margin:
		input_direction.x -= 1
	elif mouse_pos.x > global_position.x + viewport_half.x - edge_margin:
		input_direction.x += 1
	
	if mouse_pos.y < global_position.y - viewport_half.y + edge_margin:
		input_direction.y -= 1
	elif mouse_pos.y > global_position.y + viewport_half.y - edge_margin:
		input_direction.y += 1
	
	# Apply movement (speed scales with zoom)
	if input_direction.length() > 0:
		input_direction = input_direction.normalized()
		var adjusted_pan_speed = pan_speed / zoom.x
		global_position += input_direction * adjusted_pan_speed * delta
	
	# Middle click drag
	if is_dragging:
		var current_mouse_pos = get_global_mouse_position()
		var drag_offset = drag_start_pos - current_mouse_pos
		global_position = camera_start_pos + drag_offset

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_MIDDLE:
			if event.pressed:
				is_dragging = true
				drag_start_pos = get_global_mouse_position()
				camera_start_pos = global_position
			else:
				is_dragging = false
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_UP:
		zoom.x = clamp(zoom.x + zoom_speed, min_zoom, max_zoom)
		zoom.y = zoom.x
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
		zoom.x = clamp(zoom.x - zoom_speed, min_zoom, max_zoom)
		zoom.y = zoom.x
