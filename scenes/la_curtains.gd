extends Node

var curt:bool = false
@onready var curt_sprite: Sprite2D = $curt_sprite
@onready var curtainbut: Button = $curtainbut

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	curtainbut.pressed.connect(_curt_but_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _curt_but_pressed():
	if curt == false:
		curt_sprite.visible = false
		curt = true
	elif curt == true:
		curt = false
		curt_sprite.visible = true
