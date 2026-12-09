extends StaticBody2D

@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var area_2d: Area2D = $"../flashbang/Area2D"      
@onready var deathtimer: Timer = $deathtimer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"
@onready var parry_time: Timer = $parry_time
@onready var cd: Timer = $cd
@onready var parry: Node = $"../PARRY"
@onready var trapdoor_jscr: Sprite2D = $"../CanvasModulate/ui/jumpscares/trapdoor_jscr"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var sans:bool = false
var is_happy:bool = true
var killed:bool = false
var parried:bool = false

func _ready() -> void:
	timer.timeout.connect(move_check)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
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

func move_check():
	if !killed:
		var check_if_comes = randi_range(1, 3)
		if check_if_comes == 1:
			sprite_2d.visible = true
			var sans_check = randi_range(1, 2)
			if sans_check == 1: 
				sans = true
				deathtimer.start()
			elif sans_check == 2: 
				sans = false
				is_happy = false
				sprite_2d.flip_v = true
				deathtimer.start(5)
			collision_shape_2d.disabled = false
			await deathtimer.timeout
			if !killed:
				sprite_2d.flip_v = false
				sprite_2d.visible = false
				deathtimer.stop()
				collision_shape_2d.disabled = true
				timer.start()
		else:
			timer.start()

func ded():
	collision_shape_2d.disabled = true
	sprite_2d.visible = false
	killed = true
	if Globals.jumpscared == false:
		Globals.jumpscared = true
		if Globals.parry_amount == 0:
			parry_time.start()
			animation_player.play("DICK IN ME RN")# THIS MUST BE CHANGED HAAAHHAHHAHAAHAHAHAHA
		elif Globals.parry_amount == 1:
			parry_time.start(0.7)
			animation_player.play("DICK IN ME RN", -1, 1.0 / 0.7)# CHANGE THIS WEHN YES 
		elif Globals.parry_amount == 2:
			parry_time.start(0.5)
			animation_player.play("DICK IN ME RN", -1, 1.0 / 0.5)# THIS TOOOOOOOO
		elif Globals.parry_amount == 3:
			parry_time.start(0.3)
			animation_player.play("DICK IN ME RN", -1, 1.0 / 0.3)# THIS AS WELL
		trapdoor_jscr.visible = true#u already know ts is getting changed
		await parry_time.timeout
		if parried:
			Globals.parry_amount += 1
			is_happy = true
			sorry_guys_mb.visible = false
			trapdoor_jscr.visible = false
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			timer.start()
			killed = false
		elif !parried:
			killed = false
			trapdoor_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		timer.start()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "trap_door_enemy" and collision_shape_2d.disabled == false and sans:
		ded()
	elif body.name == "trap_door_enemy" and collision_shape_2d.disabled == false and !sans:
		is_happy = true
		
