extends Node2D
@onready var timer: Timer = $Timer
@onready var grace: Timer = $grace
@onready var deathtimer: Timer = $deathtimer
@onready var mask_logic: Node = $"../mask_logic"
var killed:bool = false
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var generator_room: Node = $"../generator room"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(generator_room.room)
	timer.start()
	timer.timeout.connect(attack)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed:
		if !deathtimer.is_stopped() and !mask_logic.mask_on and generator_room.room == 2:
			winner()

func attack():
	var attack_chance = randi_range(1,3)
	if attack_chance == 1:
		sprite_2d.visible = true
		grace.start()
		await grace.timeout
		deathtimer.start()
		await deathtimer.timeout
		print("pizza pasta")
		if !killed:
			sprite_2d.visible = false
			timer.start()
	else:
		timer.start()

func winner():
	sprite_2d.visible = false
	killed = true
	print("shouldve kept that mask on BUD")
