extends Node2D
@onready var timer: Timer = $Timer
@onready var death_timer: Timer = $death_timer
@onready var tickle_time: Button = $tickle_time
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var tickles: Timer = $tickles
@onready var squishy: AnimationPlayer = $squishy
@onready var fader: AnimationPlayer = $fader

var angry:bool = false
var click_amount:int = 1
var killed:bool = false

func _ready() -> void:
	timer.start()
	timer.timeout.connect(monster_mash)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed:
		if angry and click_amount == 0:
			fader.play("fades")
			tickle_time.visible = false
			angry = false
			death_timer.stop()
		if death_timer.is_stopped() and angry:
			ded()


func monster_mash():
	if !killed:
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
			if !killed:
				timer.start()
		else:
			timer.start()

func _on_tickle_time_pressed() -> void:
	if click_amount > 0:
		death_timer.paused = true
		print(click_amount)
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
	tickle_time.visible = false
	timer.stop()
	killed = true
	print("why no tickles :(")
