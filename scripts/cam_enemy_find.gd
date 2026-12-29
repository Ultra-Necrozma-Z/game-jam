extends Node2D

@onready var cameras: Node = $"../cameras"
@onready var move_timer: Timer = $move_timer
@onready var hide2seek: Timer = $hide2seek
@onready var sprite_cam_1: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_1"
@onready var sprite_cam_2: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_2"
@onready var sprite_cam_3: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_3"
@onready var sprite_cam_4: Sprite2D = $"../CanvasModulate/ui/camera/hide_sprite_enemy/sprite_cam_4"
@onready var finded: Button = $"../CanvasModulate/ui/camera/hide_sprite_enemy/finded"
@onready var cd: Timer = $cd
@onready var parry_time: Timer = $parry_time
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"
@onready var death_anim: AnimationPlayer = $death_anim
@onready var ghostgirl_jscr: AnimatedSprite2D = $"../CanvasModulate/ui/jumpscares/Ghostgirl_jscr"
@onready var parry: Node = $"../PARRY"
@onready var girl_1: AudioStreamPlayer2D = $girl1
@onready var girl_2: AudioStreamPlayer2D = $girl2
@onready var girl_3: AudioStreamPlayer2D = $girl3
@onready var oh: AudioStreamPlayer2D = $OH
@onready var energ: Node2D = $"../energ"

var current_cam:int = 0
var happy:bool = true
var killed:bool = false
var parried:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	move_timer.start()
	move_timer.timeout.connect(find_me)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:

	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
		oh.play()
		sorry_guys_mb.visible = true
		ghostgirl_jscr.animation = "PARRIED"
		parry.parry_cd.stop()
		parry.cd = false
		parried = true
		parry_time.stop()
		Globals.hitstop_short()
		await parry.parryin.timeout
		parry_time.timeout.emit()
	if !killed:
		if hide2seek.is_stopped() and !happy and !killed:
			ded()
		if current_cam == cameras.cam_num and finded.is_hovered() and !energ.powerout:
			sprite_cam_1.visible = false
			sprite_cam_2.visible = false
			sprite_cam_3.visible = false
			sprite_cam_4.visible = false
			happy = true
			current_cam = 0
		if current_cam != cameras.cam_num or killed:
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
		return
	if Globals.is_dead:
		return
	else:
		var move_chance = randi_range(1, 3)
		if move_chance == 1:
			var audio_choice = randi_range(1,3)
			current_cam = randi_range(1, 4)
			if audio_choice == 1:
				girl_1.play()
				await girl_1.finished
			elif audio_choice == 2:
				girl_2.play()
				await girl_2.finished
			elif audio_choice == 3:
				girl_3.play()
				await girl_3.finished
			hide2seek.start()
			happy = false
			await hide2seek.timeout
			if !killed:
				move_timer.start()
		else:
			move_timer.start()

func ded():
	killed = true
	print(Globals.jumpscared)
	current_cam = 0
	if Globals.jumpscared == false:
		Globals.jumpscared = true
		print("ya papi")
		if Globals.parry_amount <= 0:
			death_anim.play("killing")
			ghostgirl_jscr.play("boutta_kill")
			parry_time.start()
		elif Globals.parry_amount == 1:
			parry_time.start(0.7)
			death_anim.play("killing", -1, 1.0 / 0.7)
			ghostgirl_jscr.play("boutta_kill", 1.3)
		elif Globals.parry_amount == 2:
			parry_time.start(0.5)
			death_anim.play("killing", -1, 1.0 / 0.5)
			ghostgirl_jscr.play("boutta_kill", 1.5)
		elif Globals.parry_amount >= 3:
			parry_time.start(0.3)
			death_anim.play("killing", -1, 1.0 / 0.3)
			ghostgirl_jscr.play("boutta_kill", 1.7)
		ghostgirl_jscr.modulate.a = 1
		ghostgirl_jscr.visible = true
		await parry_time.timeout
		if parried:
			sorry_guys_mb.visible = false
			happy = true
			Globals.parry_amount += 1
			death_anim.play("imagin_if_ninja_got_a_low_taper_faaaade")
			ghostgirl_jscr.animation = "RUN"
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			ghostgirl_jscr.position.y = 855.0
			move_timer.start()
			killed = false
		elif !parried:
			killed = false
			ghostgirl_jscr.play("kill")
			await ghostgirl_jscr.animation_finished
			ghostgirl_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		move_timer.start()
