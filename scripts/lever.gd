extends Node2D

@onready var lever: Node2D = $"."
@onready var lever_sprite: Sprite2D = $lever_sprite
@onready var area_2d: Area2D = $Area2D
@onready var woag: AudioStreamPlayer2D = $"../../energ/woag"

var playing:bool = false
var target_rotate = 100
var power:bool = false
var dragging:bool = false
var mouseclick:bool = false

func _physics_process(_delta: float) -> void:
	if abs(lever_sprite.global_rotation_degrees - target_rotate) <= 20:
		power = true
		target_rotate = randi_range(0, 180)
	if !dragging:
		woag.stop()
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				dragging = true
			else:
				dragging = false 
				mouseclick = false
				lever_sprite.reparent(lever)

	if dragging and mouseclick:
		lever_sprite.reparent(area_2d)
		area_2d.look_at(get_global_mouse_position())

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				mouseclick = true
