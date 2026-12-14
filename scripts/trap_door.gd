extends StaticBody2D

@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var area_2d: Area2D = $"../flashbang/Area2D"      
@onready var deathtimer: Timer = $deathtimer
@onready var trapdoorsprites: AnimatedSprite2D = $trapdoorsprites
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"
@onready var parry_time: Timer = $parry_time
@onready var cd: Timer = $cd
@onready var parry: Node = $"../PARRY"
@onready var death_anim: AnimationPlayer = $death_anim
@onready var skelle_jscr: AnimatedSprite2D = $"../CanvasModulate/ui/jumpscares/skelle_jscr"
@onready var creek_sound: AudioStreamPlayer2D = $creek_sound
@onready var OH: AudioStreamPlayer2D = $OH

var started:bool = false
var sans:bool = false
var is_happy:bool = true
var killed:bool = false
var parried:bool = false

func _ready() -> void:
	timer.timeout.connect(move_check)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
		OH.play()
		skelle_jscr.animation = "PARRIED"
		sorry_guys_mb.visible = true
		parry.parry_cd.stop()
		parry.cd = false
		Globals.hitstop_short()
		parried = true
		parry_time.stop()
		await parry.parryin.timeout
		parry_time.timeout.emit()
	if !killed:
		if deathtimer.is_stopped() and !is_happy:
			ded()
	if Globals.current_hour >= 1 and !started:
		started = true
		timer.start()

func move_check():
	if !killed or Globals.is_dead:
		var check_if_comes = randi_range(1, 3)
		if check_if_comes == 1:
			var sans_check = randi_range(1, 2)
			creek_sound.play()
			if sans_check == 1: 
				trapdoorsprites.play("no ball")
				sans = true
				deathtimer.start()
			elif sans_check == 2: 
				sans = false
				is_happy = false
				trapdoorsprites.play("eyeball")
				deathtimer.start(4)
			collision_shape_2d.disabled = false
			await deathtimer.timeout
			if !killed:
				if sans_check == 1:
					trapdoorsprites.play("bye bye there")
				collision_shape_2d.disabled = true
				timer.start()
		else:
			timer.start()

func ded():
	trapdoorsprites.animation = "default"
	collision_shape_2d.disabled = true
	deathtimer.stop()
	killed = true
	if Globals.jumpscared == false:
		Globals.jumpscared = true
		if Globals.parry_amount == 0:
			parry_time.start()
			death_anim.play("killing")
			skelle_jscr.play("boutta_kill")
		elif Globals.parry_amount <= 1:
			parry_time.start(0.7)
			death_anim.play("killing",-1, 1.0 / 0.7)
			skelle_jscr.play("boutta_kill", 1.3)
		elif Globals.parry_amount == 2:
			parry_time.start(0.5)
			death_anim.play("killing", -1, 1 / .5)
			skelle_jscr.play("boutta_kill", 1.5)
		elif Globals.parry_amount >= 3:
			parry_time.start(0.3)
			death_anim.play("killing",-1, 1.0 / 0.3)
			skelle_jscr.play("boutta_kill", 1.7)
		skelle_jscr.visible = true
		skelle_jscr.modulate.a = 1
		await parry_time.timeout
		if parried:
			Globals.parry_amount += 1
			skelle_jscr.animation = "RUN"
			death_anim.play("fading_lowk_got_taper")
			is_happy = true
			sorry_guys_mb.visible = false
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			skelle_jscr.position.y = 1000.0
			timer.start()
			killed = false
		elif !parried:
			killed = false
			skelle_jscr.play("kill")
			await skelle_jscr.animation_finished
			skelle_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		timer.start()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "trap_door_enemy" and collision_shape_2d.disabled == false and sans:
		ded()
	elif body.name == "trap_door_enemy" and collision_shape_2d.disabled == false and !sans:
		is_happy = true
		trapdoorsprites.play("bye bye there")
		
