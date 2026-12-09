extends Node
@onready var parryin: Timer = $parryin
@onready var parry_cd: Timer = $parryCd
var cd:bool = false
@onready var parry_amount: Label = $"../CanvasModulate/ui/parry_amount"

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("PARRY") and cd == false:
		cd = true
		parryin.start()
		await  parryin.timeout
		print("OH")
		parry_cd.start()
		await parry_cd.timeout
		print("parry off cooldown")
		cd = false
	if cd == true:
		parry_amount.visible = true
		parry_amount.text = "%.2f" % parry_cd.time_left
	else:
		parry_amount.visible = false
