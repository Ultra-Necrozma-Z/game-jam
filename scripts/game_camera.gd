extends Camera2D
@onready var scroll_l: Area2D = $"../scroll_L"
@onready var scroll_r: Area2D = $"../scroll_R"
@onready var camera: Sprite2D = $"../camera"
@onready var lever: Node2D = $"../../../generator room/lever"

var pos:int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scroll_l.mouse_entered.connect(move_left)
	scroll_r.mouse_entered.connect(move_right)
	scroll_l.mouse_exited.connect(stop)
	scroll_r.mouse_exited.connect(stop)

func _process(delta: float) -> void:
	if camera.visible == false and lever.dragging == false:
		if pos == 1 and position.x > 420:
			position.x -= delta * 1000
		
		elif pos == -1 and position.x < 800:
			position.x += delta * 1000
		
		elif pos == 0:
			position.x += 0

func move_left():
	pos = 1

func move_right():
	pos = -1

func stop():
	pos = 0
