extends Node2D
@onready var timer: Timer = $Timer
@onready var grace: Timer = $grace
@onready var deathtimer: Timer = $deathtimer
@onready var mask_logic: Node = $"../mask_logic"
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var stage_areas: Node = $"../stage_areas"

var killed:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()
	timer.timeout.connect(attack)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed:
		if !deathtimer.is_stopped() and !mask_logic.mask_on and stage_areas.room == 2:
			winner()

func attack():
	var attack_chance = randi_range(1,3)
	if attack_chance == 1:
		sprite_2d.visible = true
		print("pizza pasta")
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
	print("shouldve kept that mask on BUD")
