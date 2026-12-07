extends StaticBody2D
@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var area_2d: Area2D = $"../flashbang/Area2D"
@onready var deathtimer: Timer = $deathtimer
@onready var sprite_2d: Sprite2D = $Sprite2D

var sans:bool = false
var is_happy:bool = true
var killed:bool = false

func _ready() -> void:
	timer.start()
	timer.timeout.connect(move_check)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !killed:
		if deathtimer.is_stopped() and !is_happy:
			ded()

func move_check():
	if !killed:
		var check_if_comes = randi_range(1, 3)
		if check_if_comes == 1:
			print("the GOAT is here")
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
	killed = true
	print("traped by that door ;)")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "trap_door_enemy" and collision_shape_2d.disabled == false and sans:
		ded()
	elif body.name == "trap_door_enemy" and collision_shape_2d.disabled == false and !sans:
		is_happy = true
