extends Node2D

var parried:bool = false
var killed:bool = false
var current_cam_num:int = 1
@onready var move_timer: Timer = $move_timer
@onready var cameras: Node = $"../cameras"
@onready var sprite_cam_1: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_1"
@onready var sprite_cam_2: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_2"
@onready var sprite_cam_3: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_3"
@onready var sprite_cam_4: Sprite2D = $"../CanvasModulate/ui/camera/moveing_enemy_sprite/sprite_cam_4"
@onready var parry: Node = $"../PARRY"
@onready var cd: Timer = $cd
@onready var parry_time: Timer = $parry_time
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"
@onready var trapdoor_jscr: Sprite2D = $"../CanvasModulate/ui/jumpscares/trapdoor_jscr"
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	if Globals.current_hour >= 2:
		move_timer.start()
	move_timer.timeout.connect(move_it)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
		print(" GO AND TRY TO STOP ME")
		sorry_guys_mb.visible = true
		parry.parry_cd.stop()
		parry.cd = false
		parried = true
		parry_time.stop()
		Globals.hitstop_short()
		await parry.parryin.timeout
		parry_time.timeout.emit()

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
	if !killed:
		if Globals.current_hour >= 0:
			var move_chance = randi_range(1, 2)
			if move_chance == 1:
				print("chungus")
				if current_cam_num < 5:
					current_cam_num += 1
					move_timer.start()
					
				else:
					ded()
			else:
				move_timer.start()

func ded():
	killed = true
	if Globals.jumpscared == false:
		Globals.jumpscared = true
		if Globals.parry_amount == 0:
			animation_player.play("DICK IN ME RN")# THIS MUST BE CHANGED HAAAHHAHHAHAAHAHAHAHA
			parry_time.start()
		elif Globals.parry_amount == 1:
			parry_time.start(0.7)
			animation_player.play("DICK IN ME RN", -1, 1.0 / 0.7)# CHANGE THIS WEHN YES 
		elif Globals.parry_amount == 2:
			parry_time.start(0.5)
			animation_player.play("DICK IN ME RN", -1, 1.0 / 0.5)# THIS TOOOOOOOO
		elif Globals.parry_amount == 3:
			parry_time.start(0.3)
			animation_player.play("DICK IN ME RN", -1, 1.0 / 0.3)# THIS AS WELL
		trapdoor_jscr.visible = true
		print(parry_time.time_left)
		await parry_time.timeout
		if parried:
			print("SYSIPHYS FOOLHARDY")
			sorry_guys_mb.visible = false
			current_cam_num = 2
			Globals.parry_amount += 1
			trapdoor_jscr.visible = false# <<<<-----
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			move_timer.start()
			killed = false
		elif !parried:
			print("SCHMOOVER MADE SOME MOOOOVES")
			killed = false
			trapdoor_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		move_timer.start()
