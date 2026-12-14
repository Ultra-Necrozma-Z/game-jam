extends Node

@onready var camera: Sprite2D = $"../CanvasModulate/ui/camera"
@onready var cameras: Node = $"../cameras"
@onready var entiergametime: Timer = $"../TIME SYSTEM/entiergametime"
@onready var text_label: Label = $"../CanvasModulate/ui/Text label"
@onready var skip: Button = $"../CanvasModulate/ui/skip"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var color_rect: ColorRect = $"../CanvasModulate/ui/ColorRect"
var dialogue_triggers = {
	60:  {"id": "6", "triggered": false},
	120: {"id": "5", "triggered": false},
	180: {"id": "4", "triggered": false},
	240: {"id": "3", "triggered": false},
	300: {"id": "2", "triggered": false},
	360: {"id": "1", "triggered": false}
}

@export_file("*.txt") var jsonsrc
var scene_script : Dictionary
var current_block : Dictionary
var next_block : Dictionary
var checkpoint:bool = false

func _ready() -> void:
	skip.pressed.connect(skipper)
	get_json("res://text/text.txt")



func get_json(src: String):
	var jsontext = FileAccess.get_file_as_string(src)
	scene_script = JSON.parse_string(jsontext)

func trigger_dialogue(block_key: String) -> void:
	if scene_script.has(block_key):
		animation_player.play("up")
		current_block = scene_script[block_key]
		load_block(current_block)

func load_block(block: Dictionary):
	if block.has("text"): 
		text_label.text = block["text"]
		if block["text"] == "stop":
			text_label.visible = false
			animation_player.play_backwards("up")
		else:
			text_label.visible = true
			text_label.text = block["text"]
	if block.has("next"):
		var key = block["next"]
		next_block = scene_script[key]

func next():
	current_block = next_block
	load_block(current_block)

func skipper():
	animation_player.play_backwards("up")
	text_label.visible = false

func _process(_delta: float) -> void:
	checktimers()
	if Input.is_action_just_pressed("click") and text_label.visible == true:
		next()
	if text_label.visible == true:
		skip.visible = true
		cameras.cams = false
		camera.visible = false
		get_tree().paused = true
	elif text_label.visible == false:
		skip.visible = false
		get_tree().paused = false

func checktimers() -> void:
	if color_rect.color.a != 0:
		return
		
	var time = entiergametime.time_left
	
	for threshold in dialogue_triggers:
		var data = dialogue_triggers[threshold]
		if time <= threshold and not data.triggered:
			animation_player.play("up")
			data.triggered = true
			trigger_dialogue(data.id)
			break 


func checkpointed(checkpoint_time: float) -> void:
	for thres in dialogue_triggers:
		if thres <= checkpoint_time:
			dialogue_triggers[thres].triggered = false
		else:
			dialogue_triggers[thres].triggered = true
