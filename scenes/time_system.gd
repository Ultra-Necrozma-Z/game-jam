extends Node
@onready var entiergametime: Timer = $entiergametime
@onready var label_time_show: Label = $"../CanvasModulate/ui/labelTimeShow"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globals.current_hour == 1:
		entiergametime.start(300)
	elif Globals.current_hour == 2:
		entiergametime.start(240)
	elif Globals.current_hour == 3:
		entiergametime.start(180)
	elif Globals.current_hour == 4:
		entiergametime.start(120)
	elif Globals.current_hour == 5:
		entiergametime.start(60)
	elif Globals.current_hour == 0:
		entiergametime.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	label_time_show.text = "%.1f" % entiergametime.time_left
	if entiergametime.time_left == 300:
		Globals.current_hour = 1
	if entiergametime.time_left == 240:
		Globals.current_hour = 2
	if entiergametime.time_left == 180:
		Globals.current_hour = 3
	if entiergametime.time_left == 120:
		Globals.current_hour = 4
	if entiergametime.time_left == 60:
		Globals.current_hour = 5
