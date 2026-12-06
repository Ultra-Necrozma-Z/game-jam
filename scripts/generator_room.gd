extends Node
@onready var to_gen: Button = $"to gen"
@onready var camera_2d: Camera2D = $"../CanvasModulate/ui/Camera2D"
@onready var to_office: Button = $"to office"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	to_gen.pressed.connect(move2gen)
	to_office.pressed.connect(move2office)

func move2gen():
	camera_2d.position.y = 1000

func move2office():
	camera_2d.position.y = 325
