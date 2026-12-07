extends Node2D
var current_cam_num:int = 1
@onready var move_timer: Timer = $move_timer
@onready var cameras: Node = $"../cameras"
@onready var sprite_cam_1: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_1"
@onready var sprite_cam_2: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_2"
@onready var sprite_cam_3: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_3"
@onready var sprite_cam_4: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_4"


func _ready() -> void:
	move_timer.start()
	move_timer.timeout.connect(move_it)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if cameras.cams:
		if current_cam_num == cameras.cam_num:
			move_timer.start()

		if current_cam_num !=  cameras.cam_num:
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
		if current_cam_num == 1 and cameras.cam_num == 1:
			sprite_cam_1.visible = true
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
		if current_cam_num == 2 and cameras.cam_num == 2:
			sprite_cam_1.visible = false
			sprite_cam_2.visible = true
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
		if current_cam_num == 3 and cameras.cam_num == 3:
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = true
			sprite_cam_4.visible = false
		if current_cam_num == 4 and cameras.cam_num == 4:
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = true

func move_it():
	var move_chance = randi_range(1, 2)
	if move_chance == 1:
		print("chungus")
		if current_cam_num < 5:
			current_cam_num += 1
			move_timer.start()
			
		else:
			killed()
	else:
		move_timer.start()

func killed():
	print("shcmooved into ur office")
