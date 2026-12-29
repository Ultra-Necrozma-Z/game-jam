extends Panel
@onready var check_box: CheckBox = $CheckBox
@onready var check_box_2: CheckBox = $CheckBox2
@onready var check_box_3: CheckBox = $CheckBox3
const PIXIL_FRAME_0__7_ = preload("uid://bomesx0xklom0")
@onready var timer: Timer = $Timer
@onready var label_7: Label = $"../Label7"
@onready var animation_player_2: AnimationPlayer = $"../AnimationPlayer2"
@onready var label_72: Label = $Label7
@onready var line_edit: LineEdit = $LineEdit


func _process(delta: float) -> void:
	if line_edit.visible:
		label_72.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		label_72.text = "                            Current  Hour  "
	else:
		label_72.text = " Current  Hour  locked"
		label_72.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
func _on_check_box_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_check_box_2_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Globals.maskbut = false
	else:
		Globals.maskbut = true


func _on_check_box_3_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Globals.cambut = false
	else:
		Globals.cambut = true


func _on_check_box_4_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Input.set_custom_mouse_cursor(null)
	else:
		Input.set_custom_mouse_cursor(PIXIL_FRAME_0__7_)


func _on_check_box_5_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Globals.right_mouse = true
	else:
		Globals.right_mouse = false


func _on_exitsettings_2_pressed() -> void:
	Globals.deaths = 0
	Globals.current_hour = 0
	lab()

func lab():
	animation_player_2.stop()
	label_7.visible = true
	label_7.modulate.a = 1
	timer.start()
	await timer.timeout
	animation_player_2.play("f")
