extends Node2D

var parried:bool = false
var killed:bool = false
var current_cam_num:int = 0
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
@onready var death_anim: AnimationPlayer = $death_anim
@onready var ball: AnimatedSprite2D = $"../CanvasModulate/ui/jumpscares/ball"
@onready var oh: AudioStreamPlayer2D = $OH
@onready var moevesou: AudioStreamPlayer2D = $moevesou
@onready var moevesou_2: AudioStreamPlayer2D = $moevesou2

var started:bool = false

func _ready() -> void:
	move_timer.timeout.connect(move_it)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed and current_cam_num == 5:
		ded()
	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
		oh.play()
		ball.animation = "parr"
		sorry_guys_mb.visible = true
		parry.parry_cd.stop()
		parry.cd = false
		parried = true
		parry_time.stop()
		Globals.hitstop_short()
		await parry.parryin.timeout
		parry_time.timeout.emit()
	if Globals.current_hour >= 2 and !started:
		started = true
		current_cam_num = 1
		move_timer.start()
	if cameras.cams:
		if current_cam_num == cameras.cam_num and Globals.current_hour >= 2:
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
	if !killed or Globals.is_dead:
		if Globals.current_hour >= 0:
			var mus = randi_range(1,2)
			var move_chance = randi_range(1, 2)
			if move_chance == 1:
				if current_cam_num != 4:
					if mus == 1:
						moevesou.play()
					if mus == 2:
						moevesou_2.play()
				if current_cam_num < 5:
					current_cam_num += 1
					move_timer.start()
					
			else:
				move_timer.start()

func ded():
	killed = true
	if Globals.jumpscared == false:
		Globals.jumpscared = true
		if Globals.parry_amount <= 0:
			death_anim.play("slide")# THIS MUST BE CHANGED HAAAHHAHHAHAAHAHAHAHA
			parry_time.start()
			ball.play("bout")
		elif Globals.parry_amount == 1:
			parry_time.start(0.7)
			death_anim.play("slide", -1, 1.0 / 0.7)# CHANGE THIS WEHN YES 
			ball.play("bout", 1.3)
		elif Globals.parry_amount == 2:
			parry_time.start(0.5)
			death_anim.play("slide", -1, 1.0 / 0.5)# THIS TOOOOOOOO
			ball.play("bout", 1.5)
		elif Globals.parry_amount >= 3:
			parry_time.start(0.3)
			death_anim.play("slide", -1, 1.0 / 0.3)# THIS AS WELL
			ball.play("bout", 1.7)
		ball.visible = true
		ball.modulate.a = 1
		print(parry_time.time_left)
		await parry_time.timeout
		if parried:
			sorry_guys_mb.visible = false
			ball.animation = "run"
			current_cam_num = 2
			Globals.parry_amount += 1
			ball.visible = false# <<<<-----
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			ball.position.y = 811.0
			move_timer.start()
			killed = false
		elif !parried:
			ball.play("kil")
			await ball.animation_finished
			killed = false
			ball.visible = false
			Globals.is_dead = true
	else:
		killed = false
		move_timer.start()
