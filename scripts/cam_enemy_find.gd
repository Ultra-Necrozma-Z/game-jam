extends Node2D

@onready var cameras: Node = $"../cameras"
@onready var move_timer: Timer = $move_timer
@onready var hide2seek: Timer = $hide2seek
@onready var sprite_cam_1: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_1"
@onready var sprite_cam_2: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_2"
@onready var sprite_cam_3: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_3"
@onready var sprite_cam_4: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_4"
@onready var finded: Button = $"../CanvasModulate/ui/camera/hide_sprite_enemy/finded"

var current_cam:int = 0
var happy:bool = true
var killed:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	move_timer.start()
	move_timer.timeout.connect(find_me)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed:
		if hide2seek.is_stopped() and !happy:
			ded()
		if current_cam == cameras.cam_num and finded.is_hovered():
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
			happy = true
			current_cam = 0
		if current_cam !=  cameras.cam_num:
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
		if current_cam == 1 and cameras.cam_num == 1:
			finded.global_position = sprite_cam_1.global_position + Vector2(-77, -60)
			sprite_cam_1.visible = true
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
		if current_cam == 2 and cameras.cam_num == 2:
			finded.global_position = sprite_cam_2.global_position + Vector2(-77, -60)
			sprite_cam_1.visible = false
			sprite_cam_2.visible = true
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
		if current_cam == 3 and cameras.cam_num == 3:
			finded.global_position = sprite_cam_3.global_position + Vector2(-77, -60)
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = true
			sprite_cam_4.visible = false
		if current_cam == 4 and cameras.cam_num == 4:
			finded.global_position = sprite_cam_4.global_position + Vector2(-77, -60)
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = true
		if !hide2seek.is_stopped():
			finded.disabled = false
		elif hide2seek.is_stopped():
			finded.disabled = true
func find_me():
	if killed:
		pass
	else:
		var move_chance = randi_range(1, 3)
		if move_chance == 1:
			print("oh ima ima imaima")
			current_cam = randi_range(1, 4)
			hide2seek.start()
			happy = false
			await hide2seek.timeout
			if !killed:
				move_timer.start()
		else:
			move_timer.start()

func ded():
	killed = true
	print("finded found uuuuuuu")
