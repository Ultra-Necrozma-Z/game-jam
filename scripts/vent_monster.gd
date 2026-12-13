extends Node2D
@onready var timer: Timer = $Timer
@onready var death_timer: Timer = $death_timer
@onready var tickle_time: Button = $tickle_time
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var tickles: Timer = $tickles
@onready var squishy: AnimationPlayer = $squishy
@onready var fader: AnimationPlayer = $fader
@onready var parry_time: Timer = $parry_time
@onready var parry: Node = $"../PARRY"
@onready var sorry_guys_mb: ColorRect = $"../CanvasModulate/ui/sorry guys mb"
@onready var cd: Timer = $cd
@onready var trapdoor_jscr: Sprite2D = $"../CanvasModulate/ui/jumpscares/trapdoor_jscr"
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var parried:bool = false
var angry:bool = false
var click_amount:int = 0
var killed:bool = false

func _ready() -> void:
	timer.timeout.connect(monster_mash)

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
		if angry and click_amount == 0:
			fader.play("fades")
			tickle_time.visible = false
			angry = false
		if death_timer.is_stopped() and angry:
			ded()


func monster_mash():
	if !killed:
		print("the midnight smash")
		var to_mash_or_not_to_mash = randi_range(1, 3)
		if to_mash_or_not_to_mash == 1:
			print("tickle em!")
			sprite_2d.modulate.a = 1
			sprite_2d.visible = true
			tickle_time.visible = true
			click_amount = randi_range(5, 7)
			angry = true
			death_timer.paused = false
			death_timer.start()
			await death_timer.timeout
			print("quite")
			if !killed:
				timer.start()
		else:
			timer.start()

func _on_tickle_time_pressed() -> void:
	if click_amount > 0:
		death_timer.paused = true
		click_amount -= 1
		sprite_2d.rotation_degrees = randi_range(-10,10)
		var affect = randi_range(1,2)
		if affect == 1 and !fader.is_playing():
			squishy.play("squash+stretch")
		elif affect == 2 and !fader.is_playing():
			squishy.play("stretch+squash")
		tickles.start()
		await tickles.timeout
		sprite_2d.rotation_degrees = 0
		death_timer.paused = false

func ded():
	sprite_2d.visible = false
	click_amount = 0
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
			angry = false
			Globals.parry_amount += 1
			sorry_guys_mb.visible = false
			trapdoor_jscr.visible = false
			Globals.jumpscared = false
			parried = false
			cd.start()
			await cd.timeout
			timer.start()
			killed = false
		elif !parried:
			print("tickled 2 death")
			killed = false
			trapdoor_jscr.visible = false
			Globals.is_dead = true
	else:
		killed = false
		timer.start()
