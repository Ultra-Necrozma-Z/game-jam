extends Node2D

@onready var energy_bar: ProgressBar = $"../stage_areas/lever/energy_bar"
@onready var lever: Node2D = $"../stage_areas/lever"
@onready var canvas_modulate: CanvasModulate = $"../CanvasModulate"
@onready var eng_sap: Timer = $eng_sap
@onready var cameras: Node = $"../cameras"
@onready var camera: Sprite2D = $"../CanvasModulate/ui/camera"
@onready var woag: AudioStreamPlayer2D = $woag
@onready var dpown: AudioStreamPlayer2D = $dpown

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
			if powerout == false:
				no_power()
		if lever.power:
			lever.power = false
			woag.play()
			energy += 5
			energy_bar.value += 5
		if energy > 100:
			energy = 100
	elif powerout:
		cameras.cams = false
		camera.visible = false

func sappin():
	if energy > 0:
		energy -= 10
		energy_bar.value -= 10
		eng_sap.start()
func no_power():
	dpown.play()
	powerout = true
