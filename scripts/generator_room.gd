extends Node
@onready var to_gen: Button = $"to gen"
@onready var camera_2d: Camera2D = $"../CanvasModulate/ui/Camera2D"
@onready var to_office: Button = $"to office"
@onready var cameras: Node = $"../cameras"
var room:int = 2

func _physics_process(_delta: float) -> void:
	if camera_2d.position.y == 1000:
		room = 1
	if camera_2d.position.y == 325:
		room = 2
	if camera_2d.position.y == 1675:
		room = 3

func _on_to_gen_pressed() -> void:
	if !cameras.cams:
		camera_2d.position.y = 1000

func _on_to_office_pressed() -> void:
	if !cameras.cams:
		camera_2d.position.y = 325


func _on_to_vent_pressed() -> void:
	if !cameras.cams:
		camera_2d.position.y = 1675


func _on_to_office_2_pressed() -> void:
	if !cameras.cams:
		camera_2d.position.y = 325
