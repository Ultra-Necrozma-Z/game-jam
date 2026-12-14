extends Node

@onready var camera: Sprite2D = $"../CanvasModulate/ui/camera"
@onready var cameras: Node = $"../cameras"
@onready var entiergametime: Timer = $"../TIME SYSTEM/entiergametime"
@onready var text_label: Label = $"../CanvasModulate/ui/Text label"
@onready var skip: Button = $"../CanvasModulate/ui/skip"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var color_rect: ColorRect = $"../CanvasModulate/ui/ColorRect"
var t1:bool = false
var t2:bool = false
var t3:bool = false
var t4:bool = false
var t5:bool = false
var t6:bool = false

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
	if entiergametime.time_left <= 60 and t6 == false:
		animation_player.play("up")
		t6 = true
		trigger_dialogue("6")
	if entiergametime.time_left <= 120 and t5 == false:
		animation_player.play("up")
		t5 = true
		trigger_dialogue("5")
	if entiergametime.time_left <= 180 and t4 == false:
		animation_player.play("up")
		t4 = true
		trigger_dialogue("4")
	if entiergametime.time_left <= 240 and t3 == false:
		animation_player.play("up")
		t3 = true
		trigger_dialogue("3")
	if entiergametime.time_left <= 300 and t2 == false:
		animation_player.play("up")
		t2 = true
		trigger_dialogue("2")
	if entiergametime.time_left <= 360 and t1 == false and color_rect.color.a == 0:
		animation_player.play("up")
		t1 = true
		trigger_dialogue("1")
