extends Panel
@onready var check_box: CheckBox = $CheckBox
@onready var check_box_2: CheckBox = $CheckBox2
@onready var check_box_3: CheckBox = $CheckBox3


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
