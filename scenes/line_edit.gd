extends LineEdit
@onready var error: AudioStreamPlayer2D = $"../../error"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.text_submitted.connect(_on_text_submitted)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_text_submitted(new_text: String) -> void:
	if visible:
		if new_text == "1":
			Globals.changed = false
			Globals.current_hour = 0
		elif new_text == "2":
			Globals.changed = true
			Globals.current_hour = 1
		elif new_text == "3":
			Globals.changed = true
			Globals.current_hour = 2
		elif new_text == "4":
			Globals.changed = true
			Globals.current_hour = 3
		elif new_text == "5":
			Globals.changed = true
			Globals.current_hour = 4
		elif new_text == "6":
			Globals.changed = true
			Globals.current_hour = 5
		else:
			Globals.changed = false
			error.play()
			Globals.current_hour = 0
			text = ""
	else:
		Globals.current_hour = 0
func _physics_process(_delta: float) -> void:
	if (Globals.winner or Input.is_action_just_pressed("CHEATER")) and !visible:
		visible = true
	elif Input.is_action_just_pressed("CHEATER") and visible:
		visible = false
