extends ColorRect
@onready var retry_last_hour: Button = $"retry last hour"
@onready var quit: Button = $quit
@onready var cam_button: Button = $"../cam_button"
@onready var mask_button: Button = $"../mask_button"
@onready var label: Label = $Label
@onready var entiergametime: Timer = $"../../../TIME SYSTEM/entiergametime"
@onready var mask_logic: Node = $"../../../mask_logic"
@onready var cameras: Node = $"../../../cameras"


func _physics_process(_delta: float) -> void:
	if Globals.is_dead == true:
		entiergametime.stop()
		appear()

func appear() -> void:
	cameras.cams = false
	mask_logic.mask_on = false
	visible = true
	retry_last_hour.visible= true
	quit.visible = true
	cam_button.visible = false
	mask_button.visible = false
	label.visible = true


func _on_retry_last_hour_pressed() -> void:
	Globals.parry_amount = 0
	Globals.jumpscared = false
	Globals.is_dead = false
	get_tree().reload_current_scene()
