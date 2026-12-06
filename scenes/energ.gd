extends Node2D

@onready var progress_bar: ProgressBar = $"../generator room/lever/ProgressBar"
@onready var lever: Node2D = $"../generator room/lever"
@onready var canvas_modulate: CanvasModulate = $"../CanvasModulate"
@onready var eng_sap: Timer = $eng_sap
var energy:int = 100
var powerout:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	eng_sap.start()
	eng_sap.timeout.connect(sappin)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !powerout:
		if energy == 0:
			canvas_modulate.color = Color("131313ff")
			no_power()
		if lever.power:
			lever.power = false
			energy += 5
			progress_bar.value += 5
		if energy > 100:
			energy = 100

func sappin():
	if energy > 0:
		energy -= 10
		progress_bar.value -= 10
		eng_sap.start()
func no_power():
	print("h")
	powerout = true
