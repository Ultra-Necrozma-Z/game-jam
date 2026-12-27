extends Node2D

@onready var timer: Timer = $Timer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var deathtimer: Timer = $deathtimer
@onready var la_curtains: Node = $"../la curtains"
@onready var grace: Timer = $grace
@onready var oh: AudioStreamPlayer2D = $OH
#oh nah aint no way this nigga dont even got a parry i am NOT finishing this man :laughing:
var killed:bool = false
var choose_your_door:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(call_them_curtains)
	if Globals.current_hour >= 400:
		timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed:
		if choose_your_door == false:
			if !deathtimer.is_stopped() and la_curtains.curt:
				ded()
		elif choose_your_door == true:
			if !deathtimer.is_stopped() and !la_curtains.curt:
				ded()

func call_them_curtains():
	if !killed:
		var do_u_get_it = randi_range(1,3)
		if do_u_get_it == 1:
			print("never fear, for i am here")
			var open_close = randi_range(1,2)
			sprite_2d.visible = true
			if open_close == 1:
				sprite_2d.flip_v = false
				choose_your_door = false
			if open_close == 2:
				sprite_2d.flip_v = true
				choose_your_door = true
			grace.start()
			await grace.timeout
			deathtimer.start()
			if !killed:
				timer.start()
		else:
			timer.start()

func ded():
	print("U DEAD BOIII")
	timer.stop()
	killed = true
