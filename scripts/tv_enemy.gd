extends Node2D
@onready var timer: Timer = $Timer
@onready var grace: Timer = $grace
@onready var deathtimer: Timer = $deathtimer
@onready var mask_logic: Node = $"../mask_logic"
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var stage_areas: Node = $"../stage_areas"
@onready var parry: Node = $"../PARRY"
@onready var cd: Timer = $cd
@onready var parry_time: Timer = $parry_time
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var trapdoor_jscr: Sprite2D = $"../CanvasModulate/ui/jumpscares/trapdoor_jscr"
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"

var killed:bool = false
var parried:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globals.current_hour <= 2:
		timer.start()
	timer.timeout.connect(attack)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !parry.parryin.is_stopped() and !parry_time.is_stopped():
		sorry_guys_mb.visible = true
		parry.parry_cd.stop()
		parry.cd = false
		parried = true
		parry_time.stop()
		Globals.hitstop_short()
		await parry.parryin.timeout
		parry_time.timeout.emit()
	if !killed:
		if !deathtimer.is_stopped() and !mask_logic.mask_on and stage_areas.room == 2:
			deathtimer.stop()
			deathtimer.timeout.emit()
			winner()

func attack():
	var attack_chance = randi_range(1,3)
	if attack_chance == 1:
		sprite_2d.visible = true
		grace.start()
		await grace.timeout
		deathtimer.start()
		await deathtimer.timeout
		if !killed:
			sprite_2d.visible = false
			timer.start()
	else:
		timer.start()

func winner():
	sprite_2d.visible = false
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
			Globals.parry_amount += 1
			trapdoor_jscr.visible = false# <<<<-----
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			timer.start()
			killed = false
		elif !parried:
			print("YARRR GET PIRATED")
			killed = false
			trapdoor_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		timer.start()
